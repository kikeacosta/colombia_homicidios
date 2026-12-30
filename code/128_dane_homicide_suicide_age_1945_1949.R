# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 128. Colombia data: suicides (causes 163-164) and homicides (165-168) by sex
#      and age, whole country, 1945-1949, from the DANE yearbooks (table
#      "Defunciones, por causas, sexo, edad y asistencia medica")
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# input:  data_input/historical/dane_homicidios_suicidios_edad_1945_1949_support/
#           filas_impresas.csv   (the rows as printed, read in the page images)
#         data_input/historical/dane_defunciones_causas_1949_1952_nacional.csv
# output: data_input/historical/dane_homicidios_suicidios_edad_1945_1949.csv
# Every difference with a printed total is listed below; any other one stops
# the script. See the _notes.md file.
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
suppressMessages({library(dplyr); library(tidyr); library(readr)})

hist <- "data_input/historical/"
base <- paste0(hist, "dane_homicidios_suicidios_edad_1945_1949")
p <- read_csv(paste0(base, "_support/filas_impresas.csv"), show_col_types = FALSE)

ages <- c(menos1mes = "<1 mes", `1a11meses` = "1-11 meses", `1` = "1", `2` = "2-4",
          `5` = "5-9", `10` = "10-14", `15` = "15-19", `20` = "20-24", `25` = "25-29",
          `30` = "30-34", `35` = "35-39", `40` = "40-44", `45` = "45-49", `50` = "50-59",
          `60` = "60-69", `70` = "70-79", `80` = "80+", ne = "no especificada")

long <- p |>
  select(anio, causa, matches("^[hm]_")) |>
  pivot_longer(matches("^[hm]_"), names_to = c("sexo", "edad"), names_sep = "_", values_to = "impreso") |>
  mutate(sexo = c(h = "hombres", m = "mujeres")[sexo], edad = unname(ages[edad]),
         grupo = ifelse(substr(causa, 1, 3) %in% c("163", "164"), "suicidio", "homicidio"),
         defunciones = impreso)
stopifnot(!anyNA(long$edad), !anyNA(long$impreso), nrow(long) == nrow(p) * 36,
          !duplicated(long[c("anio", "causa", "sexo", "edad")]))

# ---- corrections: the printed total and the totals by sex point to them ------
fix <- function(d, y, c, s, e, printed, used) {
  i <- which(d$anio == y & d$causa == c & d$sexo == s & d$edad == e)
  stopifnot(length(i) == 1, d$impreso[i] == printed)
  d$defunciones[i] <- used
  d
}
long <- long |>
  # 1947, 168: the cell is blank in the print
  fix(1947, "168", "hombres", "no especificada", 0, 3) |>
  # 1948, 163bc: printed in the column of women; the row summary and the totals
  # by sex of the yearbook say it is a man
  fix(1948, "163bc", "mujeres", "35-39", 1, 0) |>
  fix(1948, "163bc", "hombres", "35-39", 0, 1)

# ---- 1. every row against its printed total ---------------------------------
rows <- long |>
  summarise(suma = sum(defunciones), h = sum(defunciones[sexo == "hombres"]),
            m = sum(defunciones[sexo == "mujeres"]), .by = c(anio, causa)) |>
  left_join(p |> select(anio, causa, total, con_certificado, sin_certificado, resumen_h, resumen_m),
            by = c("anio", "causa")) |>
  mutate(impreso = coalesce(total, con_certificado + sin_certificado),
         dif = suma - impreso)
stopifnot(!anyNA(rows$impreso))
# total, and certified plus not certified, where both are printed
both <- rows |> filter(!is.na(total), !is.na(con_certificado))
stopifnot(both$total == both$con_certificado + both$sin_certificado)

known_rows <- tribble(~anio, ~causa, ~dif,
                      1947, "163ad",  4,    # cells 10, printed 3 + 3
                      1947, "166",   -2)    # cells 438, printed 200 + 240
found <- rows |> filter(dif != 0) |> select(anio, causa, dif)
cat("rows that differ from their printed total:\n")
print(as.data.frame(found))
stopifnot(all.equal(as.data.frame(found), as.data.frame(known_rows), check.attributes = FALSE))

# row summaries by sex (1948)
s48 <- rows |> filter(!is.na(resumen_h))
stopifnot(nrow(s48) > 0, s48$h == s48$resumen_h, s48$m == s48$resumen_m)

# ---- 2. against the summary table of 44 causes ------------------------------
# causes 40 (suicides) and 41 (homicides): table 32 of the 1947 and 1948
# yearbooks, table 33 of 1949; totals by sex from the tables of causes, sex and
# department (1946: table 36; 1947 and 1948: table 35; 1949: table 36)
summary44 <- tribble(~anio, ~grupo, ~total, ~hombres, ~mujeres,
  1945, "suicidio",   256,   NA,  NA,
  1945, "homicidio", 1290,   NA,  NA,
  1946, "suicidio",   234,  195,  39,
  1946, "homicidio", 1184, 1060, 124,
  1947, "suicidio",   203,  177,  26,
  1947, "homicidio", 1214, 1073, 141,
  1948, "suicidio",   315,  252,  63,
  1948, "homicidio", 1715, 1574, 141,
  1949, "suicidio",   172,  145,  27,
  1949, "homicidio", 3285, 3021, 264)

comp <- long |>
  summarise(suma = sum(defunciones), h = sum(defunciones[sexo == "hombres"]),
            m = sum(defunciones[sexo == "mujeres"]), .by = c(anio, grupo)) |>
  left_join(summary44, by = c("anio", "grupo")) |>
  mutate(dif = suma - total, dif_h = h - hombres, dif_m = m - mujeres)
cat("\nagainst the summary of 44 causes (cells minus printed):\n")
print(as.data.frame(comp))
stopifnot(nrow(comp) == 10, !anyNA(comp$total))
known <- comp$anio == 1947
stopifnot(comp$dif[!known] == 0, comp$dif_h[!known & comp$anio != 1945] == 0,
          comp$dif_m[!known & comp$anio != 1945] == 0,
          comp$dif[known & comp$grupo == "suicidio"] == -1,     # 202, printed 203
          comp$dif[known & comp$grupo == "homicidio"] == -2,    # 1212, printed 1214
          comp$dif_h[known & comp$grupo == "suicidio"] == -1,
          comp$dif_h[known & comp$grupo == "homicidio"] == -2,
          comp$dif_m[known] == 0)

# ---- 3. 1949 against the transcription of the 1951-1952 yearbook ------------
other <- read_csv(paste0(hist, "dane_defunciones_causas_1949_1952_nacional.csv"), show_col_types = FALSE) |>
  filter(num_causa %in% c("40", "41")) |> arrange(num_causa)
stopifnot(other$d1949 == c(comp$suma[comp$anio == 1949 & comp$grupo == "suicidio"],
                           comp$suma[comp$anio == 1949 & comp$grupo == "homicidio"]))

# infanticide is under one year of age; the other homicides, one year and over
inf <- long |> filter(grupo == "homicidio", defunciones > 0,
                      (causa == "165") != (edad %in% c("<1 mes", "1-11 meses")))
stopifnot(nrow(inf) == 0)

out <- long |> select(anio, causa, grupo, sexo, edad, defunciones, impreso)
write.csv(out, paste0(base, ".csv"), row.names = FALSE)

cat("\ndeaths written:\n")
print(out |> summarise(defunciones = sum(defunciones), .by = c(anio, grupo)) |>
        pivot_wider(names_from = grupo, values_from = defunciones) |> as.data.frame())
