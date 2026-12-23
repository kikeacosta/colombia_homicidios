# Spain: deaths in prisons by province, 1933-1946, and the violent causes of the
# detailed list, whole country, 1941-1946 (INE, Movimiento natural de la poblacion)
#
# 1. Prisons: column "Fallecidos en establecimientos penitenciarios" of the summary of
#    deaths by province (table XVII in 1933, XII in 1934-1940, XXIX in 1941-1946). By sex
#    in 1933-1940, both sexes together from 1941.
# 2. Violent causes: rubrics 163-198 (group XVII) of table XL, "Defunciones por causas
#    (Nomenclatura detallada). Resumen de la Nacion". War and executions (196-198) carry
#    the footnote "Con inscripciones diferidas".
# The figures were read from page images on 2026-12-23 and are typed below as printed.
# The script stops if a column or a row does not add up to its printed total.
# Output, in data_input/reference/, each with its _notes.md:
#   spain_ine_deaths_prison_province_1933-1946.csv
#   spain_ine_deaths_violent_causes_detailed_national_1941-1946.csv
suppressMessages(library(data.table))
ref <- "data_input/reference/"
prov <- fread(paste0(ref, "spain_ine_deaths_province_sex_age_1933-1946.csv"), encoding = "UTF-8", colClasses = list(character = "province_code"))
prov <- unique(prov[province_code != "00", .(province, province_code)])[order(province_code)]
stopifnot(nrow(prov) == 50)

# ---- 1. prisons: 50 provinces in printed order (= code order); 0 = a dash in print -------
v <- function(s) as.integer(strsplit(trimws(s), "[ \n]+")[[1]])
men <- list(
  `1933` = "0 1 1 0 0 0 0 3 4 0  2 0 1 0 0 0 0 0 0 0  0 0 1 0 0 0 0 2 0 3  0 0 1 0 0 0 0 0 0 1  4 0 0 0 0 4 0 0 0 1",
  `1934` = "0 0 0 0 0 0 0 12 1 0  1 0 0 0 0 0 1 0 0 0  0 0 2 0 1 0 0 2 3 1  1 0 1 0 0 1 0 0 0 6  0 0 0 1 0 4 0 0 0 1",
  `1935` = "0 0 0 1 0 0 0 9 6 0  0 0 0 0 1 0 0 2 1 0  0 0 1 3 0 0 2 7 0 3  2 0 0 0 0 1 0 0 0 8  1 0 1 1 0 9 0 0 0 0",
  `1936` = "0 4 0 0 0 0 0 1 6 2  4 0 2 5 0 0 1 1 0 0  0 1 5 0 0 3 2 10 0 5  3 0 15 0 42 2 0 0 0 8  36 2 1 0 3 7 0 0 0 2",
  `1937` = "0 3 5 3 6 0 1 7 18 8  12 0 0 35 2 0 0 0 0 1  17 1 19 22 0 0 1 2 30 0  16 2 82 9 26 3 4 0 14 12  36 1 1 1 2 5 0 13 2 5",
  `1938` = "2 4 3 2 2 1 17 162 93 5  17 8 6 37 6 1 1 0 2 1  0 3 6 19 1 7 0 1 0 8  43 6 53 6 2 3 2 0 43 33  15 2 7 1 5 58 0 1 5 2",
  `1939` = "26 58 25 46 3 0 0 972 222 7  43 20 77 486 13 14 7 10 172 10  5 12 55 309 25 12 9 191 0 31  27 16 33 11 0 165 28 0 42 25  25 2 19 11 35 73 0 39 4 50",
  `1940` = "5 44 22 71 1 59 6 469 118 23  34 10 128 801 8 50 7 36 26 24  7 5 152 58 15 3 18 197 0 32  31 7 13 24 5 121 8 0 33 30  43 2 7 6 104 157 21 121 2 16")
women <- list(
  `1933` = "0 0 0 0 0 0 0 0 0 0  0 0 0 0 0 0 0 0 1 0  0 0 0 0 0 0 0 1 0 0  0 0 0 0 0 0 1 0 0 0  0 0 0 0 0 0 0 0 0 0",
  `1934` = "0 0 0 0 0 0 0 0 0 0  0 0 0 0 0 0 0 0 0 0  0 0 0 0 0 0 0 1 0 0  0 0 0 0 0 0 0 0 0 0  0 0 0 0 0 0 0 0 0 0",
  `1935` = "0 0 0 0 0 0 0 0 0 0  0 0 0 0 0 0 0 0 0 0  0 0 0 0 0 0 0 0 0 0  0 0 0 0 0 0 0 0 0 0  0 0 0 0 0 1 0 0 0 0",
  `1936` = "0 0 0 0 0 0 0 0 0 0  0 0 0 0 0 0 0 0 0 0  0 0 0 0 0 0 0 2 0 0  0 0 1 0 0 0 0 0 0 0  1 0 0 0 0 0 0 0 0 0",
  `1937` = "1 1 1 0 0 0 0 0 0 2  1 0 0 0 0 0 0 0 0 0  0 0 0 0 0 0 1 0 0 0  0 0 11 2 0 0 0 0 0 0  1 1 0 0 0 0 0 0 0 1",
  `1938` = "0 0 2 0 0 0 0 8 0 1  0 2 0 0 0 1 0 0 0 22  0 1 0 1 1 0 0 0 0 1  1 0 4 0 0 0 1 0 0 0  5 0 0 0 1 0 0 0 0 3",
  `1939` = "0 1 0 0 0 0 0 19 0 0  0 1 1 4 0 0 0 5 5 11  2 0 3 4 0 0 0 7 0 0  1 0 2 1 0 1 0 0 1 1  2 0 1 0 4 3 0 0 0 1",
  `1940` = "0 5 1 0 0 3 0 9 0 3  0 0 6 1 4 2 0 0 1 26  0 6 12 1 0 0 0 23 0 0  2 0 0 0 0 0 0 0 0 0  0 0 2 0 14 6 0 16 2 0")
both <- list(
  `1941` = "17 104 43 85 3 299 36 159 170 107  260 14 257 799 140 88 6 48 55 23  129 9 123 200 12 2 8 260 0 70  57 22 14 14 1 374 0 0 250 27  310 5 9 12 311 154 50 219 0 46",
  `1942` = "18 37 24 27 7 21 24 210 141 30  106 4 27 154 85 35 13 17 49 30  69 5 68 52 18 1 10 333 0 59  70 22 44 10 6 75 0 0 120 28  92 0 25 9 193 177 93 51 2 88",
  `1943` = "43 14 4 6 5 9 0 124 47 18  9 7 30 45 23 7 9 3 16 19  6 5 65 3 10 0 2 173 0 26  39 11 13 1 1 8 0 1 21 50  15 1 10 1 66 32 7 6 4 38",
  `1944` = "20 8 0 5 0 7 1 54 23 3  10 1 11 30 10 0 4 1 9 6  4 4 78 3 3 2 1 182 0 4  43 1 3 2 1 2 1 0 10 26  9 0 1 3 17 4 4 5 0 12",
  `1945` = "6 3 0 2 1 2 0 26 9 4  5 0 1 7 7 0 0 6 8 0  3 2 10 2 1 0 1 97 5 0  19 0 2 3 0 1 0 0 3 40  15 0 3 1 10 7 2 5 0 2",
  `1946` = "3 10 0 2 0 3 2 25 13 0  20 1 1 13 4 0 2 6 5 2  4 0 5 0 0 0 3 31 0 1  0 1 0 0 0 4 0 0 3 41  16 0 6 0 3 1 0 6 0 0")
printed_total <- rbind(
  data.table(year = 1933:1940, sex = "male", total = c(29L, 39L, 59L, 173L, 427L, 702L, 3465L, 3180L)),
  data.table(year = 1933:1940, sex = "female", total = c(3L, 1L, 1L, 4L, 23L, 55L, 81L, 145L)),
  data.table(year = 1941:1946, sex = "both", total = c(5401L, 2779L, 1053L, 628L, 321L, 237L)))
page <- function(y) fcase(y == 1933, 38L, y == 1935, 21L, y == 1939, 24L, y >= 1941, 47L, default = 22L)
one <- function(l, s) rbindlist(lapply(names(l), function(y) { x <- v(l[[y]]); stopifnot(length(x) == 50); data.table(year = as.integer(y), prov, sex = s, deaths = x) }))
p <- rbind(one(men, "male"), one(women, "female"), one(both, "both"))
chk <- merge(p[, .(sum = sum(deaths)), by = .(year, sex)], printed_total, by = c("year", "sex"), all = TRUE)[order(year, -sex)]
chk[, gap := total - sum]
print(chk)

# ---- 2. violent causes, detailed list, 1941-1946: men, women, total as printed ------------
labels <- c("Suicidios por envenenamiento", "Otros suicidios", "Infanticidio (menores de un año)", "Homicidio por arma de fuego",
  "Homicidio por instrumentos cortantes o punzantes", "Otros homicidios", "Accidentes de ferrocarriles y tranvías", "Accidentes de automóviles",
  "Otros accidentes de transportes terrestres", "Accidentes de transportes por agua", "Accidentes de transportes aéreos", "Accidentes en minas y canteras",
  "Accidentes agrícolas y forestales", "Accidentes por otras máquinas", "Envenenamiento por alimentos", "Absorción accidental de gases tóxicos",
  "Otros envenenamientos accidentales agudos", "Consecuencia de incendio", "Quemaduras accidentales, aparte incendio", "Sofocación mecánica accidental",
  "Sumersión accidental", "Traumatismo accidental por arma de fuego", "Traumatismo accidental por cortantes o punzantes",
  "Traumatismo accidental por caída, aplastamiento, etc.", "Cataclismo", "Violencias ejercidas por animales", "Hambre o sed", "Frío excesivo",
  "Calor excesivo", "Rayo", "Otros accidentes por corrientes eléctricas", "Ataques de animales venenosos", "Otros accidentes",
  "Muerte de militares en guerra", "Muerte de civiles por guerra", "Ejecuciones judiciales")
# one line per year and column: rubrics 163 to 198, then the printed total of the group
w <- list(
  `1941` = list(
    male   = "57 1256 5 376 29 2086 345 194 46 30 33  114 27 45 98 203 99 72 186 100 1196 253 32 1012 2 13 773 146 48 42 106 10 4228 4737 1928 2922  22849",
    female = "51 428 3 20 8 126 102 46 10 2 0  0 1 19 91 66 51 40 284 26 353 28 4 263 1 9 320 23 24 8 10 5 1098 0 122 63  3705",
    both   = "108 1684 8 396 37 2212 447 240 56 32 33  114 28 64 189 269 150 112 470 126 1549 281 36 1275 3 22 1093 169 72 50 116 15 5326 4737 2050 2985  26554"),
  `1942` = list(
    male   = "32 1094 4 399 18 1549 281 193 28 48 11  99 28 36 84 160 80 9 202 34 983 286 11 786 0 6 503 65 32 37 97 9 2337 2305 1637 1911  15394",
    female = "44 428 0 45 7 62 99 46 13 5 0  1 2 9 59 46 56 10 217 8 272 14 3 250 0 2 339 14 16 11 5 1 629 0 110 40  2863",
    both   = "76 1522 4 444 25 1611 380 239 41 53 11  100 30 45 143 206 136 19 419 42 1255 300 14 1036 0 8 842 79 48 48 102 10 2966 2305 1747 1951  18257"),
  `1943` = list(
    male   = "10 1074 2 183 28 567 278 150 46 52 27  137 28 25 66 174 55 11 167 39 969 321 12 723 5 10 187 37 34 43 106 5 2106 2859 1049 1062  12647",
    female = "27 368 0 33 7 46 94 27 8 1 1  0 2 3 55 59 55 21 180 8 199 18 3 216 2 3 128 14 24 12 15 3 582 0 57 9  2280",
    both   = "37 1442 2 216 35 613 372 177 54 53 28  137 30 28 121 233 110 32 347 47 1168 339 15 939 7 13 315 51 58 55 121 8 2688 2859 1106 1071  14927"),
  `1944` = list(
    male   = "22 1057 5 128 31 463 333 129 41 89 43  159 20 39 77 185 67 24 162 47 907 238 11 963 3 4 161 49 28 66 112 12 1990 4474 1410 792  14341",
    female = "29 341 2 17 6 22 88 39 8 0 0  3 3 2 68 66 40 19 185 11 230 22 11 235 0 1 106 10 22 13 13 4 588 0 67 11  2282",
    both   = "51 1398 7 145 37 485 421 168 49 89 43  162 23 41 145 251 107 43 347 58 1137 260 22 1198 3 5 267 59 50 79 125 16 2578 4474 1477 803  16623"),
  `1945` = list(
    male   = "17 950 3 140 14 208 239 145 50 79 18  79 27 30 74 195 71 13 184 32 803 256 9 797 1 7 138 46 25 32 81 2 2004 2849 941 374  10933",
    female = "21 339 1 10 11 21 57 38 12 0 0  4 0 0 48 64 42 8 216 8 193 18 4 207 0 1 98 11 9 10 5 2 563 0 55 8  2084",
    both   = "38 1289 4 150 25 229 296 183 62 79 18  83 27 30 122 259 113 21 400 40 996 274 13 1004 1 8 236 57 34 42 86 4 2567 2849 996 382  13017"),
  `1946` = list(
    male   = "16 1064 1 197 19 160 283 170 40 64 38  120 16 31 75 183 69 19 224 31 915 240 9 936 1 7 832 51 30 27 94 8 1898 2028 645 137  10678",
    female = "19 385 2 26 3 21 81 46 3 0 1  1 3 1 66 81 43 14 247 16 264 6 5 255 1 0 288 11 26 7 13 3 656 0 34 3  2631",
    both   = "35 1449 3 223 22 181 364 216 43 64 39  121 19 32 141 264 112 33 471 47 1179 246 14 1191 2 7 1120 62 56 34 107 11 2554 2028 679 140  13309"))
cz <- rbindlist(lapply(names(w), function(y) rbindlist(lapply(names(w[[y]]), function(s) { x <- v(w[[y]][[s]]); if (length(x) != 37) stop(y, s, length(x))
  data.table(year = as.integer(y), cause_no = c(163:198, 999L), sex = s, deaths = x) }))))
colgap <- cz[, .(gap = deaths[cause_no == 999] - sum(deaths[cause_no != 999])), by = .(year, sex)]
rows <- dcast(cz, year + cause_no ~ sex, value.var = "deaths"); rows[, gap := both - male - female]
cat("columns not adding up:\n"); print(colgap[gap != 0]); cat("rows not adding up:\n"); print(rows[gap != 0])

# against the abridged list (another table of the volumes, read apart): 41 homicide, 42 cars, 43 other violent, 40 suicide
n <- fread(paste0(ref, "spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv"), encoding = "UTF-8", colClasses = list(character = "cause_no"))
n <- n[year >= 1941 & age_group == "total" & sex %in% c("male", "female") & cause_no %in% c("40", "41", "42", "43"), .(year, sex, ab = as.integer(cause_no), abridged = deaths)]
d <- cz[sex != "both" & cause_no != 999, .(detailed = sum(deaths)), by = .(year, sex, ab = fcase(cause_no <= 164, 40L, cause_no <= 168, 41L, cause_no == 170, 42L, default = 43L))]
d <- merge(d, n, by = c("year", "sex", "ab"), all = TRUE); d[, gap := detailed - abridged]
cat("against the abridged list,", nrow(d), "cells; different:\n"); print(d[is.na(gap) | gap != 0])
stopifnot(all(chk$gap == 0), all(colgap$gap == 0), all(rows$gap == 0))

# ---- write ------------------------------------------------------------------------------
sp <- chk[, .(year, province = "Spain", province_code = "00", sex, deaths = total)]
p <- rbind(p, sp)
p <- rbind(p, p[sex != "both", .(sex = "both", deaths = sum(deaths)), by = .(year, province, province_code)])
p[, `:=`(printed = fifelse(year <= 1940 & sex == "both", "no", "yes"), pdf_page = page(year))]
setorder(p, year, province_code, sex)
fwrite(p, paste0(ref, "spain_ine_deaths_prison_province_1933-1946.csv"))
cz[, `:=`(cause_label = c(labels, "Total del grupo XVII")[match(cause_no, c(163:198, 999L))],
  group = fcase(cause_no == 999, "total", cause_no <= 164, "suicide", cause_no <= 168, "homicide", cause_no %in% 196:197, "war", cause_no == 198, "execution", cause_no == 189, "hunger or thirst", default = "accident"),
  deferred_registrations = fifelse(cause_no %in% 196:198, "yes", "no"), pdf_page = fifelse(cause_no <= 173, 92L, 93L))]
cz[, cause_no := fifelse(cause_no == 999, "total", as.character(cause_no))]
fwrite(cz[, .(year, cause_no, cause_label, group, deferred_registrations, sex, deaths, pdf_page)], paste0(ref, "spain_ine_deaths_violent_causes_detailed_national_1941-1946.csv"))
cat("\nprisons, both sexes:\n"); print(p[province_code == "00" & sex == "both", .(year, deaths)])
cat("\nby group, both sexes:\n"); print(dcast(cz[sex == "both"], group ~ year, value.var = "deaths", fun.aggregate = sum))
cat("\nlargest provinces, 1940-1942:\n"); print(p[sex == "both" & province_code != "00" & year %in% 1940:1942, .(deaths = sum(deaths)), by = province][order(-deaths)][1:12])
