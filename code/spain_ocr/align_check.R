# Finds the columns of the age table whose cells sit under the wrong province:
# Rscript align_check.R <year>   (run in run_all/y<year>, after assemble_ages.R)
# A column can add up to its printed total and still be shifted by one row
# (on pages where the reader's grid lost or gained a row, 1946 p.58 and p.76).
# For every column of single ages, the log deaths by province are correlated
# with the log deaths of the province and sex (rowcheck_<year>.csv), as read,
# and shifted one row up or down. A column that fits clearly better shifted
# (by more than 0.2) is written to misaligned_<year>.csv, for an agent to
# transcribe again.
suppressPackageStartupMessages(library(data.table))
y <- commandArgs(TRUE)[1]
a <- fread(sprintf("ages_%s.csv", y), colClasses = list(character = c("age", "province_code")))
r <- fread(sprintf("rowcheck_%s.csv", y), colClasses = list(character = "province_code"))
a <- a[row <= 50 & sex %in% c("male", "female") & grepl("^[0-9]+$", age)]
a <- merge(a, r[, .(row, sex, ref = ref_total)], by = c("row", "sex"))
sc <- function(u, v) if (sd(u) == 0 || sd(v) == 0) NA_real_ else cor(u, v)
res <- a[, { o <- order(row); v <- log1p(deaths[o]); w <- log1p(ref[o])
  .(n = .N, c_as_read = round(sc(v, w), 3), c_up = round(sc(v[-1], w[-50]), 3), c_down = round(sc(v[-50], w[-1]), 3),
    status = paste(unique(status), collapse = "/")) }, by = .(pdf_page, side, col, age, sex)]
bad <- res[n == 50 & !is.na(c_as_read) & pmax(c_up, c_down, na.rm = TRUE) > c_as_read + 0.2]
fwrite(bad, sprintf("misaligned_%s.csv", y))
cat(y, ": columns better aligned shifted by a row:", nrow(bad), "of", nrow(res), "\n")
if (nrow(bad)) print(bad)
