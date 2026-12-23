# Spain, whole country, 1926-1932: deaths by cause, sex and age group, and deaths by
# month and sex (INE, Movimiento de la poblacion). Earlier part of the series built by
# code/94_spain_national_cause_age.R (1933-1946).
#
# Input (gitignored, SPAIN_DATA/work/spain_national_pre/y<year>/), transcribed by agents
# from 300-dpi page images: national_<year>.csv, labels_<year>.csv, months_<year>.csv.
# Lists: abridged list of 38 causes in 1926-1930, 43 causes in 1931-1932 (as in 1933).
# Checks: columns against the TOTAL row, rows against the all-ages total, all ages by sex
# against the provinces. A cell takes the value implied by the totals only where its row
# and its column imply the same one; the printed value stays in `printed`.
# Output, in data_input/reference/:
#   spain_ine_deaths_cause_sex_agegroup_national_1926-1932.csv and _notes.md
#   spain_ine_deaths_month_sex_national_1926-1932.csv
suppressMessages(library(data.table))
wd <- file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "work/spain_national_pre")
ref <- fread("data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv", encoding = "UTF-8", colClasses = list(character = "province_code"))
ref <- ref[period == "year" & !is.na(province_code) & province_code != "" & sex %in% c("male", "female"), .(ref = sum(deaths)), by = .(year, sex)]
group_names <- c("total of all causes", "violent deaths (homicide, war, executions)", "suicide", "accidents and other violent or accidental deaths",
                 "sudden death", "ill-defined or unspecified causes", "diseases of the heart", "other diseases of the circulatory system",
                 "tuberculosis of the respiratory system", "other tuberculosis", "typhus (exanthematic)", "typhoid and paratyphoid fever",
                 "influenza", "pneumonia, bronchopneumonia and bronchitis", "diarrhoea and enteritis",
                 "nutritional deficiencies and avitaminoses", "senility", "cancer and other malignant tumours")
# same groups as script 94; the first pattern that fits is used
map <- rbindlist(list(
  list("^TOTAL", 1L, ""),
  list("^Homicidio", 2L, "homicide only"),
  list("^Suicidio", 3L, ""),
  list("^Muertes violentas \\(excepto", NA, "1926-1930: homicide and accidents together (groups 2 and 4)"),
  list("^Muerte violenta|^Otras muertes violentas", 4L, "homicide has its own rubric"),
  list("^Causas no|^Enfermedades desconocidas", 6L, "groups 5 and 6 cannot be separated"),
  list("^Enfermedades (org.nicas )?del coraz", 7L, ""),
  list("^Otras enfermedades del aparato circulatorio", 8L, ""),
  list("^Hemorragia|^Lesiones intracraneanas", 8L, "loose: cerebral haemorrhage and softening, as in the province table"),
  list("^Tuberculosis del aparato respiratorio|^Tuberculosis de los pulmones", 9L, ""),
  list("^Tuberculosis de las meninges|^Otras tuberculosis", 10L, ""),
  list("^Tifus exantem", 11L, ""), list("^Fiebres? tifoidea", 12L, ""), list("^Gripe", 13L, ""),
  list("^Bronquitis|^Neumon", 14L, "1926-1930: bronchopneumonia may be under other respiratory diseases (cause 23), not in this group"),
  list("^Diarrea y enteritis", 15L, "1926-1930: under two years only"),
  list("^Senilidad", 17L, ""), list("^C.ncer", 18L, "")))
setnames(map, c("pattern", "group", "group_note"))

out <- list(); chk <- list(); mon <- list()
for (y in 1926:1932) {
  x <- fread(file.path(wd, sprintf("y%d/national_%d.csv", y, y)), encoding = "UTF-8", colClasses = list(character = c("cause_no", "age_group", "note")))
  x[is.na(note), note := ""]; x[grepl("^total", cause_no, ignore.case = TRUE), cause_no := "total"]
  stopifnot(!anyDuplicated(x[, .(cause_no, age_group, sex)]))
  s <- x[sex %in% c("male", "female")]; s[, deaths := as.integer(deaths)]
  s[, col_gap := deaths[cause_no == "total"] - sum(deaths[cause_no != "total"]), by = .(age_group, sex)]
  s[, row_gap := deaths[age_group == "total"] - sum(deaths[age_group != "total"]), by = .(cause_no, sex)]
  s[, printed := deaths]
  s[cause_no != "total" & age_group != "total" & col_gap != 0 & col_gap == row_gap, deaths := printed + col_gap]
  s[cause_no != "total" & age_group == "total" & col_gap != 0 & col_gap == -row_gap, deaths := printed + col_gap] # all-ages total of a cause
  # two cells of a column or row must not both be set
  stopifnot(!anyDuplicated(s[deaths != printed, .(age_group, sex)]), !anyDuplicated(s[deaths != printed, .(cause_no, sex)]))
  s[deaths != printed, note := trimws(paste0("printed ", printed, "; row and column totals both imply ", deaths, fifelse(note == "", "", "; "), note))]
  cg <- s[, .(g = deaths[cause_no == "total"] - sum(deaths[cause_no != "total"])), by = .(age_group, sex)]
  rg <- s[, .(g = deaths[age_group == "total"] - sum(deaths[age_group != "total"])), by = .(cause_no, sex)]
  n <- merge(s[cause_no == "total" & age_group == "total", .(sex, deaths)], ref[year == y], by = "sex")
  m <- fread(file.path(wd, sprintf("y%d/months_%d.csv", y, y)), encoding = "UTF-8", colClasses = list(character = c("month", "note"), integer = "year")); m[is.na(note), note := ""]
  mm <- m[month != "total"]; mt <- m[month == "total"]
  chk[[length(chk) + 1]] <- data.table(year = y, causes = uniqueN(s$cause_no) - 1L, cols_ok = sum(cg$g == 0), cols = nrow(cg), rows_ok = sum(rg$g == 0), rows = nrow(rg),
    set = sum(s$deaths != s$printed), male = n[sex == "male", deaths], ref_male = n[sex == "male", ref], female = n[sex == "female", deaths], ref_female = n[sex == "female", ref],
    months_ok = nrow(mm) == 12 && all(m$male + m$female == m$both) && sum(mm$male) == mt$male && sum(mm$female) == mt$female && mt$male == n[sex == "male", ref] && mt$female == n[sex == "female", ref],
    left = paste(c(cg[g != 0, sprintf("age %s %s %d", age_group, sex, g)], rg[g != 0, sprintf("cause %s %s %d", cause_no, sex, g)]), collapse = "; "))
  lab <- unique(s[, .(cause_no, cause_label)], by = "cause_no"); lab[, `:=`(group = NA_integer_, group_note = "")]
  done <- rep(FALSE, nrow(lab))
  for (i in seq_len(nrow(map))) { k <- !done & grepl(map$pattern[i], lab$cause_label); lab[k, `:=`(group = map$group[i], group_note = map$group_note[i])]; done <- done | k }
  lab[cause_no == "total", `:=`(group = 1L, group_note = "")]
  if (y > 1930) lab[, group_note := sub("^1926-1930:.*", "", group_note)]
  s <- merge(s, lab[, .(cause_no, group, group_note)], by = "cause_no")
  out[[length(out) + 1]] <- s[, .(year = y, list = if (y <= 1930) "abridged list of 38 causes (1926-1930)" else "abridged list of 43 causes (1931-1940)",
    cause_no, cause_label, group, group_name = group_names[group], group_note, age_group, sex, deaths, printed, pdf_page, note)]
  mon[[length(mon) + 1]] <- m[, .(year = y, month, male, female, both, note)]
}
res <- rbindlist(out); chk <- rbindlist(chk); mon <- rbindlist(mon)
res[, `:=`(o = fifelse(cause_no == "total", 0L, suppressWarnings(as.integer(cause_no))), a = fcase(age_group == "<1", 0L, age_group == "unknown", 900L, age_group == "total", 901L, default = suppressWarnings(as.integer(sub("[-+].*", "", age_group)))))]
setorder(res, year, o, a, sex); res[, `:=`(o = NULL, a = NULL)]
print(chk[, !"left"]); print(chk[left != "", .(year, left)]); print(res[deaths != printed, .(year, cause_no, age_group, sex, printed, deaths)])
base <- "data_input/reference/spain_ine_deaths_cause_sex_agegroup_national_1926-1932"
fwrite(res, paste0(base, ".csv")); fwrite(mon, "data_input/reference/spain_ine_deaths_month_sex_national_1926-1932.csv")
nl <- c("# Spain: deaths by cause, sex and age group, and by month, whole country, 1926-1932", "",
  sprintf("Data: `%s.csv` and `spain_ine_deaths_month_sex_national_1926-1932.csv`. Built by `code/101_spain_national_1926_1932.R`. Continues in `spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv`.", basename(base)), "",
  "Source: INE archive, *Movimiento de la población de España*, tables \"Resumen general de las defunciones clasificadas por causas de muerte y por grupos de edades\" and \"Resumen de las defunciones por meses\". Transcribed from page images by agents.", "",
  "The abridged list has 38 causes in 1926-1930 and 43 in 1931-1932, so most rubrics break in 1931. In 1926-1930 violent deaths are one rubric (homicide and accidents together); homicide is separate from 1931. The open age band is 60+. The archive has no table by province and age, or by province and cause, for these years.", "",
  "`deaths` is the value to use, `printed` the value in the volume; they differ only where the row and the column of the cell both imply another value (see `note`). `group` as in the 1933-1946 file.", "",
  "## Checks", "", "| year | causes | columns adding up | rows adding up | cells set | men (provinces) | women (provinces) | months add up | still open (total minus sum) |", "|---|---|---|---|---|---|---|---|---|",
  chk[, sprintf("| %d | %d | %d of %d | %d of %d | %d | %d (%d) | %d (%d) | %s | %s |", year, causes, cols_ok, cols, rows_ok, rows, set, male, ref_male, female, ref_female, fifelse(months_ok, "yes", "no"), left)], "",
  "## Notes in the data", "", res[note != "", sprintf("- %d, cause %s, %s %s: %s", year, cause_no, age_group, sex, note)])
writeLines(enc2utf8(nl), paste0(base, "_notes.md"), useBytes = TRUE)
