# Spain, deaths by province, sex, age group and cause (table XXIII of the INE volumes, 1933-1940,
# abridged list of 43 causes; the causes read so far), and national deaths by month, sex, marital
# state and infancy 1933-1940. Assembles the transcribed tables of
# SPAIN_DATA/work/spain_prov_age_cause and work/spain_months (code/spain_ocr/prov_age_cause_*).
suppressMessages(library(data.table))
dir <- Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"); out <- "data_input/reference/"
g <- fread(paste0(out, "spain_ine_deaths_province_cause_groups_sex_1933-1946.csv"), encoding = "UTF-8", colClasses = list(character = c("province_code", "item")))
r <- unique(g[year == 1935, .(province, province_code)]); r[, key := gsub("[^a-z]", "", tolower(iconv(sub(" ?\\(.*", "", province), "UTF-8", "ASCII//TRANSLIT")))]
setorder(r, key); r[, row := .I]; stopifnot(nrow(r) == 50)
lab <- c(`1` = "Typhoid and paratyphoid fever", `2` = "Typhus", `3` = "Smallpox", `4` = "Measles", `5` = "Scarlet fever", `6` = "Whooping cough", `7` = "Diphtheria", `8` = "Influenza", `9` = "Plague", `10` = "Tuberculosis, respiratory", `11` = "Other tuberculosis", `12` = "Syphilis", `13` = "Malaria", `14` = "Other infectious and parasitic diseases", `15` = "Cancer and other malignant tumours", `16` = "Tumours not malignant or not specified", `17` = "Chronic rheumatism and gout", `18` = "Diabetes", `19` = "Alcoholism", `20` = "Other general diseases and chronic poisonings", `21` = "Tabes dorsalis and general paralysis", `22` = "Cerebral haemorrhage, embolism or thrombosis", `23` = "Other diseases of the nervous system and senses", `24` = "Diseases of the heart", `25` = "Other diseases of the circulatory system", `26` = "Bronchitis", `27` = "Pneumonia", `28` = "Other diseases of the respiratory system", `29` = "Diarrhoea and enteritis", `30` = "Appendicitis", `31` = "Diseases of the liver and biliary passages", `32` = "Other diseases of the digestive system", `33` = "Nephritis", `34` = "Other diseases of the genito-urinary system", `35` = "Puerperal septicaemia and infections", `36` = "Other diseases of pregnancy, childbirth and puerperium", `37` = "Diseases of the skin, bones and organs of movement", `38` = "Congenital debility, malformations, premature birth", `39` = "Senility", `40` = "Suicide", `41` = "Homicide", `42` = "Violent or accidental death, except suicide and homicide", `43` = "Ill-defined or unspecified")
f <- list.files(file.path(dir, "work/spain_prov_age_cause"), "^c[0-9]+_[0-9]{4}\\.csv$", recursive = TRUE, full.names = TRUE)
x <- rbindlist(lapply(f, fread, encoding = "UTF-8", colClasses = list(character = c("age_group", "note"))))[, province := NULL]
x[is.na(note), note := ""]; x[, printed := deaths]
# cells whose row and column totals both imply the same other value take it
fix <- data.table(year = c(1936, 1936, 1936, 1934, 1937), cause = c(41, 29, 43, 10, 3), row = c(51, 28, 46, 20, 51), age_group = c("unknown", "total", "total", "50-54", "15-19"), sex = c(rep("female", 4), "male"), new = c(249, 909, 165, 6, 1))
x[fix, on = .(year, cause, row, age_group, sex), `:=`(deaths = i.new, note = sprintf("set from the row and column totals; printed %d", printed))]
# 1938, Huelva: a broken mark read as 1, which the row and the column need
x[year == 1938 & cause == 40 & row == 21 & age_group == "50-54" & sex == "male", note := "broken mark on the page; 1 from the row and column totals"]
# any table where one column and one row alone fail, by the same amount: their crossing takes the value both imply
g1 <- x[, .(cg = deaths[row == 51] - sum(deaths[row <= 50])), by = .(year, cause, age_group, sex)][cg != 0 & sex != "both"]
g2 <- x[sex != "both", .(rg = deaths[age_group == "total"] - sum(deaths[age_group != "total"])), by = .(year, cause, row, sex)][rg != 0]
auto <- merge(g1[age_group != "total"], g2[row <= 50], by = c("year", "cause", "sex"))[cg == rg][, n := .N, by = .(year, cause, sex)][n == 1]
x[auto, on = .(year, cause, row, age_group, sex), `:=`(deaths = deaths + i.cg, note = sprintf("set from the row and column totals; printed %d", printed))]
cat("cells set from row and column:\n"); print(auto[, .(year, cause, row, age_group, sex, gap = cg)])
# 1935, ill-defined: in rows 2-14 of the last column the unit digits are printed one row too high; men and women
# (which equal the detailed list) give the total
b <- x[year == 1935 & cause == 43 & age_group == "total" & row <= 50, .(new = sum(deaths[sex != "both"]), old = deaths[sex == "both"]), by = row][new != old]
stopifnot(all(b$row %in% 2:14), sum(b$new) == sum(b$old))
x[b, on = .(row), new := i.new]; x[year == 1935 & cause == 43 & age_group == "total" & sex == "both" & !is.na(new), `:=`(deaths = new, note = sprintf("men + women; printed %d (unit digits of rows 2-14 printed one row off)", printed))]; x[, new := NULL]
bad <- rbind(x[, .(gap = deaths[row == 51] - sum(deaths[row <= 50])), by = .(year, cause, age_group, sex)][, k := "column"],
  x[sex != "both", .(gap = deaths[age_group == "total"] - sum(deaths[age_group != "total"])), by = .(year, cause, row, sex)][, k := "row"],
  x[age_group == "total", .(gap = deaths[sex == "both"] - sum(deaths[sex != "both"])), by = .(year, cause, row)][, k := "both"], fill = TRUE)[gap != 0]
stopifnot(nrow(bad) == 0)
x <- merge(x, rbind(r[, .(row, province, province_code)], data.table(row = 51L, province = "Spain", province_code = "00")), by = "row")
x[, cause_label := lab[as.character(cause)]]; stopifnot(!anyNA(x$cause_label))
x[, ao := match(age_group, c("<1", "1-4", paste0(seq(5, 65, 5), "-", seq(9, 69, 5)), "60+", "70+", "unknown", "total"))]; stopifnot(!anyNA(x$ao))
setorder(x, year, cause, row, ao, sex)
fwrite(x[, .(year, province, province_code, cause, cause_label, sex, age_group, deaths, printed, note)], paste0(out, "spain_ine_deaths_province_sex_age_cause_1933-1940.csv"))
m <- rbindlist(lapply(list.files(file.path(dir, "work/spain_months"), "^months_", full.names = TRUE), fread, colClasses = list(character = c("month", "note"))))
m[is.na(note), note := ""]; m[, printed := deaths]
# December 1939, widowed men: row and column both short by 1,000
m[year == 1939 & month == "12" & variable == "m_widowed", `:=`(deaths = 3932, note = "set from the row and column totals; printed 2932")]
mc <- m[, .(gap = deaths[month == "total"] - sum(deaths[month != "total"])), by = .(year, variable)][gap != 0]
w <- dcast(m, year + month ~ variable, value.var = "deaths"); for (v in c("m_divorced", "f_divorced")) if (v %in% names(w)) w[is.na(get(v)), (v) := 0]
mr <- w[, .(year, month, sexes = male + female - both, men = m_single + m_married + m_widowed + m_unknown + m_divorced - male, women = f_single + f_married + f_widowed + f_unknown + f_divorced - female)][sexes != 0 | men != 0 | women != 0]
fwrite(m, paste0(out, "spain_ine_deaths_month_sex_national_1933-1940.csv"))
cat(nrow(x), "rows;", uniqueN(x[, .(year, cause)]), "tables; months: columns off", nrow(mc), "; rows off:\n"); print(mc); print(mr); print(dcast(x[row == 51 & age_group == "total" & sex == "both"], cause_label ~ year, value.var = "deaths"))
# the 43 causes against all deaths by province, sex and age (another table, read apart)
a <- fread(paste0(out, "spain_ine_deaths_province_sex_age_1933-1946.csv"), encoding = "UTF-8", colClasses = list(character = c("age", "province_code")))[year <= 1940]
n <- suppressWarnings(as.integer(a$age))
a[, age_group := fcase(age == "unk", "unknown", is.na(n) | n >= 70, "70+", n == 0, "<1", n < 5, "1-4", default = "")]; a[age_group == "", age_group := paste0(as.integer(age) %/% 5 * 5, "-", as.integer(age) %/% 5 * 5 + 4)]
a[year == 1933 & age_group %in% c("60-64", "65-69", "70+"), age_group := "60+"]
s <- merge(a[, .(all = sum(deaths)), by = .(year, province, sex, age_group)], x[row <= 50 & sex != "both" & age_group != "total", .(causes = sum(deaths)), by = .(year, province, sex, age_group)], by = c("year", "province", "sex", "age_group"), all = TRUE)
cat("sum of the 43 causes = all deaths in", s[, sum(all == causes, na.rm = TRUE)], "of", nrow(s), "cells; not in:\n"); print(s[is.na(all) | is.na(causes) | all != causes])
