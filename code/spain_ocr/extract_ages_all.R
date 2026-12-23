# Extract of the age table with every age: deaths by year, province, sex and
# age (single years, the open ages the volume prints, and "no consta"), from
# the assembled years (ages_<year>.csv in the run folder, after the row check).
# Usage, from the project root:
#   Rscript code/spain_ocr/extract_ages_all.R <run_folder> <years, comma separated> <out.csv>
# Checks, per year: every column (age x sex) adds up to its printed total for
# Spain, and every province x sex, summed over all ages and "no consta", equals
# the deaths in data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv.
# how_verified:
#   column_total           machine reading, the column adds up to its printed total
#   column_total_repaired  machine reading after a one-digit repair
#   agent                  transcribed from the page image by an agent
#   row_check              misread cell found by the row check and read again on the image
#   column_and_row_total   the printed cell disagrees with both its column and its row
#                          total, which imply the same other value; the note gives the printed value
# Every cell is also covered by the row check (rows add up in every year but
# 1939 Madrid men, a printed inconsistency of 6, and 1946, whose printed column
# of women aged 22 is inconsistent from Álava to Jaén).
suppressPackageStartupMessages(library(data.table))
a <- commandArgs(TRUE); run <- a[1]; years <- as.integer(strsplit(a[2], ",")[[1]]); out <- a[3]
ref <- fread("data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv", encoding = "UTF-8", colClasses = list(character = "province_code"))
res <- list(); summ <- list()
for (y in years) {
  x <- fread(file.path(run, sprintf("y%d", y), sprintf("ages_%d.csv", y)), encoding = "UTF-8", colClasses = list(character = c("age", "province_code", "note")))
  x <- unique(x[sex %in% c("male", "female")], by = c("pdf_page", "side", "col", "row")) # a corrected total may be listed twice
  col <- merge(x[row <= 50, .(s = sum(deaths)), by = .(pdf_page, side, col)], x[row == 51, .(p = deaths), by = .(pdf_page, side, col)], by = c("pdf_page", "side", "col"))
  d <- x[row <= 50 & age != "total"]
  rw <- merge(d[, .(s = sum(deaths)), by = .(province_code, sex)], ref[year == y, .(province_code, sex, r = deaths)], by = c("province_code", "sex"))
  d[, how_verified := fcase(status == "adds_up", "column_total", status == "repaired", "column_total_repaired",
                            status == "manual" & grepl("^row check", note), "row_check", status == "manual", "agent",
                            status == "cross_repaired", "column_and_row_total", default = "not_verified")]
  d[, year := y]
  res[[length(res) + 1]] <- d[, .(year, province, province_code, sex, age, deaths, pdf_page, how_verified, note)]
  summ[[length(summ) + 1]] <- data.table(year = y, cells = nrow(d), columns = nrow(col), columns_adding_up = sum(col$s == col$p),
                                         rows = nrow(rw), rows_adding_up = sum(rw$s == rw$r))
}
res <- rbindlist(res)
# one spelling per province (the row labels vary between volumes)
res[, province := ref[year == 1940][match(res$province_code, province_code), province]]
res[, age_num := suppressWarnings(as.integer(age))]
# ages 15-44 were also read a second time, blind (data_input/reference/spain_ine_deaths_province_sex_age15-44_1933-1946.csv)
a1544 <- fread("data_input/reference/spain_ine_deaths_province_sex_age15-44_1933-1946.csv", colClasses = list(character = "province_code"))
res <- merge(res, a1544[, .(year, province_code, sex, age_num = age, deaths_1544 = deaths)], by = c("year", "province_code", "sex", "age_num"), all.x = TRUE)
res[!is.na(deaths_1544) & deaths_1544 == deaths & how_verified != "column_and_row_total", how_verified := paste0(how_verified, "+second_reading")]
cat("cells of ages 15-44 differing from the double-read file:\n"); print(res[!is.na(deaths_1544) & deaths_1544 != deaths, .(year, province, sex, age, deaths, deaths_1544, how_verified, note)])
res[, deaths_1544 := NULL]
setorder(res, year, province_code, sex, age_num, age, na.last = TRUE); res[, age_num := NULL]; setcolorder(res, c("year", "province", "province_code", "sex", "age", "deaths"))
res[, note := gsub('"+', "'", note)] # quotes double at each pass through fread and fwrite
fwrite(res, out)
print(rbindlist(summ))
cat("ages that are not single years:", paste(unique(res$age[is.na(suppressWarnings(as.integer(res$age)))]), collapse = ", "), "\n")
print(res[, .N, by = how_verified][order(-N)])
