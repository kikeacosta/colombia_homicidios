# Assembles the read age table of a year into long form and checks it both ways:
#   columns: the 50 provinces add up to the printed total (from step4.R)
#   rows:    each province x sex, summed over all ages (and age not stated),
#            equals the deaths already transcribed in
#            data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv
# Cells transcribed by hand (manual_<year>.csv: year, pdf_page, side, col, row,
# deaths, note) replace the machine reading of the same cell.
# Usage, from the working folder: Rscript assemble_ages.R <year>
# Writes ages_<year>.csv (one row per cell) and rowcheck_<year>.csv, and
# suspects_<year>.csv: cells in a column that does not add up AND in a row
# that does not add up, which locate the errors.
suppressPackageStartupMessages(library(data.table))
y <- as.integer(commandArgs(TRUE)[1])
proj <- Sys.getenv("PROJ", "C:/Users/kikep/gits/colombia_homicidios")
ref <- fread(file.path(proj, "data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv"), encoding = "UTF-8", colClasses = list(character = "province_code"))
# printed order of the provinces: alphabetical, as in the summary table
ord <- ref[year == y & sex == "total" & !is.na(province_code) & province_code != "", .(province, province_code)][, row := .I]
stopifnot(nrow(ord) == 50)
lay <- fread("age_layout.csv")[year == y]
ages_of <- function(s) { if (grepl(":", s)) { r <- as.integer(strsplit(s, ":")[[1]]); as.character(r[1]:r[2]) } else strsplit(s, ";")[[1]] }

fs <- list.files(".", sprintf("^cells_%d_.*rds$", y))
info <- rbindlist(lapply(seq_along(fs), function(k) { p <- strsplit(sub(".rds", "", fs[k], fixed = TRUE), "_")[[1]]; data.table(f = k, pdf_page = as.integer(p[3]), side = p[4]) }))
cl <- if (file.exists(sprintf("read_%d.rds", y))) readRDS(sprintf("read_%d.rds", y))$cl else data.table()
x <- merge(cl[, .(f, col, row, deaths = v, status)], info, by = "f")[, f := NULL]
man <- if (file.exists(sprintf("manual_%d.csv", y))) fread(sprintf("manual_%d.csv", y)) else NULL
if (!is.null(man)) {
  man <- man[, .(pdf_page, side, col, row, deaths_m = deaths, note_m = note)]
  x <- merge(x, man, by = c("pdf_page", "side", "col", "row"), all = TRUE)
  x[!is.na(deaths_m), `:=`(deaths = deaths_m, status = "manual")]
  x[, c("deaths_m") := NULL]
} else x[, note_m := NA_character_]
# age and sex of each column, from the layout
# every age has a men and a women column; the row totals of 1938-1940 add a
# third, both sexes, column
col_map <- function(ages, n) {
  a <- ages_of(ages); k <- rep(2L, length(a)); if (2L * length(a) + 1L == n && a[length(a)] == "total") k[length(a)] <- 3L
  stopifnot(sum(k) == n)
  data.table(col = seq_len(n), age = rep(a, k), sex = unlist(lapply(k, function(z) c("male", "female", "both")[seq_len(z)])))
}
cm <- lay[, col_map(ages, n_cols), by = .(pdf_page, side)]
x <- merge(x, cm, by = c("pdf_page", "side", "col"), all.x = TRUE)
if (anyNA(x$age)) { cat("cells outside the layout:\n"); print(x[is.na(age), .N, by = .(pdf_page, side)]) }
x <- merge(x, ord, by = "row", all.x = TRUE)
x[row == 51, province := "TOTALES"]
x[, year := y]

# columns: provinces against the printed total, after manual corrections
colchk <- merge(x[row <= 50, .(sum_prov = sum(deaths)), by = .(pdf_page, side, col, age, sex)],
                x[row == 51, .(printed = deaths), by = .(pdf_page, side, col)], by = c("pdf_page", "side", "col"))
colchk[, col_ok := sum_prov == printed]
# a half page where the machine read an empty column (all cells and the total
# 0) at an age where deaths are expected took a blank strip or the dot leaders
# for a column: its other machine columns are shifted by one age and add up
# under the wrong age, so none of them counts as checked
ph <- if (Sys.getenv("CAUSES") == "1") character(0) else colchk[suppressWarnings(as.integer(age)) < 95 & sum_prov == 0 & printed == 0, unique(paste(pdf_page, side))] # a cause can be 0 everywhere
if (length(ph)) {
  cat("half pages with a phantom column (their machine columns reopened):", paste(ph, collapse = ", "), "\n")
  x[paste(pdf_page, side) %in% ph & status != "manual", status := "open"]
  colchk[paste(pdf_page, side) %in% ph & !paste(pdf_page, side, col) %in% x[status == "manual", unique(paste(pdf_page, side, col))], col_ok := FALSE]
}
# rows: all ages of a province and sex against the transcribed total
rows_check <- function(x) {
  body <- x[row <= 50 & age != "total"]
  r <- merge(body[, .(sum_ages = sum(deaths)), by = .(row, sex)],
             ref[year == y, .(province_code, sex, ref_total = deaths)][ord, on = "province_code"][, .(row, sex, ref_total)], by = c("row", "sex"))
  r[, gap := ref_total - sum_ages][]
}
# cross repair: a cell that is the only one of its row lying in a column that
# does not add up, where the column and the row miss by the same amount, takes
# the value that closes both (only once every age of the layout is present)
all_ages <- Sys.getenv("CAUSES") != "1" && all(unique(cm$age) %in% unique(x$age[!is.na(x$deaths)])) # rows add up over all ages, not over a few causes
if (all_ages) {
  rc <- rows_check(x)
  oc <- colchk[col_ok == FALSE, .(pdf_page, side, col, col_gap = printed - sum_prov)]
  cand <- merge(x[row <= 50], oc, by = c("pdf_page", "side", "col"))
  cand <- merge(cand, rc[gap != 0, .(row, sex, gap)], by = c("row", "sex"))[col_gap == gap & deaths + gap >= 0]
  cand[, n_match := .N, by = .(row, sex)] # one open column only may explain the gap of the row
  cand <- cand[n_match == 1]
  cand <- cand[, if (.N == 1) .SD, by = .(pdf_page, side, col)]
  if (nrow(cand)) {
    cat("cross repairs (column and row miss by the same amount):", nrow(cand), "\n")
    x[cand, on = c("pdf_page", "side", "col", "row"), `:=`(deaths = deaths + i.gap, status = "cross_repaired", note_m = sprintf("read %d; set by the column and row totals", deaths))]
    colchk <- merge(x[row <= 50, .(sum_prov = sum(deaths)), by = .(pdf_page, side, col, age, sex)],
                    x[row == 51, .(printed = deaths), by = .(pdf_page, side, col)], by = c("pdf_page", "side", "col"))
    colchk[, col_ok := sum_prov == printed]
  }
}
body <- x[row <= 50 & age != "total"]
rowchk <- merge(body[, .(sum_ages = sum(deaths), n_ages = uniqueN(age)), by = .(row, province, province_code, sex)],
                ref[year == y, .(province_code, sex, ref_total = deaths)], by = c("province_code", "sex"))
rowchk[, `:=`(gap = ref_total - sum_ages, row_ok = ref_total == sum_ages)]
n_ages_exp <- length(unique(cm$age[cm$age != "total"]))
cat(y, "| cells", nrow(x), "| ages in layout", n_ages_exp, "| ages read", uniqueN(body$age), "\n")
cat("columns adding up:", sum(colchk$col_ok), "of", nrow(colchk), sprintf("(%.0f %%)", 100 * mean(colchk$col_ok)), "\n")
cat("province x sex rows adding up:", sum(rowchk$row_ok), "of", nrow(rowchk), "\n")
# the printed row totals of the age table against the summary table
tt <- merge(x[age == "total" & sex %in% c("male", "female") & row <= 50, .(row, sex, printed_total = deaths)], rowchk[, .(row, sex, ref_total)], by = c("row", "sex"))
if (nrow(tt)) cat("printed row totals equal to the summary table:", sum(tt$printed_total == tt$ref_total), "of", nrow(tt), "\n")
cat("cell status:\n"); print(table(x$status, useNA = "ifany"))
# suspects: open column x open row
sus <- merge(x[row <= 50], colchk[col_ok == FALSE, .(pdf_page, side, col, col_gap = printed - sum_prov)], by = c("pdf_page", "side", "col"))
sus <- merge(sus, rowchk[row_ok == FALSE, .(row, sex, row_gap = gap)], by = c("row", "sex"))
cat("suspect cells (open column and open row):", nrow(sus), "\n")
setorder(x, pdf_page, side, col, row)
fwrite(x[, .(year, pdf_page, side, col, row, province, province_code, sex, age, deaths, status, note = note_m)], sprintf("ages_%d.csv", y))
fwrite(rowchk[order(row, sex)], sprintf("rowcheck_%d.csv", y))
fwrite(colchk, sprintf("colcheck_%d.csv", y))
fwrite(sus[order(pdf_page, side, col, row), .(year = y, pdf_page, side, col, row, province, sex, age, read = deaths, col_gap, row_gap)], sprintf("suspects_%d.csv", y))
