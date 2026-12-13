# Spain, deaths by province, sex and cause group (18 groups), 1933-1935 and
# 1939-1946, from the INE table "Defunciones clasificadas por provincias, sexo
# y causas de muerte".
#
# Sources, all under $SPAIN_DATA/work/spain_causes2 (default
# C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality):
#   y<year>/items_<year>.csv    rubrics mapped to groups by agents from the
#                               page headers (item, label, group, page, columns)
#   run/y<year>/ages_<year>.csv the cells read by the digit reader
#                               (code/spain_ocr/run_causes.sh), with the cells
#                               transcribed by agents (manual_<year>.csv)
#                               in place of the columns the reader did not close
# Every column is checked against its printed total for Spain. The TOTAL
# GENERAL column (group 1) is also checked against the deaths by province and
# sex in data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv;
# 1934 prints no TOTAL GENERAL, so its group 1 is taken from that file.
#
# Output (one line per province, sex and rubric; groups are sums of rubrics):
#   data_input/reference/spain_ine_deaths_province_cause_groups_sex_<years>.csv
#   data_input/reference/spain_ine_deaths_province_cause_groups_sex_<years>_notes.md
suppressPackageStartupMessages(library(data.table))
years <- c(1933, 1934, 1935, 1939:1946)
base <- file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "work/spain_causes2")
ref <- fread("data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv", encoding = "UTF-8", colClasses = list(character = "province_code"))
group_names <- c("total of all causes", "violent deaths (homicide, war, executions)", "suicide", "accidents and other violent or accidental deaths",
                 "sudden death", "ill-defined or unspecified causes", "diseases of the heart", "other diseases of the circulatory system",
                 "tuberculosis of the respiratory system", "other tuberculosis", "typhus (exanthematic)", "typhoid and paratyphoid fever",
                 "influenza", "pneumonia, bronchopneumonia and bronchitis", "diarrhoea and enteritis",
                 "nutritional deficiencies and avitaminoses", "senility", "cancer and other malignant tumours")

out <- list(); chk <- list(); totchk <- list()
for (y in years) {
  it <- fread(file.path(base, sprintf("y%d", y), sprintf("items_%d.csv", y)), encoding = "UTF-8", colClasses = list(character = c("item", "note")))
  x <- fread(file.path(base, "run", sprintf("y%d", y), sprintf("ages_%d.csv", y)), encoding = "UTF-8", colClasses = list(character = c("age", "province_code", "note")))
  setnames(x, "age", "item")
  x <- x[sex %in% c("male", "female")]
  # columns: every mapped rubric against its printed total for Spain
  cc <- merge(x[row <= 50, .(sum_prov = sum(deaths)), by = .(pdf_page, side, item, sex)], x[row == 51, .(printed = deaths), by = .(pdf_page, side, item, sex)], by = c("pdf_page", "side", "item", "sex"))
  cc <- merge(cc, it[, .(item, pdf_page, side, group)], by = c("item", "pdf_page", "side"))
  chk[[length(chk) + 1]] <- cc[, .(year = y, item, group, sex, sum_prov, printed, adds_up = sum_prov == printed)]
  d <- merge(x[row <= 50], it[, .(item, pdf_page, side, group, item_label, item_note = note)], by = c("item", "pdf_page", "side"))
  d[, how_verified := fcase(status == "adds_up", "column_total", status == "repaired", "column_total_repaired", status == "manual", "agent", default = "not_verified")]
  d[, note := trimws(paste(fifelse(is.na(note), "", note), fifelse(is.na(item_note), "", item_note)))]
  d[, year := y]
  # TOTAL GENERAL against the summary table
  tg <- merge(d[group == 1, .(province_code, sex, tg = deaths)], ref[year == y, .(province_code, sex, ref = deaths)], by = c("province_code", "sex"))
  if (nrow(tg)) totchk[[length(totchk) + 1]] <- tg[, .(year = y, equal = sum(tg == ref), provinces_sexes = .N)]
  if (!nrow(d[group == 1])) { # 1934: no TOTAL GENERAL column
    r <- ref[year == y & sex %in% c("male", "female") & !is.na(province_code) & province_code != "", .(province, province_code, sex, deaths, pdf_page = source_page)]
    d <- rbind(d, r[, .(item = "total", pdf_page, side = NA_character_, province, province_code, sex, deaths, group = 1L, item_label = "Total (from the summary table by province and sex)", how_verified = "summary_table", note = "no TOTAL GENERAL column in the cause table of this year", year = y)], fill = TRUE)
  }
  out[[length(out) + 1]] <- d[, .(year, province, province_code, sex, group, item, item_label, deaths, pdf_page, how_verified, note)]
}
res <- rbindlist(out); setorder(res, year, group, item, province_code, sex)
chk <- rbindlist(chk); totchk <- rbindlist(totchk)
cat("rubric columns adding up to the printed total:\n"); print(chk[, .(columns = .N, adding_up = sum(adds_up)), by = year])
cat("TOTAL GENERAL equal to the summary table (province x sex):\n"); print(totchk)
cat("cells by how_verified:\n"); print(res[, .N, by = .(year, how_verified)][order(year)])
tag <- sprintf("%d-%d", min(years), max(years))
f <- sprintf("data_input/reference/spain_ine_deaths_province_cause_groups_sex_%s.csv", tag)
fwrite(res, f)
# notes: rubrics summed in each group, by year
nl <- c(sprintf("# Spain: deaths by province, sex and cause group, %s", paste(years, collapse = ", ")), "",
        sprintf("Data: `%s`, one line per province, sex and rubric (sum the rubrics of a group to get the group). Built by `code/92_spain_cause_groups.R`.", basename(f)), "",
        "Source: INE, *Movimiento natural de la población de España*, yearly volumes, table \"Defunciones clasificadas por provincias, sexo y causas de muerte\" (detailed international list in 1933-1940, abridged list in 1941-1946; the 1944-1946 rubric map is the one of 1941, the same list and page layout). Deaths by year of registration. Rubrics were mapped to groups by reading the page headers; cells were read by a digit reader and, where a column did not add up to its printed total for Spain, transcribed from the page image.", "",
        "`how_verified`: `column_total` the column adds up to its printed total as read; `column_total_repaired` after a one-digit repair; `agent` transcribed from the image and checked against the printed total (a note says when the printed total itself disagrees); `summary_table` taken from the province x sex summary table; `not_verified` the column does not add up and was not transcribed.", "",
        "## Groups", "", paste0(seq_along(group_names), ". ", group_names), "")
for (y in years) {
  it <- fread(file.path(base, sprintf("y%d", y), sprintf("items_%d.csv", y)), encoding = "UTF-8", colClasses = list(character = c("item", "note")))
  nl <- c(nl, sprintf("## %d", y), "", "| group | rubrics (as printed) | notes |", "|---|---|---|")
  for (g in seq_along(group_names)) {
    z <- it[group == g]
    nl <- c(nl, sprintf("| %d %s | %s | %s |", g, group_names[g], if (nrow(z)) paste(sprintf("%s %s", z$item, z$item_label), collapse = "; ") else "none in this list",
                        paste(unique(z$note[nzchar(z$note) & !is.na(z$note)]), collapse = "; ")))
  }
  nl <- c(nl, "", sprintf("Columns adding up to the printed total for Spain: %d of %d.", chk[year == y, sum(adds_up)], chk[year == y, .N]), "")
}
writeLines(nl, sub("\\.csv$", "_notes.md", f), useBytes = TRUE)
cat("written", f, "\n")
