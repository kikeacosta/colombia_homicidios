# Checks the transcriptions of departmental homicides from DANE yearbooks, 1966-1978.
# Part A: registered deaths (causes 148 and 149), departmental yearbooks.
# Part B: Justice yearbooks 1970-1975. They count persons or offences in criminal
# proceedings, NOT deaths. Stops if any row or column stops adding up.
# Run from the project root. Needs only base R.

dir <- "data_input/historical"
rd <- function(f) read.csv(file.path(dir, f), check.names = FALSE, fileEncoding = "UTF-8")
ok <- function(cond, msg) if (!isTRUE(all(cond))) stop(msg, call. = FALSE)
# every component present: parts must add to the total
add <- function(d, total, parts, msg) {
  i <- !is.na(d[[total]]) & complete.cases(d[parts])
  bad <- i & rowSums(d[parts]) != d[[total]]
  bad[is.na(bad)] <- FALSE
  if (any(bad)) stop(msg, ": ", paste(do.call(paste, d[bad, 1:3]), collapse = "; "), call. = FALSE)
  sum(i)
}

## Part A ---------------------------------------------------------------------
a <- rd("dane_anuarios_dept_homicidios_1966_1977.csv")
u <- c("menor1_h_cert", "menor1_m_cert", "menor1_h_sincert", "menor1_m_sincert")
o <- sub("menor1", "mayor1", u)
n <- add(a, "total", c("menor1_total", "mayor1_total"), "total != <1 + 1+")
n <- n + add(a, "menor1_total", u, "<1 does not add") + add(a, "mayor1_total", o, "1+ does not add")
n <- n + add(a, "total", c("hombres", "mujeres"), "men + women") + add(a, "total", c("urbana", "rural"), "urban + rural")
# men and women of the file against the certification cells
i <- complete.cases(a[c(u, o, "hombres")]) & a$causa != "total"
ok(rowSums(a[i, grep("_h_", names(a))]) == a$hombres[i], "men differ from the cells")
ok(rowSums(a[i, grep("_m_", names(a))]) == a$mujeres[i], "women differ from the cells")
ok(is.na(a$total_otra_edicion) | a$total_otra_edicion == a$total, "the two editions differ")

age <- rd("dane_anuarios_dept_homicidios_edad_1966_1972.csv")
for (y in 1966:1967) {
  g <- age[age$unidad == "Bogotá" & age$anio == y, ]
  r <- a[a$unidad == "Bogotá" & a$anio == y & a$causa == "148", ]
  ok(c(sum(g$hombres) == r$hombres, sum(g$mujeres) == r$mujeres,
       sum(g[g$grupo_edad == "<1", c("hombres", "mujeres")]) == r$menor1_total), paste("Bogotá ages", y))
}
for (k in c(148, 149)) {
  g <- age[age$unidad == "Risaralda" & age$causa == k, ]
  r <- a[a$unidad == "Risaralda" & a$causa == k, ]
  ok(c(sum(g$urbana) == r$urbana, sum(g$rural) == r$rural), paste("Risaralda ages", k))
}

# Valle 1977 (p. 43): ten main causes plus the rest against the table total
valle <- c(1461, 1133, 1102, 1002, 930, 745, 576, 568, 551, 525, 7729)
ok(sum(valle) == 16322, "Valle 1977: the column does not add")
ok(valle[9] == a$total[a$unidad == "Valle del Cauca"], "Valle 1977: homicide")

# 148 + 149, the figure the homicide model uses
s <- aggregate(total ~ unidad + anio, a[a$causa != "total", ], sum)
read_before <- data.frame(
  unidad = c(rep("Bogotá", 6), rep("Santander", 2), rep("Norte de Santander", 2), "Risaralda", "Valle del Cauca"),
  anio = c(1966:1971, 1974, 1975, 1974, 1975, 1972, 1977),
  previous = c(327, 334, 402, 484, 595, 663, 482, 463, 301, 241, 149, 551))
m <- merge(s, read_before, all = TRUE)
ok(!is.na(m$total) & !is.na(m$previous) & m$total == m$previous, "differs from documents/pendientes.md")

## Part B ---------------------------------------------------------------------
j <- rd("dane_justicia_homicidios_1970_1975_sumarios_no_son_muertes.csv")
parts <- list(
  "1970" = c("homicidio_y_homicidio_imperfecto", "asesinato", "infanticidio", "lesiones_personales",
             "contagio_venereo", "aborto", "abandono_ninos"),
  "1971" = c("homicidio", "lesiones", "abortos", "delitos_querellables", "otros"),
  "1972" = c("homicidio", "lesiones", "abortos", "delitos_querellables", "otros"),
  "1973" = c("homicidio", "lesiones", "abortos", "abandono_ninos", "delitos_querellables", "otros"),
  "1974" = c("homicidio", "lesiones", "abortos", "abandono_ninos", "delitos_querellables", "otros"),
  "1975" = c("homicidio", "lesiones", "abortos", "abandono_ninos", "delitos_querellables", "otros"))
national <- c("1970" = 14811, "1971" = 9777, "1972" = 11906, "1973" = 11110, "1974" = 11820, "1975" = 11750)
for (y in names(parts)) {
  d <- j[j$anio == y, ]
  p <- parts[[y]]
  ok(rowSums(d[p]) == d$total, paste(y, "rows:", paste(d$seccion[rowSums(d[p]) != d$total], collapse = ", ")))
  cols <- c(p, "total")
  if (y == "1970") cols <- c(cols, "homicidio", "numero_sumarios_1970", "estaban_ebrios", "no_estaban_ebrios", "sin_especificar")
  for (k in unique(d$corte)) {
    x <- d[d$corte == k, ]
    dif <- colSums(x[x$seccion != "TOTAL", cols]) - unlist(x[x$seccion == "TOTAL", cols])
    ok(dif == 0, paste(y, k, "columns:", paste(cols[dif != 0], dif[dif != 0], collapse = ", ")))
  }
  ok(sum(d$homicidio[d$seccion == "TOTAL"]) == national[[y]], paste(y, "national total"))
  n <- n + nrow(d)
}
# 1970: two tables of the same yearbook (cuadro 14, p. 39, and cuadro 8, pp. 21-22)
d <- j[j$anio == 1970, ]
ok(d$homicidio_y_homicidio_imperfecto + d$asesinato == d$homicidio, "1970: cuadro 8 differs from cuadro 14")
ok(d$estaban_ebrios + d$no_estaban_ebrios + d$sin_especificar == d$total, "1970: alcohol columns")

cat("All checks pass:", n, "rows or row identities.\n\n")
cat("Deaths 148 + 149 (registered deaths):\n"); print(m[order(m$unidad, m$anio), 1:3], row.names = FALSE)
cat("\nJustice yearbooks, homicide, national (NOT deaths):\n"); print(national)
