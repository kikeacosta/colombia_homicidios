# Extract of the age table: deaths by year, province, sex and single age, from
# the assembled years (ages_<year>.csv in the run folders).
# Usage: Rscript extract_ages.R <run_folder> <years a:b> <ages a:b> <out.csv>
# how_verified: column_total = the column adds up to its printed total as read
# by the machine; column_total_repaired = after a one-digit repair; agent = the
# column was transcribed from the page image by an agent and adds up to its
# printed total (or the note says it does not).
suppressPackageStartupMessages(library(data.table))
a <- commandArgs(TRUE); run <- a[1]
yr <- as.integer(strsplit(a[2], ":")[[1]]); ag <- as.integer(strsplit(a[3], ":")[[1]]); out <- a[4]
x <- rbindlist(lapply(yr[1]:yr[length(yr)], function(y) fread(file.path(run, sprintf("y%d", y), sprintf("ages_%d.csv", y)), encoding = "UTF-8", colClasses = list(character = c("province_code", "age", "note")))))
x <- x[row <= 50 & age %in% as.character(ag[1]:ag[length(ag)])]
x[, how_verified := fcase(status == "adds_up", "column_total", status == "repaired", "column_total_repaired",
                          status == "manual", "agent", status == "cross_repaired", "column_and_row_total", default = "not_verified")]
x[, age := as.integer(age)]
setorder(x, year, province_code, sex, age)
fwrite(x[, .(year, province, province_code, sex, age, deaths, pdf_page, how_verified, note)], out)
cat("rows", nrow(x), "| years", paste(range(x$year), collapse = "-"), "| ages", paste(range(x$age), collapse = "-"), "\n")
print(x[, .N, by = .(year, how_verified)][order(year, how_verified)])
