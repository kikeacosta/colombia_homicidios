# Finds cause columns whose cells sit one row off against the provinces:
# Rscript code/spain_ocr/align_causes.R <year>...   (from the project root)
# A shifted column still adds up, and there is no row check for causes (only some
# rubrics are read). Each rubric and sex is compared with the same rubric and
# sex in the other years (mean of log(1 + deaths) by province), as read and
# shifted one row up or down. Also compares the violent causes, cell by cell,
# with spain_ine_deaths_province_cause_sex_1933-1942.csv (read apart, by agents).
suppressPackageStartupMessages(library(data.table))
B <- file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "work/spain_causes2")
rd <- function(y) {
  x <- fread(sprintf("%s/run/y%d/ages_%d.csv", B, y, y), encoding = "UTF-8", colClasses = list(character = c("age", "province_code", "note")))
  it <- fread(sprintf("%s/y%d/items_%d.csv", B, y, y), encoding = "UTF-8", colClasses = list(character = "item"))
  merge(x[row <= 50 & sex %in% c("male", "female")], it[, .(age = item, pdf_page, side, group)], by = c("age", "pdf_page", "side"))[, .(year = y, pdf_page, side, col, item = age, group, sex, row, deaths, status)]
}
ys <- as.integer(commandArgs(TRUE)); ok <- c(1934, 1935, 1939, 1940, 1941:1946) # detailed list to 1940, short list from 1941
all <- rbindlist(lapply(union(ys, ok), rd))
viol <- fread("data_input/reference/spain_ine_deaths_province_cause_sex_1933-1942.csv", encoding = "UTF-8")
sc <- function(u, v) if (sd(u) == 0 || sd(v) == 0) NA_real_ else cor(u, v)
for (y in ys) {
  ref <- all[year %in% setdiff(ok, y) & (year >= 1941) == (y >= 1941), .(ref = mean(log1p(deaths)), n_ref = 0), by = .(item, sex, row)]
  ref[all[year %in% setdiff(ok, y) & (year >= 1941) == (y >= 1941), .(n = sum(deaths)), by = .(item, sex)], on = c("item", "sex"), n_ref := i.n]
  m <- merge(all[year == y], ref, by = c("item", "sex", "row"))
  r <- m[order(row), .(deaths = sum(deaths), as_read = sc(log1p(deaths), ref), up = sc(log1p(deaths)[-1], ref[-50]), down = sc(log1p(deaths)[-50], ref[-1]), status = paste(unique(status), collapse = "/")), by = .(pdf_page, side, col, item, sex)]
  r[, gain := pmax(up, down, na.rm = TRUE) - as_read]
  cat("==", y, ": mapped columns", uniqueN(all[year == y, .(pdf_page, side, col)]), "compared", nrow(r), "\n")
  print(r[gain > 0 & deaths >= 30][order(-gain)], digits = 2)
  v <- merge(all[year == y], viol[year == y & row <= 50, .(item, sex, row, province, d2 = deaths)], by = c("item", "sex", "row"))
  # columns one column off (the reader took the dotted leaders for a column): equal to another column of the half page,
  # or with a total or a pattern far from the same rubric in the other years
  dp <- all[year == y, .(key = paste(deaths[order(row)], collapse = " "), deaths = sum(deaths), status = status[1]), by = .(pdf_page, side, col, item, sex)]
  dp[, n := .N, by = .(pdf_page, side, key)]; if (nrow(dp[n > 1 & deaths >= 5])) { cat("equal columns:\n"); print(dp[n > 1 & deaths >= 5, !"key"]) }
  ny <- uniqueN(all[year %in% setdiff(ok, y) & (year >= 1941) == (y >= 1941), year]); tt <- merge(dp, unique(ref[, .(item, sex, mean_ref = n_ref / ny)]), by = c("item", "sex"))
  tt <- merge(tt, r[, .(pdf_page, side, col, as_read)], by = c("pdf_page", "side", "col"))
  tt <- tt[(pmax(deaths, mean_ref) >= 50 & abs(log((deaths + 10) / (mean_ref + 10))) > log(4)) | (deaths >= 100 & as_read < 0.4)]
  if (nrow(tt)) { cat("total or pattern far from the other years:\n"); print(tt[, .(pdf_page, side, col, item, sex, deaths, mean_ref = round(mean_ref), as_read = round(as_read, 2), status)]) }
  cat("violent causes, cells compared:", nrow(v), "differ:", v[deaths != d2, .N], "\n"); if (v[deaths != d2, .N]) print(v[deaths != d2, .(pdf_page, side, col, item, sex, province, here = deaths, published = d2, status)])
}
