# The machine's columns can be shifted by one on a half page (a missed or an
# extra column), and a shifted column still adds up to its own total. For every
# mapped rubric column the machine closed, this lists the total it read, to be
# compared by eye with the TOTALES printed under that rubric's header and sex:
# Rscript verify_totals_causes.R <year> <causes2_folder>
# Writes agents/y<year>/verify_totals_<year>.csv (pdf_page, side, col, rubric,
# sex, machine_total).
suppressPackageStartupMessages(library(data.table))
a <- commandArgs(TRUE); y <- as.integer(a[1]); base <- a[2]
run <- file.path(base, "run", sprintf("y%d", y)); out <- file.path(base, "agents", sprintf("y%d", y))
it <- fread(file.path(base, sprintf("y%d", y), sprintf("items_%d.csv", y)), colClasses = list(character = "item"))
cc <- fread(file.path(run, sprintf("colcheck_%d.csv", y)), colClasses = list(character = "age"))
v <- merge(cc[col_ok == TRUE & sex %in% c("male", "female")], it[, .(age = item, pdf_page, side)], by = c("age", "pdf_page", "side"))
v <- v[, .(pdf_page, side, col, rubric = age, sex, machine_total = printed)][order(pdf_page, side, col)]
fwrite(v, file.path(out, sprintf("verify_totals_%d.csv", y)))
cat(y, "| machine-closed mapped columns to verify:", nrow(v), "\n")
