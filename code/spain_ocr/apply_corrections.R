# Rscript apply_corrections.R <year> <corrections.csv> [more.csv ...], run inside run_all/y<year>
library(data.table)
a <- commandArgs(TRUE); y <- a[1]; m <- fread(sprintf("manual_%s.csv", y)); k <- c("pdf_page", "side", "col", "row")
add <- rbindlist(lapply(a[-1], function(f) if (file.exists(f)) fread(f) else NULL), fill = TRUE)
add <- add[, .(year = as.integer(y), pdf_page, side, col, age = as.character(age), sex, row, province = NA_character_, deaths = new, note = paste("row check:", note))]
cat("corrections", nrow(add), "\n"); m[, age := as.character(age)]
fwrite(rbind(m[!add, on = k], add, fill = TRUE), sprintf("manual_%s.csv", y))
