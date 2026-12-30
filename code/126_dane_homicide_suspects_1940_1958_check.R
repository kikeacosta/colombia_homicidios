# Checks the persons under criminal investigation for homicide ("personas sumariadas") by
# department, 1940-1958, transcribed from two DANE bulletins, and measures whether they can
# stand in for the homicides (registered deaths) that no source gives by department in 1950.
# They are NOT deaths. Stops if anything stops adding up. Run from the project root. Base R.
#
# outputs  output/tables/justice_suspects_vs_deaths_1946-1958.csv  test in years with both counts
#          output/tables/homicides_1950_by_unit_from_suspects.csv  the split of the 3,227 of 1950
# time     seconds

dir <- "data_input/historical"
rd <- function(f) read.csv(file.path(dir, f), fileEncoding = "UTF-8")
ok <- function(cond, msg) if (!isTRUE(all(cond))) stop(msg, call. = FALSE)
j <- rd("dane_justicia_homicidios_1940_1958_sumarios_no_son_muertes.csv")
h <- j[j$delito == "homicidio", ]
both <- j[j$delito == "homicidio y asesinato", ]

## 1. sums and other sources ---------------------------------------------------
add <- function(d) tapply(ifelse(d$seccion == "TOTAL", -1, 1) * d$personas_sumariadas, d$anio, sum)
ok(add(h) == 0, "homicide: the sections do not add up to the printed total")
ok(add(both) == 0, "homicide + murder 1950: the sections do not add up")
ok(sort(unique(h$anio)) == 1940:1958, "years")
tot <- h$personas_sumariadas[h$seccion == "TOTAL" & h$anio %in% 1949:1955]
# Anuario General 1955, cuadro 137 (LD_70104_1955_EJ_2, p. 196): homicide and murder, whole country
hom55 <- c(4459, 5756, 5705, 6127, 6778, 6921, 7318); mur55 <- c(458, 468, 344, 657, 860, 688, 890)
ok(tot == hom55, "national totals against the yearbook of 1955")
ok(both$personas_sumariadas[both$seccion == "TOTAL"] == hom55[2] + mur55[2], "1950: homicide + murder")
# the same table by section, 1955 (order of the file)
dep55 <- c(514, 124, 122, 549, 883, 268, 96, 1038, 21, 170, 135, 243, 338, 754, 765, 1148, 150)
ok(h$personas_sumariadas[h$anio == 1955 & h$seccion != "TOTAL"] == dep55, "1955 by section")
# Anuario General 1951-1952, cuadro 278 (LD_70104_1951_1952_EJ_2, p. 417): first five departments
ok(h$personas_sumariadas[h$anio == 1951][1:5] == c(616, 114, 156, 456, 572), "1951 by section")
ok(h$personas_sumariadas[h$anio == 1952][1:5] == c(572, 78, 98, 625, 694), "1952 by section")
m50 <- merge(h[h$anio == 1950, ], both, by = "seccion")
ok(m50$personas_sumariadas.y >= m50$personas_sumariadas.x, "1950: homicide above homicide + murder")
cat("All checks pass.\n")

## 2. the 15 units of the model, suspects and deaths ----------------------------
# Córdoba with Bolívar, Chocó with the territories, as in 65. Cundinamarca includes Bogotá
key <- function(x) gsub("[^a-z]+", "_", tolower(iconv(x, "UTF-8", "ASCII//TRANSLIT")))
unit_of <- function(k) ifelse(k == "cordoba", "bolivar", ifelse(k %in% c("choco", "intendencias_y_comisarias", "intendencias", "comisarias", "meta"), "territorios",
                       ifelse(k == "bogota", "cundinamarca", k)))
s <- h[h$seccion != "TOTAL", ]
s$unit <- unit_of(key(s$seccion))
s <- aggregate(cbind(suspects = personas_sumariadas) ~ unit + anio, s, sum)
v <- rd("col_gap_analysis_1920_1985_department_homicides_clean_v02.csv")
v <- v[!is.na(v$total) & v$year %in% c(1940, 1946:1949, 1951:1958), ]
v$unit <- unit_of(key(v$department))
v <- aggregate(cbind(deaths = total) ~ unit + year, v, sum)
d <- merge(s, v, by.x = c("unit", "anio"), by.y = c("unit", "year"), all.x = TRUE)
ok(length(unique(d$unit)) == 15 && !anyNA(d$deaths[d$anio %in% c(1946:1949, 1951:1958)]), "units without deaths")
nat <- aggregate(cbind(suspects, deaths) ~ anio, d, sum)
cat("\nWhole country, suspects of homicide and registered deaths:\n"); print(nat, row.names = FALSE)

# test: hide the deaths of one year, known the national total, and split it with
#   neighbours  the mean (geometric) of the shares of the years before and after
#   suspects    suspects of the year times the deaths per suspect of those two years
#   half        the geometric mean of the two
w <- function(x) { m <- xtabs(as.formula(paste(x, "~ unit + anio")), d); class(m) <- "matrix"; m }
D <- w("deaths"); S <- w("suspects")
split_year <- function(y, total) {
  a <- as.character(y - 1); b <- as.character(y + 1); y <- as.character(y)
  share <- function(x) x / sum(x)
  n <- sqrt(share(D[, a]) * share(D[, b]))
  # in 1949 the territories are inside the departments: their ratio comes from the year after
  ra <- D[, a] / S[, a]; rb <- D[, b] / S[, b]
  ra[!is.finite(ra)] <- rb[!is.finite(ra)]
  if (a == "1949") ra["territorios"] <- rb["territorios"]
  p <- S[, y] * sqrt(ra * rb)
  total * cbind(neighbours = share(n), suspects = share(p), half = share(sqrt(share(n) * share(p))))
}
test <- do.call(rbind, lapply(c(1947, 1948, 1952:1957), function(y) {
  p <- split_year(y, sum(D[, as.character(y)]))
  data.frame(year = y, unit = rownames(D), deaths = D[, as.character(y)], round(p, 1), row.names = NULL)
}))
err <- function(t) sapply(c("neighbours", "suspects", "half"), function(x) 100 * median(abs(t[[x]] / t$deaths - 1)))
rms <- function(t) sapply(c("neighbours", "suspects", "half"), function(x) sqrt(mean(log(t[[x]] / t$deaths)^2)))
cat("\nMedian error (%) of the split of a hidden year, all years:\n"); print(round(err(test), 1))
cat("Root mean square of the log error:\n"); print(round(rms(test), 3))
cat("By year, median error (%):\n"); print(round(t(sapply(split(test, test$year), err)), 1))
cat("Correlation of the changes from the mean of the neighbours, deaths against suspects (log):",
    round(cor(log(test$deaths / test$neighbours), log(test$suspects / test$neighbours)), 2), "\n")
write.csv(test, "output/tables/justice_suspects_vs_deaths_1946-1958.csv", row.names = FALSE)

## 3. 1950 ---------------------------------------------------------------------
new <- rd("dane_homicidios_1950_1961_nuevos.csv")
n50 <- new$total[new$anio == 1950]
o <- data.frame(unit = rownames(D), deaths_1949 = D[, "1949"], deaths_1951 = D[, "1951"], suspects_1949 = S[, "1949"], suspects_1950 = S[, "1950"],
                suspects_1951 = S[, "1951"], round(split_year(1950, n50)), row.names = NULL)
m65 <- read.csv("output/tables/homicide_backcast_dept_1915-2019.csv")
m65 <- m65[m65$year == 1950, c("unit", "hom_est", "hom_lo90", "hom_hi90")]
m65[-1] <- round(m65[-1])
o <- merge(o, m65, by = "unit")
cat("\n1950: 3,227 deaths split in three ways, and the model 65 (which does not know that total):\n"); print(o, row.names = FALSE)
write.csv(o, "output/tables/homicides_1950_by_unit_from_suspects.csv", row.names = FALSE)
