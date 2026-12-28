# Checks the homicides transcribed from DANE yearbooks for years or units missing in the
# departmental series: Bogotá 1925-1961 (registered deaths), the national total of 1950, and
# two figures obtained by difference, Valle del Cauca 1959 and Tolima 1961.
# Stops if anything stops adding up. Run from the project root. Needs only base R.

dir <- "data_input/historical"
rd <- function(f) read.csv(file.path(dir, f), fileEncoding = "UTF-8")
ok <- function(cond, msg) if (!isTRUE(all(cond))) stop(msg, call. = FALSE)
v02 <- rd("col_gap_analysis_1920_1985_department_homicides_clean_v02.csv")
who <- read.csv("data_input/reference/who/who_homicide_colombia.csv")

## Bogotá 1925-1961 ------------------------------------------------------------
b <- rd("dane_bogota_homicidios_1925_1961.csv")
ok(b$anio == 1925:1961, "Bogotá: years")
i <- b$anio <= 1952
ok(rowSums(b[i, grep("^c16[5-8]_", names(b))]) == b$homicidios[i], "Bogotá: causes 165-168 do not add")
for (e in grep("^ed19", names(b), value = TRUE))
  ok(is.na(b[[e]]) | b[[e]] == b$homicidios, paste("Bogotá: edition", e, "differs"))
i <- !is.na(b$hombres)
ok(b$anio[i] == 1952:1961 & (b$hombres + b$mujeres)[i] == b$homicidios[i], "Bogotá: men + women")

# homicide row by age (non-zero cells, youngest to oldest, unknown age first) against the sex totals
men <- list("1952" = c(1, 3, 11, 18, 7, 9, 3, 1, 2, 8, 13, 9, 2, 4, 1, 1, 4, 3, 4), "1953" = c(2, 3, 7, 29, 27, 16, 10, 6, 3, 3, 1, 1),
            "1954" = c(1, 3, 3, 6, 32, 25, 14, 19, 5, 4, 3, 2, 1), "1955" = c(3, 4, 1, 1, 1, 11, 31, 25, 25, 10, 3, 5, 2, 4, 1, 3),
            "1956" = c(1, 1, 2, 7, 42, 29, 15, 11, 11, 3, 3, 3, 1, 1), "1957" = c(6, 3, 2, 13, 42, 41, 28, 17, 10, 7, 4, 4, 1, 1, 1),
            "1958" = c(3, 7, 3, 1, 11, 35, 31, 21, 10, 8, 11, 3, 4, 1, 1), "1959" = c(1, 8, 2, 11, 30, 34, 27, 15, 14, 16, 6, 2, 2),
            "1960" = c(1, 2, 2, 17, 42, 38, 34, 28, 11, 5, 8, 3, 1), "1961" = c(10, 12, 1, 2, 14, 43, 28, 23, 20, 12, 9, 4, 3, 4, 3))
women <- list("1952" = c(7, 1, 2, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1), "1953" = c(5, 1, 1, 2, 5, 2, 2, 2, 2, 1, 1, 1),
              "1954" = c(1, 3, 2, 3, 3, 6, 2, 1, 1), "1955" = c(2, 2, 1, 2, 6, 5, 3, 1, 1, 2, 1, 1),
              "1956" = c(2, 1, 2, 7, 4, 2, 1, 1, 1, 1), "1957" = c(5, 1, 9, 5, 1, 1, 1, 2, 1, 2, 1),
              "1958" = c(3, 1, 6, 10, 2, 4, 2, 1, 1), "1959" = c(4, 2, 1, 6, 1, 3, 1),
              "1960" = c(7, 3, 7, 1, 2, 3, 1, 2, 1), "1961" = c(1, 6, 3, 3, 4, 4, 1, 1, 2, 1))
for (y in names(men)) ok(c(sum(men[[y]]) == b$hombres[b$anio == y], sum(women[[y]]) == b$mujeres[b$anio == y]), paste("Bogotá ages", y))

# Bogotá is inside Cundinamarca in the series v02 (1940-1961, except 1943-1945: all violent deaths together)
cu <- v02[v02$department == "CUNDINAMARCA" & !is.na(v02$total) & v02$year %in% c(1940, 1946:1961), c("year", "total")]
m <- merge(cu, b[c("anio", "homicidios")], by.x = "year", by.y = "anio")
m$cundinamarca_sin_bogota <- m$total - m$homicidios
ok(m$cundinamarca_sin_bogota > 0, "Bogotá above Cundinamarca")
bo <- merge(v02[v02$department == "BOGOTA" & !is.na(v02$total), c("year", "total")], b[c("anio", "homicidios")], by.x = "year", by.y = "anio")

## National total of 1950 ------------------------------------------------------
new <- rd("dane_homicidios_1950_1961_nuevos.csv")
z <- rd("dane_homicidios_1950_1961_support/nacional_1950_causas.csv")
ok(sum(z$defunciones[z$num_causa != "total"]) == z$defunciones[z$num_causa == "total"], "1950: the 44 causes do not add")
ok(z$defunciones[z$num_causa == "41"] == new$total[new$anio == 1950], "1950: homicides")

## Valle 1959 and Tolima 1961 --------------------------------------------------
rest <- function(y, unit) { d <- v02[v02$year == y & v02$department != unit & !is.na(v02$total), ]; c(sum(d$male), sum(d$female)) }
nat <- function(y) c(who$hms[who$year == y & who$sex == "m"], who$hms[who$year == y & who$sex == "f"])
get <- function(y) unlist(new[new$anio == y, c("hombres", "mujeres")], use.names = FALSE)
v <- rd("dane_homicidios_1950_1961_support/valle_1959_columna_impresa.csv")
missing <- unlist(v[v$num_causa == "total", 2:3] - colSums(v[v$num_causa != "total", 2:3]), use.names = FALSE)
ok(missing == get(1959), "Valle 1959: total of the column minus its causes")
ok(nat(1959) - rest(1959, "VALLE DEL CAUCA") == get(1959), "Valle 1959: national minus the other units")
ok(nat(1961) - rest(1961, "TOLIMA") == get(1961), "Tolima 1961: national minus the other units")
ok(is.na(new$hombres) | new$hombres + new$mujeres == new$total, "men + women")

cat("All checks pass.\n\nBogotá against the series v02 (different counts, small differences expected):\n"); print(bo, row.names = FALSE)
cat("\nCundinamarca (with Bogotá), Bogotá and the rest:\n"); print(m, row.names = FALSE)
cat("\nNew figures:\n"); print(new[1:6], row.names = FALSE)
