# Spain, deaths by province, sex and cause group (18 groups), 1933-1946,
# from the INE table "Defunciones clasificadas por provincias, sexo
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
years <- 1933:1946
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
res <- rbindlist(out)
# one spelling per province (the row labels vary between volumes)
res[, province := ref[year == 1940][match(res$province_code, province_code), province]]
stopifnot(uniqueN(res$province) == 50)
# corrections found by comparing the province totals with table XXIII (abridged list, by age), and seen on the image:
# mostly a figure read one row off; the column totals do not change (work/spain_prov_age_cause/diff42.csv, diff40.csv, diff43.csv)
xdir <- file.path(dirname(base), "spain_prov_age_cause")
cr <- rbindlist(lapply(file.path(xdir, c("diff42.csv", "diff40.csv", "diff43.csv")), fread, encoding = "UTF-8", colClasses = list(character = "item")))[verdict == "misread" & item != "" & item != "A2"]
cr[, province_code := res[match(cr$province, province), province_code]]; stopifnot(!anyNA(cr$province_code))
k <- c("year", "province_code", "sex", "item"); before <- res[, .(s = sum(deaths)), by = .(year, sex, item)]
stopifnot(nrow(merge(cr, res, by = k)) == nrow(cr), merge(cr, res, by = k)[, all(transcribed == deaths)])
res[cr, on = k, `:=`(deaths = i.read_on_image, how_verified = "agent", note = trimws(paste(note, sprintf("corrected on the image from %d (read one row off or misread)", i.transcribed))))]
stopifnot(merge(before, res[, .(s2 = sum(deaths)), by = .(year, sex, item)], by = c("year", "sex", "item"))[, all(s == s2)])
# 1934, suicide by cutting: the 50 provinces are one below the printed total and Zaragoza is one below cause 40 of table XXIII
res[year == 1934 & item == "168" & sex == "male", note := ""]; stopifnot(res[year == 1934 & item == "168" & sex == "male", sum(deaths)] == 20)
res[year == 1934 & item == "168" & sex == "male" & province_code == "50", `:=`(deaths = 1L, note = "set from the column total and from cause 40 of table XXIII; printed 0")]
# cells whose column falls short of its printed total by the same amount as the province falls short of table XXIII
pe <- data.table(year = c(1934L, 1934L, 1936L, 1940L), province = c("Huesca", "Ávila", "Navarra", "Santander"), item = c("2", "11b", "82c", "82c"), sex = "female", printed = c(3L, 3L, 7L, 13L), new = c(8L, 8L, 17L, 15L), cause = c(1L, 8L, 22L, 22L), total = c(217L, 826L, 1317L, 1335L))
pe[, province_code := res[match(pe$province, province), province_code]]; stopifnot(merge(pe, res, by = k)[, .N == 4 && all(printed == deaths)])
res[pe, on = k, `:=`(deaths = i.new, note = trimws(paste(note, sprintf("set from the column total and from cause %d of table XXIII; printed %d", i.cause, i.printed))))]
stopifnot(merge(pe, res[, .(s = sum(deaths)), by = .(year, sex, item)], by = c("year", "sex", "item"))[, all(s == total)])
# 1941-1946: the 44 causes add up to the all-causes column by province and sex (code/107_spain_province_cause44_1941_1946.R,
# 2026-12-23). That row check found two pairs of misread cells that cancelled within their column (seen on the image), and a
# misprint where the row and the column both imply the same other value
r4 <- data.table(year = c(1942L, 1942L, 1946L, 1946L, 1945L), province = c("Cáceres", "Palencia", "Álava", "Valladolid", "Barcelona"), item = c("6", "6", "40", "40", "44"),
                 sex = c("male", "male", "female", "female", "male"), old = c(202L, 190L, 2L, 3L, 334L), new = c(292L, 100L, 0L, 5L, 339L),
                 why = c(rep("corrected on the image from %d (row check over the 44 causes)", 4), "set from the column total and from the 44 causes of the province; printed %d"))
r4[, province_code := res[match(r4$province, province), province_code]]; stopifnot(merge(r4, res, by = k)[, .N == 5 && all(old == deaths)])
res[r4, on = k, `:=`(deaths = i.new, how_verified = "agent", note = trimws(paste(note, sprintf(i.why, i.old))))]
# 1934: rubric 120b, left out of the first reading
b <- fread(file.path(xdir, "item120b_1934.csv"), encoding = "UTF-8")[row <= 50]; b[, province_code := res[match(b$province, province), province_code]]; stopifnot(!anyNA(b$province_code), nrow(b) == 100)
b[, note := ""]; b[province_code == "38" & sex == "male", `:=`(deaths = 8L, note = "set from the column total and from cause 29 of table XXIII; printed 3")]
stopifnot(b[sex == "male", sum(deaths)] == 188, b[sex == "female", sum(deaths)] == 119)
g120 <- res[year == 1933 & item == "120b"][1]
res <- rbind(res, b[, .(year, province = res[match(b$province_code, province_code), province], province_code, sex, group = g120$group, item = "120b", item_label = g120$item_label, deaths, pdf_page, how_verified = "agent", note)])
res[year == 1934 & item == "120a", note := trimws(sub("120b intestinal ulceration not mapped", "", note))]
res[year == 1934 & sex == "female" & item %in% c("119", "120a") & province_code %in% c("02", "23"), note := trimws(paste(note, "119+120a+120b is 50 below cause 29 of table XXIII; as printed"))]
setorder(res, year, group, item, province_code, sex)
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
  if (y == 1934) nl <- c(nl, "", "Rubric 120b (intestinal ulceration) was read later (2026-12-23) and is in group 15. Women, Albacete and Jaén: 119 + 120a + 120b is 50 below table XXIII in each, and the columns 119 and 120a are each 50 below their printed total; which cell of each province is misprinted cannot be told, so they stay as printed.")
  if (y %in% cr$year) nl <- c(nl, "", sprintf("Corrected on the image after comparing with table XXIII (2026-12-23): %d cells of rubrics %s, mostly read one row off.", cr[year == y, .N], paste(unique(cr[year == y, item]), collapse = ", ")))
  if (y %in% pe$year) nl <- c(nl, "", paste0("Set from the column total and from table XXIII, which both imply the value: ", pe[year == y, paste(sprintf("rubric %s, %s women, printed %d, used %d", item, province, printed, new), collapse = "; ")], "."))
  if (y %in% r4$year) nl <- c(nl, "", paste0("Corrected after adding up the 44 causes by province (2026-12-23): ", r4[year == y, paste(sprintf("cause %s, %s, %s, from %d to %d", item, province, fifelse(sex == "male", "men", "women"), old, new), collapse = "; ")], "."))
  nl <- c(nl, "", sprintf("Columns adding up to the printed total for Spain: %d of %d.", chk[year == y, sum(adds_up)], chk[year == y, .N]), "")
}
writeLines(nl, sub("\\.csv$", "_notes.md", f), useBytes = TRUE)
cat("written", f, "\n")
