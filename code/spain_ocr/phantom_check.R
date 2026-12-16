# Columns that add up only because they are empty: a column whose 50 cells and
# printed total all read 0, at ages where deaths are expected, means the grid
# took a blank strip for a column and the real columns of that half page are
# shifted by one age. Usage: Rscript phantom_check.R <run_folder>
suppressPackageStartupMessages(library(data.table))
run <- commandArgs(TRUE)[1]
for (d in sort(list.dirs(run, recursive = FALSE))) {
  y <- sub("^y", "", basename(d)); f <- file.path(d, sprintf("ages_%s.csv", y)); if (!file.exists(f)) next
  x <- fread(f, colClasses = list(character = "age"))
  z <- x[, .(sum_all = sum(deaths), total = deaths[row == 51][1], status = status[1]), by = .(pdf_page, side, col, age, sex)]
  z <- z[suppressWarnings(as.integer(age)) < 95 & sum_all == 0]
  if (nrow(z)) { cat(y, ": empty columns at ages under 95\n"); print(z) } else cat(y, ": none\n")
}
