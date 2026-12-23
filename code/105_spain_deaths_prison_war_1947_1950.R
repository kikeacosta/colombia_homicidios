# Spain 1947-1950 (INE, Movimiento natural de la poblacion): three tables that continue
# the series of the volumes up to 1946
#
# 1. Deaths by province and sex (table XXV).
# 2. Deaths in prisons by province, both sexes together (last column of table XXIX).
# 3. Violent causes of the detailed list, whole country (table XL, rubrics 163-198), with
#    war and executions, "Con inscripciones diferidas".
# The figures were read from page images on 2026-12-23 and are typed below as printed.
# The script stops if a column or a row does not add up to its printed total
# (one misprint of the volumes is corrected: see Zaragoza 1947).
# The files are separate from those up to 1946 so that the models keep their input.
# Table 1 is also compared with the INE's own historical series (tables 6553 and 6559,
# only the total of both sexes before 1960), if the files are on this computer.
# Output, in data_input/reference/, each with its _notes.md:
#   spain_ine_deaths_province_sex_1947-1950.csv
#   spain_ine_deaths_prison_province_1947-1950.csv
#   spain_ine_deaths_violent_causes_detailed_national_1947-1950.csv
suppressMessages(library(data.table))
ref <- "data_input/reference/"
prov <- fread(paste0(ref, "spain_ine_deaths_province_sex_age_1933-1946.csv"), encoding = "UTF-8", colClasses = list(character = "province_code"))
prov <- unique(prov[province_code != "00", .(province, province_code)])[order(province_code)]
stopifnot(nrow(prov) == 50)
v <- function(s) as.integer(strsplit(trimws(s), "[ \n]+")[[1]])

# ---- 1. deaths by province and sex: 50 provinces in printed order, then the printed total ----
d <- list(
  `1947` = list(
    total  = "1325 4673 7219 4145 3132 9097 4568 24254 4707 6686  8362 4144 6269 9163 12025 3897 3728 8679 2520 3639  4550 3120 9013 6903 3643 2692 6865 20211 8923 7928  4608 6458 10639 3345 3836 8514 5148 3977 4438 2525  13077 1935 4441 3104 5504 15795 4501 5310 4481 7753  325289",
    male   = "718 2464 3678 2091 1633 4726 2307 12356 2494 3452  4381 2109 3232 4895 5803 2038 1945 4557 1353 1917  2349 1659 4728 3488 1908 1380 3468 10556 4669 4112  2535 3152 5408 1788 1885 4015 2590 1992 2309 1303  6951 1003 2354 1660 2832 8286 2339 2842 2259 3928  167897",
    female = "607 2209 3541 2054 1499 4371 2261 11898 2213 3234  3981 2035 3037 4268 6222 1859 1783 4122 1167 1722  2201 1461 4285 3415 1735 1312 3397 9655 4254 3816  2073 3306 5231 1557 1951 4499 2558 1985 2129 1222  6126 932 2087 1444 2672 7509 2162 2468 2222 3645  157392"),
  `1948` = list(
    total  = "1163 4199 6713 4093 2868 8802 4230 21651 4515 6485  7547 3923 5923 8363 10719 3765 3525 8168 2239 3540  4348 2923 8447 6639 3491 2462 6208 17575 8026 7320  3895 5556 9824 3076 3871 7633 4667 4010 4312 2076  11865 1803 4140 2945 5098 14463 4221 5130 4386 6981  299822",
    male   = "639 2223 3471 2062 1537 4637 2135 11307 2452 3501  4034 1959 3084 4429 5302 1920 1824 4257 1169 1864  2304 1497 4504 3407 1840 1313 3113 9197 4299 3772  2086 2772 5074 1618 1882 3642 2409 1983 2190 1127  6337 928 2124 1583 2590 7547 2093 2746 2198 3611  155592",
    female = "524 1976 3242 2031 1331 4165 2095 10344 2063 2984  3513 1964 2839 3934 5417 1845 1701 3911 1070 1676  2044 1426 3943 3232 1651 1149 3095 8378 3727 3548  1809 2784 4750 1458 1989 3991 2258 2027 2122 949  5528 875 2016 1362 2508 6916 2128 2384 2188 3370  144230"),
  `1949` = list(
    total  = "1331 4299 7226 4017 2925 9004 4521 24383 4632 6572  8338 4136 5964 9435 11223 3974 3974 8232 2470 3752  4496 2979 8630 6502 3729 2674 6365 18590 8890 7624  4279 5955 9791 3057 3606 7866 4997 3744 4089 2365  14251 1982 4585 3108 5463 15736 4113 5165 4177 7092  316308",
    male   = "710 2246 3678 1995 1546 4677 2245 12290 2380 3334  4473 2108 3114 4957 5392 2019 2034 4299 1258 1990  2407 1577 4586 3351 1980 1359 3162 9604 4739 4006  2286 2922 5033 1613 1770 3810 2556 1789 2128 1278  7697 1028 2341 1667 2793 8297 2179 2758 2159 3628  163248",
    female = "621 2053 3548 2022 1379 4327 2276 12093 2252 3238  3865 2028 2850 4478 5831 1955 1940 3933 1212 1762  2089 1402 4044 3151 1749 1315 3203 8986 4151 3618  1993 3033 4758 1444 1836 4056 2441 1955 1961 1087  6554 954 2244 1441 2670 7439 1934 2407 2018 3464  153060"),
  `1950` = list(
    total  = "1266 4225 6738 3923 2829 8547 4361 23136 4380 6062  7702 3797 6288 8949 10754 3737 3868 8058 2292 3571  4137 2713 8377 6186 3601 2402 5874 18368 8307 7691  3924 5300 9376 2998 3388 7417 4629 3537 4221 2322  13005 1739 4379 2900 5260 14755 4011 5135 3889 6665  300989",
    male   = "681 2162 3347 1895 1494 4437 2207 11712 2286 3167  4028 1875 3166 4743 5175 1923 2005 4162 1177 1901  2207 1429 4423 3166 1895 1186 2887 9401 4427 3911  2068 2603 4822 1581 1675 3527 2397 1759 2166 1174  6839 872 2258 1515 2646 7683 2076 2710 1987 3370  154203",
    female = "585 2063 3391 2028 1335 4110 2154 11424 2094 2895  3674 1922 3122 4206 5579 1814 1863 3896 1115 1670  1930 1284 3954 3020 1706 1216 2987 8967 3880 3780  1856 2697 4554 1417 1713 3890 2232 1778 2055 1148  6166 867 2121 1385 2614 7072 1935 2425 1902 3295  146786"))
all <- rbind(prov, data.table(province = "Spain", province_code = "00"))
s <- rbindlist(lapply(names(d), function(y) rbindlist(lapply(names(d[[y]]), function(k) { x <- v(d[[y]][[k]]); if (length(x) != 51) stop(y, k, length(x))
  data.table(year = as.integer(y), all, sex = k, deaths = x) }))))
# misprint: Zaragoza 1947 has 7,753 in print, but its men (3,928) and women (3,645) make 7,573,
# which is also what the printed total of Spain and the INE historical series need
s[, `:=`(printed = deaths, note = "")]
s[year == 1947 & province_code == "50" & sex == "total", `:=`(deaths = 7573L, note = "misprint in the volume (7753) corrected: men + women = 7573")]
sc <- s[, .(gap = deaths[province_code == "00"] - sum(deaths[province_code != "00"])), by = .(year, sex)]
sr <- dcast(s, year + province_code + province ~ sex, value.var = "deaths"); sr[, gap := total - male - female]
cat("province and sex, columns not adding up:\n"); print(sc[gap != 0]); cat("rows not adding up:\n"); print(sr[gap != 0])

# ---- 2. prisons: 50 provinces, then the printed total; 0 = a dash in print ------------------
pr <- list(
  `1947` = "13 5 0 3 1 1 0 25 6 2  12 1 2 7 5 2 0 11 3 0  1 1 5 4 2 0 4 52 10 1  0 2 1 1 0 4 0 0 10 42  11 0 4 0 0 3 1 6 1 0  265",
  `1948` = "17 3 0 0 0 3 0 29 2 2  13 3 4 18 1 1 1 5 2 0  1 0 1 1 0 3 1 44 3 2  0 1 2 0 0 4 0 1 3 49  8 0 3 0 1 1 2 0 0 1  236",
  `1949` = "18 2 0 2 0 3 1 38 9 1  7 1 2 31 3 0 0 0 0 1  5 1 1 0 0 0 1 45 16 1  1 0 16 1 0 7 2 0 9 37  7 0 2 0 0 2 0 3 0 1  277",
  `1950` = "9 3 0 3 0 3 0 27 3 1  24 1 1 27 1 0 2 0 1 0  0 0 5 0 0 0 0 30 46 3  0 0 51 1 0 3 1 0 2 45  12 0 3 0 0 2 0 1 0 0  311")
p <- rbindlist(lapply(names(pr), function(y) { x <- v(pr[[y]]); if (length(x) != 51) stop(y, length(x)); data.table(year = as.integer(y), all, sex = "both", deaths = x) }))
pc <- p[, .(printed = deaths[province_code == "00"], gap = deaths[province_code == "00"] - sum(deaths[province_code != "00"])), by = year]
cat("prisons:\n"); print(pc)

# ---- 3. violent causes: rubrics 163 to 198, then the printed total of the group --------------
w <- list(
  `1947` = list(
    male   = "27 996 3 279 20 154 243 176 29 84 31  56 15 39 67 222 47 15 183 38 1006 267 7 999 21 11 127 34 21 63 112 2 2095 976 641 79  9185",
    female = "20 352 3 26 5 22 60 41 11 2 1  2 1 5 50 56 53 9 238 8 267 9 1 368 3 2 105 10 13 7 16 1 643 6 25 0  2441",
    both   = "47 1348 6 305 25 176 303 217 40 86 32  58 16 44 117 278 100 24 421 46 1273 276 8 1367 24 13 232 44 34 70 128 3 2738 982 666 79  11626"),
  `1948` = list(
    male   = "31 1233 3 216 11 107 246 227 52 52 39  93 11 27 34 166 76 19 152 50 837 233 17 851 1 6 140 17 17 24 107 2 1983 1013 492 108  8693",
    female = "25 425 1 12 4 20 61 59 8 0 6  0 3 1 42 44 51 12 198 13 198 16 4 240 0 0 104 6 18 9 21 0 653 0 37 1  2292",
    both   = "56 1658 4 228 15 127 307 286 60 52 45  93 14 28 76 210 127 31 350 63 1035 249 21 1091 1 6 244 23 35 33 128 2 2636 1013 529 109  10985"),
  `1949` = list(
    male   = "29 1272 2 172 16 76 301 234 53 23 10  110 18 45 48 200 86 11 151 33 773 192 10 919 2 11 184 23 26 103 83 2 1844 663 421 90  8236",
    female = "25 382 1 2 13 20 79 51 13 1 2  0 4 5 34 65 64 13 275 7 245 14 3 266 0 1 130 7 14 29 10 2 593 0 33 1  2404",
    both   = "54 1654 3 174 29 96 380 285 66 24 12  110 22 50 82 265 150 24 426 40 1018 206 13 1185 2 12 314 30 40 132 93 4 2437 663 454 91  10640"),
  `1950` = list(
    male   = "22 1115 1 98 9 75 293 281 40 41 47  91 19 29 43 191 55 16 183 27 851 178 8 908 6 6 166 34 29 64 111 4 1685 548 392 57  7723",
    female = "25 356 2 10 6 12 54 94 5 1 0  0 3 1 31 81 66 16 209 7 184 4 0 231 4 1 112 7 16 14 10 2 659 0 15 0  2238",
    both   = "47 1471 3 108 15 87 347 375 45 42 47  91 22 30 74 272 121 32 392 34 1035 182 8 1139 10 7 278 41 45 78 121 6 2344 548 407 57  9961"))
cz <- rbindlist(lapply(names(w), function(y) rbindlist(lapply(names(w[[y]]), function(k) { x <- v(w[[y]][[k]]); if (length(x) != 37) stop(y, k, length(x))
  data.table(year = as.integer(y), cause_no = c(163:198, 999L), sex = k, deaths = x) }))))
cc <- cz[, .(gap = deaths[cause_no == 999] - sum(deaths[cause_no != 999])), by = .(year, sex)]
cr <- dcast(cz, year + cause_no ~ sex, value.var = "deaths"); cr[, gap := both - male - female]
cat("violent causes, columns not adding up:\n"); print(cc[gap != 0]); cat("rows not adding up:\n"); print(cr[gap != 0])

# ---- table 1 against the INE historical series: 6553 (all deaths) less 6559 (under 24 hours) ----
dir <- c("data_input/spain_mortality/ine_serie_historica/", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/ine_serie_historica/")
dir <- dir[file.exists(paste0(dir, "ine_6553.csv")) & file.exists(paste0(dir, "ine_6559.csv"))][1]
if (is.na(dir)) cat("INE series not on this computer: comparison skipped\n") else {
  rd <- function(i) { x <- fread(paste0(dir, "ine_", i, ".csv"), sep = ";", encoding = "UTF-8", colClasses = "character")[Sexo == "Total"]
    if ("Edad" %in% names(x)) x <- x[startsWith(Edad, "de")]
    x[, .(code = fifelse(Provincias == "", "00", substr(Provincias, 1, 2)), year = as.integer(Periodo), n = as.integer(gsub(".", "", Total, fixed = TRUE)))] }
  a <- merge(rd(6553), rd(6559)[, .(code, year, h24 = n)], by = c("code", "year"), all.x = TRUE)[year %in% 1947:1950]
  # Ceuta (51) and Melilla (52) have rows of their own in 6553 and none in 6559; the volumes leave them out
  cm <- a[code %in% c("51", "52"), .(ceuta_melilla = sum(n)), by = year]
  m <- merge(s[sex == "total", .(code = province_code, year, province, deaths)], a[!code %in% c("51", "52"), .(code, year, series = n - h24)], by = c("code", "year"), all = TRUE)
  m <- merge(m, cm, by = "year"); m[code == "00", series := series - ceuta_melilla]; m[, gap := series - deaths]
  cat("against the INE series,", nrow(m), "cells, equal:", sum(m$gap == 0, na.rm = TRUE), "; different or unmatched:\n"); print(m[is.na(gap) | gap != 0])
  stopifnot(nrow(m) == 204)
  cat("Ceuta and Melilla, not in the table of the volumes:\n"); print(cm)
}
stopifnot(all(sc$gap == 0), all(sr$gap == 0), all(pc$gap == 0), all(cc$gap == 0), all(cr$gap == 0))

# ---- write ----------------------------------------------------------------------------------
p25 <- c(`1947` = 44L, `1948` = 44L, `1949` = 43L, `1950` = 45L); pg <- function(y) unname(p25[as.character(y)])
s[, pdf_page := pg(year)]; setcolorder(s, c("year", "province", "province_code", "sex", "deaths", "printed", "pdf_page", "note")); setorder(s, year, province_code, sex)
fwrite(s, paste0(ref, "spain_ine_deaths_province_sex_1947-1950.csv"))
p[, `:=`(printed = "yes", pdf_page = pg(year) + 4L)]; setorder(p, year, province_code)
fwrite(p, paste0(ref, "spain_ine_deaths_prison_province_1947-1950.csv"))
o <- fread(paste0(ref, "spain_ine_deaths_violent_causes_detailed_national_1941-1946.csv"), encoding = "UTF-8", colClasses = list(character = "cause_no"))
cz[, cause_no := fifelse(cause_no == 999, "total", as.character(cause_no))]
cz <- unique(o[, .(cause_no, cause_label, group, deferred_registrations)])[cz, on = "cause_no"]
stopifnot(!anyNA(cz))
cz[, pdf_page := pg(year) + fifelse(cause_no %in% as.character(163:173), 49L, 50L)]
fwrite(cz[, .(year, cause_no, cause_label, group, deferred_registrations, sex, deaths, pdf_page)], paste0(ref, "spain_ine_deaths_violent_causes_detailed_national_1947-1950.csv"))
cat("\nby group, both sexes, 1941-1950:\n"); print(dcast(rbind(o, cz, fill = TRUE)[sex == "both"], group ~ year, value.var = "deaths", fun.aggregate = sum))
s6 <- fread(paste0(ref, "spain_ine_deaths_province_sex_1926-1946.csv"), encoding = "UTF-8", colClasses = list(character = "province_code"))[period == "year" & year %in% c(1933:1935, 1940:1946), .(year, province_code, sex, deaths)]
cat("\nmen per 100 women among all deaths:\n"); z <- rbind(s6, s[, .(year, province_code, sex, deaths)])[province_code != "00", .(ratio = round(100 * sum(deaths[sex == "male"]) / sum(deaths[sex == "female"]), 1)), by = year]; print(z)
