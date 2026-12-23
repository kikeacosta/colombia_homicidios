# Checks of the transcribed table XXIII (deaths by province, sex, age group and cause):
#   Rscript prov_age_cause_check.R       (from the project root)
# columns, rows, and the province totals against the detailed-list rubrics read apart
# (spain_ine_deaths_province_cause_groups_sex_1933-1946.csv) for causes with the same content.
suppressMessages(library(data.table))
dir <- file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "work/spain_prov_age_cause")
g <- fread("data_input/reference/spain_ine_deaths_province_cause_groups_sex_1933-1946.csv", encoding = "UTF-8", colClasses = list(character = c("province_code", "item")))
r <- unique(g[year == 1935, .(province, province_code)]); r[, key := gsub("[^a-z]", "", tolower(iconv(sub(" ?\\(.*", "", province), "UTF-8", "ASCII//TRANSLIT")))]
setorder(r, key); r[, row := .I]
# abridged cause -> items of the detailed list, where they match
items <- list(`1` = c("1", "2"), `2` = "3", `10` = "23", `8` = c("11a", "11b"), `11` = c(as.character(24:31), "32a", "32b", "32c"), `22` = c("82a", "82b", "82c"), `24` = c("90", "91", "92", "93a", "93b", "93c", "94", "95a", "95b"), `26` = c("106a", "106b", "106c"), `27` = c("107", "108", "109"), `39` = c("162a", "162b"), `40` = as.character(163:171), `41` = c("172a", "172b", "173", "174", "175"), `42` = c(as.character(176:193), "194a", "194b", as.character(195:198)), `29` = c("119", "120a", "120b"), `43` = c("199", "200"))
for (f in list.files(dir, "^c[0-9]+_[0-9]{4}\\.csv$", recursive = TRUE, full.names = TRUE)) {
  x <- fread(f, encoding = "UTF-8", colClasses = list(character = c("age_group", "note"))); y <- x$year[1]; k <- as.character(x$cause[1])
  stopifnot(!anyDuplicated(x[, .(row, age_group, sex)]), uniqueN(x$row) == 51)
  cl <- x[, .(gap = deaths[row == 51] - sum(deaths[row <= 50])), by = .(age_group, sex)][gap != 0]
  rw <- x[sex != "both", .(gap = deaths[age_group == "total"] - sum(deaths[age_group != "total"])), by = .(row, sex)][gap != 0]
  bt <- x[age_group == "total", .(gap = deaths[sex == "both"] - sum(deaths[sex != "both"])), by = row][gap != 0]
  ext <- "no reference"
  if (k %in% names(items)) {
    e <- merge(x[age_group == "total" & sex != "both" & row <= 50, .(row, sex, d = deaths)], r, by = "row")
    e <- merge(e, g[year == y & item %in% items[[k]], .(ref = sum(deaths)), by = .(province_code, sex)], by = c("province_code", "sex"))
    ext <- sprintf("%d of %d province totals equal", sum(e$d == e$ref), nrow(e)); if (any(e$d != e$ref)) ext <- paste0(ext, " (", paste(head(e[d != ref, sprintf("%s %s %d/%d", province, sex, d, ref)], 40), collapse = "; "), ")")
  }
  cat(y, "cause", k, "| cells", nrow(x), "| deaths", x[row == 51 & sex == "both", deaths], "| columns off", nrow(cl), cl[, paste(age_group, sex, gap)], "| rows off", nrow(rw), rw[, paste(row, sex, gap)], "| both off", nrow(bt), "|", ext, "\n")
}
