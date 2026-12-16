# Spain, deaths by cause, sex and age group for the whole country,
# 1933 and 1935-1946 (INE, Movimiento natural de la poblacion).
#
# Input (gitignored, under SPAIN_DATA/work/spain_national/y<year>/), transcribed
# by agents from 300-dpi page images following code/spain_ocr/national_agent_brief.md:
#   national_<year>.csv  year, pdf_page, cause_no, cause_label, age_group, sex, deaths, note
#   labels_<year>.csv    cause_no, cause_label, list_numbers
# Tables: XXIV (1933) / XXI (1935-1940), abridged list of 43 causes; XLII
# "Resumen de la Nacion" (1941-1946), abridged list of 44 causes.
#
# Checks printed here: every age x sex column adds up to the TOTAL row, every
# cause row adds up across ages to its all-ages total, and the all-ages TOTAL
# by sex equals the sum of the provinces in
# data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv.
#
# Output:
#   data_input/reference/spain_ine_deaths_cause_sex_agegroup_national_<years>.csv
#   data_input/reference/spain_ine_deaths_cause_sex_agegroup_national_<years>_notes.md
suppressMessages(library(data.table))
dir <- Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality")
wd <- file.path(dir, "work", "spain_national")
years <- as.integer(sub("^y", "", list.files(wd, pattern = "^y[0-9]{4}$")))
years <- years[file.exists(file.path(wd, sprintf("y%d/national_%d.csv", years, years)))]

group_names <- c("total of all causes", "violent deaths (homicide, war, executions)", "suicide", "accidents and other violent or accidental deaths",
                 "sudden death", "ill-defined or unspecified causes", "diseases of the heart", "other diseases of the circulatory system",
                 "tuberculosis of the respiratory system", "other tuberculosis", "typhus (exanthematic)", "typhoid and paratyphoid fever",
                 "influenza", "pneumonia, bronchopneumonia and bronchitis", "diarrhoea and enteritis",
                 "nutritional deficiencies and avitaminoses", "senility", "cancer and other malignant tumours")

# cause -> group, matched on the printed label; group_note says where the abridged
# rubric is wider or narrower than the group as defined for the province table
map <- rbindlist(list(
  list("^TOTAL", 1L, ""),
  list("^Homicidio", 2L, "homicide only; includes infanticide (list 172); war and executions (196-198) are in the violent-death rubric"),
  list("^Suicidio", 3L, ""),
  list("^Muerte violenta|^Otras muertes violentas", 4L, "1933-1940: list 176-198, includes war wounds and executions (196-198)"),
  list("^Accidentes de autom", 4L, ""),
  list("^Causas no", 6L, "includes sudden death (list 199); groups 5 and 6 cannot be separated"),
  list("^Enfermedades del coraz", 7L, ""),
  list("^Otras enfermedades del aparato circulatorio", 8L, ""),
  list("^Hemorragia cerebral|^Lesiones intracraneanas", 8L, "loose: cerebral haemorrhage, embolism or thrombosis, as in the province table"),
  list("^Tuberculosis del aparato respiratorio", 9L, ""),
  list("^Otras tuberculosis", 10L, ""),
  list("^Tifus exantem", 11L, ""),
  list("^Fiebres? tifoidea", 12L, ""),
  list("^Gripe", 13L, ""),
  list("^Bronquitis|^Neumon", 14L, ""),
  list("^Diarrea y enteritis", 15L, ""),
  list("^Senilidad", 17L, ""),
  list("^C[aá]ncer", 18L, "excludes tumours of unspecified malignancy (list 55), which the abridged list puts with non-malignant tumours")
))
setnames(map, c("pattern", "group", "group_note"))

ref <- fread("data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv", encoding = "UTF-8")
ref <- ref[period == "year" & !is.na(province_code), .(ref = sum(deaths)), by = .(year, sex)]

out <- list(); chk <- list()
for (y in years) {
  x <- fread(file.path(wd, sprintf("y%d/national_%d.csv", y, y)), encoding = "UTF-8", colClasses = list(character = c("cause_no", "age_group", "note")))
  x[is.na(note), note := ""]
  x[, cause_no := as.character(cause_no)]
  lab <- unique(x[, .(cause_no, cause_label)])
  lab[, group := NA_integer_][, group_note := ""]
  for (i in seq_len(nrow(map))) lab[is.na(group) & grepl(map$pattern[i], cause_label), `:=`(group = map$group[i], group_note = map$group_note[i])]
  lab[cause_no == "total", `:=`(group = 1L, group_note = "")]
  x <- merge(x, lab[, .(cause_no, group, group_note)], by = "cause_no")
  x[, list := if (y <= 1940) "abridged list of 43 causes (1933-1940)" else "abridged list of 44 causes (1941-)"]
  # checks
  sx <- x[sex %in% c("male", "female")]
  col_ok <- merge(sx[cause_no != "total", .(s = sum(deaths)), by = .(age_group, sex)], sx[cause_no == "total", .(age_group, sex, p = deaths)], by = c("age_group", "sex"))
  row_ok <- merge(sx[age_group != "total", .(s = sum(deaths)), by = .(cause_no, sex)], sx[age_group == "total", .(cause_no, sex, p = deaths)], by = c("cause_no", "sex"))
  nat <- merge(sx[cause_no == "total" & age_group == "total", .(sex, deaths)], ref[year == y], by = "sex")
  chk[[length(chk) + 1]] <- data.table(year = y, causes = nrow(lab) - 1L, age_groups = uniqueN(sx[age_group != "total", age_group]),
    cols_ok = sum(col_ok$s == col_ok$p), cols = nrow(col_ok), rows_ok = sum(row_ok$s == row_ok$p), rows = nrow(row_ok),
    national_male = nat[sex == "male", deaths], ref_male = nat[sex == "male", ref], national_female = nat[sex == "female", deaths], ref_female = nat[sex == "female", ref],
    notes = sum(x$note != ""), unmapped = paste(lab[is.na(group), cause_no], collapse = " "))
  out[[length(out) + 1]] <- x[, .(year, list, cause_no, cause_label, group, group_name = group_names[group], group_note, age_group, sex, deaths, pdf_page, note)]
}
res <- rbindlist(out)
res[, ord := suppressWarnings(as.integer(cause_no))][is.na(ord), ord := 0L]
setorder(res, year, ord); res[, ord := NULL]
chk <- rbindlist(chk); print(chk)

tag <- if (length(years) > 1) paste0(min(years), "-", max(years)) else years
f <- sprintf("data_input/reference/spain_ine_deaths_cause_sex_agegroup_national_%s.csv", tag)
fwrite(res, f)

nl <- c(sprintf("# Spain: deaths by cause, sex and age group, whole country, %s", paste(years, collapse = ", ")), "",
  sprintf("Data: `%s`, one line per year, cause, age group and sex. Built by `code/94_spain_national_cause_age.R`.", basename(f)), "",
  "Source: INE, *Movimiento natural de la población de España*, yearly volumes. 1933: table XXIV; 1934-1940: table XXI, \"Defunciones clasificadas por causas de muerte, sexo y edad\" (abridged list of 43 causes); 1941-1946: table XLII, \"Resumen de la Nación\" (abridged list of 44 causes). Deaths by year of registration. 1934 is not included. In 1933-1940 war wounds and executions (detailed list 196-198) have no row of their own: they are inside \"Muerte violenta o casual\" (list 176-198), and no table by age in the 1936-1938 volumes separates them (the detailed list, with war wounds and executions apart, is printed only by sex, nationally, and by province and sex).", "",
  "Cells were transcribed from 300-dpi page images (one transcriber per year). Every age-and-sex column was checked against the printed TOTAL row, every cause row against its printed all-ages total, and the all-ages total by sex against the sum of the provinces in `spain_ine_deaths_province_sex_1926-1946.csv`. Where a printed total disagrees with the sum of its cells the printed cells are kept and `note` says so; cells that could not be read and were derived from the totals are also noted.", "",
  "Columns: `cause_no` is the number in the abridged list (`total` for all causes); `age_group` as printed (`<1m`, `1-2m`, `3-5m`, `6-11m` are months; `1`, `2`, `3`, `4` single years in 1941-; `unknown` age not stated; `total` all ages); `sex` male, female, and `total` where the table prints both sexes. The age bands differ by year: the open top band is 60+ in 1933 and 70+ in later years.", "",
  "`group` maps the cause to the 18 groups used in `spain_ine_deaths_province_cause_groups_sex_1933-1946.csv` where the abridged rubric fits one group; empty where it does not (for example avitaminoses are inside a wider rubric of general diseases). `group_note` says where the rubric is wider or narrower than the group.", "",
  "## Checks", "", "| year | causes | age groups | columns adding up | rows adding up | national male (provinces) | national female (provinces) | cells with a note |", "|---|---|---|---|---|---|---|---|",
  chk[, sprintf("| %d | %d | %d | %d of %d | %d of %d | %d (%d) | %d (%d) | %d |", year, causes, age_groups, cols_ok, cols, rows_ok, rows, national_male, ref_male, national_female, ref_female, notes)], "",
  "## Notes in the data", "",
  "Where a column and a row disagree by the same amount through one cell, the cell was read again at 3-4x zoom: 1942 TOTAL row, age 2, men (3353, causes sum to 3553); 1943 cause 14, men 35-39 (180; totals point to 140); 1943 cause 25, women 55-59 (197; totals point to 177). In all three the print shows the figure kept, so the disagreement is in the source. 1938, women 50-54 and 55-59: the column totals differ from the sum of the causes by +1 and -1 while every row adds up; all cells were read again and kept. 1937: the fold of the page hides the last digit of the women 5-9 and 50-54 columns; those cells (noted) were completed from the row totals and the visible digits, so their sum is exact but the split between the two ages may be off by a few deaths in some rows.", "",
  res[note != "", sprintf("- %d, cause %s, %s %s: %s", year, cause_no, age_group, sex, note)], "",
  "## Groups", "", unique(res[!is.na(group), .(group, group_name, cause_label, group_note, list)])[order(group, list)][, sprintf("- %d %s: %s (%s)%s", group, group_name, cause_label, list, ifelse(group_note == "", "", paste0("; ", group_note)))])
writeLines(nl, sub("\\.csv$", "_notes.md", f), useBytes = TRUE)
cat("wrote", f, nrow(res), "lines\n")
