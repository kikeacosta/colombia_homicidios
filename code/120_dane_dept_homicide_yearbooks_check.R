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

# All-cause columns: one value per printed cause row, in print order ("-" = 0).
num <- function(s) as.integer(strsplit(paste(s, collapse = ","), ",")[[1]])
# Santander and Norte de Santander 1974-1975, column "Total general"
dept <- list(
  san74 = c(
    "18,2,20,575,134,7,6,12,16,45,52,59,38,152,38,117,1,10,2,85,27,12,32,142,17,1,3,36,7,8,32,46,31,18,279,48,18,95,419,5",
    "186,5,7,1,1,69,43,7,65,4,13,116,685,922,534,97,123,6,27,56,1,982,407,2,142,85,9,9,30,3,206,9,24,15,2,10,81,12,16,4,7,36,6",
    "21,2,16,5,1,46,36,26,5,13,123,125,186,615,152,16,7,27,15,103,36,93,77,384,98,10"),
  san75 = c(
    "23,3,15,545,116,12,1,11,9,12,49,3,7,59,110,27,15,12,4,10,4,18,91,1,4,1,74,16,9,15,180,14,14,11,22,9,11,22,34,33,21,278,41",
    "23,2,1,67,296,3,180,9,4,4,1,79,47,1,61,1,11,174,585,985,519,89,139,14,68,90,737,337,1,1,103,1,96,9,9,37,77,13,91,33,51,12",
    "1,11,40,16,8,6,3,33,1,7,20,6,23,1,1,3,39,35,32,6,7,125,166,132,559,195,14,13,26,42,142,11,32,114,67,420,43"),
  nds74 = c(
    "15,20,566,83,4,2,3,3,1,37,1,81,49,17,1,47,1,1,2,1,36,53,2,30,32,6,7,113,5,2,3,11,9,5,10,17,26,10,166,17,6,37",
    "214,5,69,4,2,1,66,26,1,28,2,4,56,324,283,242,42,41,8,11,33,1,599,200,1,78,44,5,5,14,9,126,4,22,16,2,2,33,4,12,2,2,24,6",
    "23,5,16,2,28,11,13,6,7,188,85,197,305,58,47,2,14,21,72,5,10,72,23,207,94"),
  nds75 = c(
    "22,13,417,65,11,1,3,4,5,18,1,84,45,19,2,53,2,4,2,4,21,35,1,3,25,17,6,10,114,11,4,1,20,6,4,13,18,23,14,168,22,2,39,175",
    "2,89,4,1,1,49,33,2,38,1,70,271,391,246,49,61,5,47,71,498,199,73,37,7,6,16,52,4,61,22,32,10,6,30,4,7,3,5,9,8,8,10,5",
    "5,1,17,8,14,8,6,96,76,149,272,63,8,14,12,19,59,2,6,104,17,207,34"))
printed <- c(san74 = 9968, san75 = 9427, nds74 = 5672, nds75 = 5273)
found <- sapply(dept, function(x) sum(num(x)))
ok(found == printed + c(0, 0, 50, -6), "Santander / Norte de Santander: the all-cause column changed")
# Norte de Santander does not add in the yearbook itself: every row satisfies total = <1 + 1+,
# and in each year one of the two age columns misses its printed total (<1 in 1974, 1+ in 1975).
under1 <- list(
  nds74 = c("2,3,286,1,0,0,0,0,1,20,0,62,27,3,0,16,0,0,1,1,2,4,0,4,16,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0",
  "78,0,9,1,0,0,27,3,1,0,0,0,0,4,10,1,0,1,0,5,4,0,327,100,0,1,0,1,0,2,0,6,0,0,5,0,0,2,0,0,0,0,0,2",
  "1,0,0,2,19,10,13,5,7,188,85,0,67,0,0,1,0,0,2,0,0,2,0,1,3"),
  nds75 = c("5,6,253,1,0,0,0,0,2,14,0,71,21,7,0,13,0,0,1,1,2,5,0,3,4,3,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,78",
  "0,15,0,0,0,23,2,1,0,0,0,0,11,1,2,2,0,22,33,272,93,4,0,1,1,5,0,0,5,1,2,2,0,4,0,0,0,0,0,0,3,0,0",
  "0,0,13,8,14,8,6,96,75,0,55,0,0,0,0,0,0,0,0,1,0,0,0"))
for (k in names(under1)) {
  x <- num(dept[[k]]); m <- num(under1[[k]])
  ok(length(x) == length(m) & m <= x, paste(k, "under-1 column"))
}
ok(sapply(under1, function(x) sum(num(x))) == c(1397 + 50, 1272), "Norte de Santander: under-1 column")
ok(found[c("nds74", "nds75")] - sapply(under1, function(x) sum(num(x))) == c(4275, 4001 - 6),
   "Norte de Santander: 1+ column")

# Bogotá, all causes 1966-1971 (LR_70123_1970_1971_EJ_2, pp. 39-41): one row per cause, years 1971 to 1966
bog <- matrix(num(c(
  "0,0,0,0,0,0",
  "2,3,3,5,9,3",
  "1,1,0,0,4,1",
  "66,91,113,68,56,75",
  "666,746,876,875,976,1124",
  "243,246,234,323,303,314",
  "14,25,15,21,30,21",
  "7,5,1,4,7,9",
  "2,1,5,4,2,4",
  "30,24,20,39,34,31",
  "0,1,5,5,7,3",
  "10,9,7,4,11,12",
  "57,40,25,19,113,41",
  "1,2,0,1,1,5",
  "0,0,1,4,2,1",
  "1,7,2,4,1,1",
  "6,1,5,14,7,11",
  "132,153,103,112,88,78",
  "2,7,3,4,10,8",
  "0,0,0,1,1,0",
  "0,0,1,1,0,0",
  "150,124,279,173,172,116",
  "0,0,0,1,0,0",
  "11,17,11,3,8,8",
  "16,22,25,18,19,21",
  "17,14,13,19,5,4",
  "0,0,0,1,0,0",
  "6,11,7,6,1,5",
  "6,1,1,3,0,0",
  "0,0,0,0,0,0",
  "10,7,15,13,17,19",
  "0,0,0,0,1,0",
  "1,2,1,2,0,5",
  "7,1,3,2,23,24",
  "0,0,0,0,1,0",
  "0,0,0,0,0,0",
  "0,0,0,0,0,0",
  "0,0,0,0,0,0",
  "5,3,3,1,2,4",
  "25,28,31,43,35,32",
  "14,9,21,11,36,39",
  "20,22,18,19,17,11",
  "59,102,76,73,70,66",
  "493,547,468,468,412,402",
  "53,35,46,36,40,37",
  "20,29,28,24,21,19",
  "8,9,7,19,8,18",
  "80,91,70,93,75,68",
  "17,28,28,31,31,20",
  "24,26,20,15,21,5",
  "104,99,81,81,75,74",
  "89,107,84,95,75,79",
  "63,81,72,71,71,55",
  "47,43,39,31,34,34",
  "463,490,452,439,364,353",
  "100,147,124,130,99,113",
  "83,92,77,83,93,80",
  "112,101,96,110,100,112",
  "1,1,1,3,1,5",
  "8,9,9,9,9,9",
  "248,309,245,214,178,155",
  "197,211,245,183,71,98",
  "83,82,63,58,144,220",
  "45,32,47,43,43,46",
  "17,17,23,17,0,0",
  "4,2,2,2,6,18",
  "4,3,0,4,6,5",
  "2,0,1,1,1,0",
  "106,133,103,98,124,127",
  "3,15,5,0,4,4",
  "25,44,29,28,50,40",
  "0,1,0,0,0,0",
  "0,0,1,0,0,0",
  "0,0,0,0,1,0",
  "8,7,20,15,6,9",
  "117,128,94,99,83,98",
  "25,21,37,24,24,28",
  "122,165,169,171,113,124",
  "442,503,425,452,287,357",
  "1195,1191,1018,1013,910,840",
  "837,1074,826,853,575,582",
  "884,970,746,792,732,711",
  "238,252,201,207,225,245",
  "64,88,59,64,0,0",
  "16,7,12,13,63,64",
  "49,52,67,53,46,49",
  "76,112,98,118,75,92",
  "0,3,5,4,0,0",
  "1319,1486,1462,1347,1212,1184",
  "277,375,340,347,184,158",
  "2,3,0,1,1,2",
  "9,19,27,17,17,17",
  "295,298,315,231,397,380",
  "0,0,0,1,1,1",
  "164,140,136,122,123,120",
  "5,7,4,3,6,14",
  "32,44,38,26,25,16",
  "75,112,103,82,114,100",
  "80,91,94,93,104,93",
  "36,60,60,59,36,41",
  "164,192,192,199,155,151",
  "41,51,41,33,18,19",
  "220,232,216,167,315,287",
  "60,81,76,72,105,104",
  "1,2,4,8,3,2",
  "28,29,30,28,25,19",
  "0,0,0,1,0,1",
  "53,51,75,62,31,44",
  "28,28,26,22,22,19",
  "19,19,13,21,12,15",
  "0,0,0,0,0,0",
  "30,29,38,49,43,49",
  "12,15,7,7,12,8",
  "12,23,21,29,17,21",
  "0,1,0,0,0,0",
  "23,6,17,8,12,14",
  "8,12,11,7,34,12",
  "30,33,33,34,20,14",
  "4,5,10,8,1,3",
  "3,12,3,0,2,2",
  "1,1,2,1,1,1",
  "8,18,17,19,0,0",
  "25,8,14,10,13,14",
  "158,175,160,189,0,0",
  "15,10,7,9,140,179",
  "1,3,8,4,0,0",
  "149,167,194,167,120,127",
  "135,131,146,145,207,217",
  "50,49,43,47,672,600",
  "36,44,51,18,35,38",
  "482,500,499,412,365,330",
  "259,258,254,324,460,618",
  "5,9,2,5,102,108",
  "81,81,87,71,160,170",
  "482,424,336,428,368,427",
  "13,18,7,17,9,25",
  "32,41,10,24,70,26",
  "180,156,182,157,143,100",
  "111,141,117,134,119,111",
  "54,58,57,48,68,46",
  "12,11,8,5,8,10",
  "45,78,44,37,2,1",
  "137,263,212,180,158,156",
  "107,117,83,118,212,239",
  "356,312,202,212,334,327",
  "307,283,282,190,0,0",
  "0,1,0,0,0,0"
  )), ncol = 6, byrow = TRUE, dimnames = list(NULL, 1971:1966))
ok(nrow(bog) == 147 & colSums(bog) == c(14430, 15895, 14582, 14215, 14178, 14271), "Bogotá: all-cause columns")
for (y in colnames(bog)) {
  r <- a[a$unidad == "Bogotá" & a$anio == y, ]
  # homicide is the third row from the end, undetermined intent the second
  ok(bog[145, y] == r$total[r$causa == "148"], paste("Bogotá", y, "148 in the 1961-1971 table"))
  if (y >= "1968") ok(bog[146, y] == r$total[r$causa == "149"], paste("Bogotá", y, "149 in the 1961-1971 table"))
}

# Risaralda 1972, columns TOTAL urban and rural (LD_70119_1972, pp. 30-35; causes A-1 to AE-150)
ris <- list(
  urbana = c(
    "0,2,1,9,436,79,16,4,0,2,0,0,0,1,8,1,1,0,1,6,16,0,0,0,15",
    "0,0,3,1,1,0,0,0,3,0,0,0,0,0,0,0,2,23,4,6,2,68,6,2,2",
    "29,1,5,7,7,11,2,113,14,6,14,1,0,30,235,9,25,5,1,0,0,39,0,5,0,0",
    "0,3,13,5,12,40,253,239,157,17,16,5,22,7,0,149,113,0,4,36,0,37,2,3,9,3",
    "8,38,9,23,5,2,2,0,14,2,3,0,10,3,10,0,7,3,9,1,0,0,1,1,17,0",
    "0,22,9,4,4,46,67,9,143,45,2,0,26,2,15,2,13,31,34,71,43,0"),
  rural = c(
    "0,0,0,1,210,20,1,1,0,1,0,0,0,0,0,12,0,0,0,1,8,0,0,0,7",
    "0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,12,0,0,0,14,1,0,2",
    "0,1,1,3,3,4,0,30,4,0,1,0,1,2,101,1,16,1,0,1,0,13,0,3,0,0",
    "0,2,10,1,0,8,42,67,24,4,1,0,6,2,0,88,74,0,0,11,0,9,4,0,3,0",
    "0,3,5,2,0,0,0,0,1,1,0,0,1,0,1,0,1,0,0,3,0,0,0,1,2,0",
    "0,4,2,0,0,22,30,15,120,6,1,0,3,0,12,1,1,12,5,29,6,0"))
# A-92 urban: the third digit is illegible; 149 is the sum of its age cells.
# Rural adds to the printed 1,124. Urban gives 3,181 against a printed 3,183 (not corrected).
ok(sapply(ris, function(x) length(num(x))) == 150, "Risaralda: 150 causes")
ok(sapply(ris, function(x) sum(num(x))) == c(3183 - 2, 1124), "Risaralda: all-cause columns")
for (k in c(148, 149)) {
  r <- a[a$unidad == "Risaralda" & a$causa == k, ]
  ok(c(num(ris$urbana)[k], num(ris$rural)[k]) == c(r$urbana, r$rural), paste("Risaralda", k, "in the column"))
}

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
