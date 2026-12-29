# Deaths by cause (44 causes of the abridged international list), sex and age, whole country, 1951 and
# 1952, transcribed from the DANE yearbook 1951-1952 (tables 50 and 51, PDF pp. 78-89).
# Reads the tables as printed, applies the two corrections that row and column both ask for, checks
# everything against the printed totals and writes the long file. Stops if anything stops adding up.
# Run from the project root. Needs only base R.
#
# input:  data_input/historical/dane_defunciones_causas_edad_1951_1952_support/cuadro5*_impreso.csv
# output: data_input/historical/dane_defunciones_causas_edad_1951_1952.csv

dir <- "data_input/historical"
sup <- file.path(dir, "dane_defunciones_causas_edad_1951_1952_support")
ok <- function(cond, msg) if (!isTRUE(all(cond))) stop(msg, call. = FALSE)
causes <- c("Fiebre tifoidea y paratifoidea", "Peste", "Escarlatina", "Tos ferina", "Difteria", "Tuberculosis del aparato respiratorio",
  "Todas las demás tuberculosis", "Paludismo", "Sífilis", "Influenza", "Viruela", "Sarampión", "Tifo", "Otras infecciosas y parasitarias",
  "Cáncer y otros tumores malignos", "Tumores no malignos o sin especificar", "Reumatismo y gota", "Diabetes sacarina", "Alcoholismo",
  "Avitaminosis y otras enfermedades generales y de la sangre", "Meningitis simple", "Lesiones intracraneales",
  "Otras del sistema nervioso y de los sentidos", "Enfermedades del corazón", "Otras del aparato circulatorio", "Bronquitis",
  "Neumonías y bronconeumonías", "Otras del aparato respiratorio", "Diarrea y enteritis", "Apendicitis", "Enfermedades del hígado y vías biliares",
  "Otras del aparato digestivo", "Nefritis", "Otras de los aparatos urinario y genital", "Infección puerperal",
  "Otras del embarazo, parto y puerperio", "Piel, huesos y órganos de la locomoción", "Debilidad congénita, malformaciones y primer año de vida",
  "Senilidad", "Suicidios", "Homicidios", "Accidentes automovilísticos", "Otras muertes violentas o accidentes",
  "Causas no especificadas o mal definidas")

# Table 45 of the same yearbook (PDF p. 67), transcribed separately: the 44 causes and the total
t45 <- list(
  "1951" = c(1183, 0, 22, 4188, 569, 3722, 480, 3091, 518, 2129, 218, 906, 663, 6655, 3890, 541, 760, 247, 55, 7935, 1878, 2719, 1126, 7852, 1277, 7852,
             12033, 1347, 15683, 139, 2724, 3292, 4013, 1018, 112, 1396, 332, 7393, 3464, 189, 3608, 725, 4716, 42509, 165169),
  "1952" = c(1033, 14, 11, 4103, 569, 3279, 373, 2826, 465, 2144, 242, 721, 653, 5629, 4255, 491, 811, 285, 42, 6844, 1875, 2652, 1029, 7529, 1361, 7043,
             10617, 1342, 15335, 137, 2424, 2921, 3599, 1015, 122, 1402, 316, 8497, 3141, 174, 4670, 678, 4196, 36873, 153738))

# Misprints: the row and the column point to the same other value
fixes <- data.frame(year = c(1951, 1952), cause = c(21, 27), col = c("h_0", "h_80-84"), printed = c(513, 190), used = c(518, 90))

# Differences of one death left in the printed cells (sum of the cells minus printed total): rows and
# columns do not single out one cell. Any other difference stops the script.
left <- list("1951" = c("h_25-29" = 1, "h_35-39" = -1, "h_40-44" = -1, "h_ne" = 1, "hombres 43" = 1, "hombres 44" = -1),
             "1952" = c("m_0" = 1, "m_20-24" = 1, "mujeres 4" = 1, "mujeres 32" = 1))

read_year <- function(y) {
  d <- read.csv(file.path(sup, sprintf("cuadro%d_%d_impreso.csv", y - 1901, y)), check.names = FALSE)
  ok(d$num_causa == c(1:44, "total") & !is.na(d), paste(y, "layout"))
  ok(d$total == t45[[as.character(y)]], paste(y, "totals by cause differ from table 45"))
  ok(d$hombres + d$mujeres == d$total, paste(y, "men + women"))
  s <- colSums(d[1:44, c("hombres", "mujeres", "con_certificado", "sin_certificado", "total")])
  # 1952: the printed total without certificate is 20 too high (66.070 + 87.688 is not 153.738)
  if (y == 1952) s["sin_certificado"] <- s["sin_certificado"] + 20
  ok(s == d[45, names(s)], paste(y, "summary columns"))
  ok((d$con_certificado + d$sin_certificado == d$total)[if (y == 1952) 1:44 else 1:45], paste(y, "certificate"))
  for (i in which(fixes$year == y)) {
    ok(d[fixes$cause[i], fixes$col[i]] == fixes$printed[i], paste(y, "misprint not found"))
    d[fixes$cause[i], fixes$col[i]] <- fixes$used[i]
  }
  h <- grep("^h_", names(d), value = TRUE); m <- grep("^m_", names(d), value = TRUE)
  ok(c(length(h), length(m)) == 21, paste(y, "age groups"))
  dif <- c(colSums(d[1:44, c(h, m)]) - unlist(d[45, c(h, m)]),
           setNames(rowSums(d[h]) - d$hombres, paste("hombres", d$num_causa)),
           setNames(rowSums(d[m]) - d$mujeres, paste("mujeres", d$num_causa)))
  dif <- dif[dif != 0]
  ok(setequal(names(dif), names(left[[as.character(y)]])) && all(dif[names(left[[as.character(y)]])] == left[[as.character(y)]]),
     paste(y, "unexpected differences:", paste(names(dif), dif, collapse = "; ")))
  # impossible cells: men with maternal causes, senility before 65
  ok(d[35:36, h] == 0, paste(y, "maternal deaths of men"))
  ages <- sub("^h_", "", h)
  ok(d[39, c(h[1:15], m[1:15])] == 0, paste(y, "senility under 65"))
  out <- expand.grid(edad = ages, sexo = c("hombres", "mujeres"), num_causa = 1:44, stringsAsFactors = FALSE)
  out$defunciones <- as.integer(t(as.matrix(d[1:44, c(h, m)])))
  data.frame(anio = y, num_causa = out$num_causa, causa = causes[out$num_causa], sexo = out$sexo,
             edad = ifelse(out$edad == "ne", "no especificada", out$edad), defunciones = out$defunciones, impreso = out$defunciones)
}
x <- do.call(rbind, lapply(1951:1952, read_year))
for (i in seq_len(nrow(fixes))) {
  j <- x$anio == fixes$year[i] & x$num_causa == fixes$cause[i] & x$sexo == "hombres" & x$edad == sub("^h_", "", fixes$col[i])
  ok(sum(j) == 1 && x$defunciones[j] == fixes$used[i], "correction not in the long file")
  x$impreso[j] <- fixes$printed[i]
}
ok(nrow(x) == 2 * 44 * 2 * 21 & x$defunciones >= 0, "long file")

# Violent causes by department (tables 48 and 49, script historical/32), an independent transcription
v <- read.csv(file.path(dir, "dane_causas_violentas_dept_1951_1964.csv"), fileEncoding = "UTF-8")
v <- v[v$year %in% 1951:1952 & v$unit != "TOTAL" & v$sex %in% c("male", "female") & v$num_causa %in% 40:43, ]
dep <- aggregate(deaths ~ year + num_causa + sex, v, sum)
dep$sexo <- ifelse(dep$sex == "male", "hombres", "mujeres")
nat <- aggregate(defunciones ~ anio + num_causa + sexo, x[x$num_causa %in% 40:43, ], sum)
cmp <- merge(dep[c("year", "num_causa", "sexo", "deaths")], nat, by.x = c("year", "num_causa", "sexo"), by.y = c("anio", "num_causa", "sexo"))
cmp$diferencia <- cmp$deaths - cmp$defunciones
known <- cmp$year == 1951 & cmp$num_causa == 43 & cmp$sexo == "hombres" # the ages add up to one more than the printed total
ok(nrow(cmp) == 16 & cmp$diferencia == -as.integer(known), "violent causes: departments and ages differ")

write.csv(x, file.path(dir, "dane_defunciones_causas_edad_1951_1952.csv"), row.names = FALSE, fileEncoding = "UTF-8")
cat("All checks pass.\n\nViolent causes, sum of the departments (deaths) against this table:\n"); print(cmp, row.names = FALSE)
w <- x[x$num_causa == 41, ]
cat("\nHomicides by age:\n"); print(xtabs(defunciones ~ factor(edad, unique(edad)) + sexo + anio, w))
