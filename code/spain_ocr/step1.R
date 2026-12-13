# Reads the cells of the age table of a year, half page by half page, as laid
# out in age_layout.csv: Rscript step1.R <year> [tess] [pages,comma,separated]
# Writes cells_<year>_<page>_<side>.rds. Every half page gets its expected
# number of columns from the layout (a regular grid of men/women pairs); a half
# page of the oldest ages, mostly ditto signs, borrows the column positions of
# the last full half page of the same side.
source("ocr2.R")
a <- commandArgs(TRUE); y <- as.integer(a[1]); tess <- length(a) < 2 || a[2] == "tess"
lay <- fread("age_layout.csv")[year == y & mode == "auto"]; setorder(lay, pdf_page, side)
if (length(a) >= 3) lay <- lay[pdf_page %in% as.integer(strsplit(a[3], ",")[[1]])]
tpl <- list()
for (fr in list.files(".", sprintf("^cells_%d_.*rds$", y))) { # templates from half pages already read
  r <- readRDS(fr); s <- sub(".*_(\\w+)\\.rds$", "\\1", fr)
  if (!is.null(r$cols) && min(r$cols$n) >= 8) { x <- r$cols$xr; attr(x, "wq") <- median(r$cols$wq); attr(x, "pitch") <- r$pitch; tpl[[paste(s, length(x))]] <- x }
}
for (p in unique(lay$pdf_page)) {
  ims <- table_images(y, p)
  for (s in names(ims)) {
    L <- lay[pdf_page == p & side == s]; if (!nrow(L)) next
    t0 <- Sys.time()
    r <- tryCatch(table_cells(ims[[s]], tess = tess, n_cols = L$n_cols, template = tpl[[paste(s, L$n_cols)]]), error = function(e) e)
    # a half page the reader cannot lay out is left to the agents (failed_<year>.csv)
    if (inherits(r, "error")) { cat(y, p, s, "| FAILED:", conditionMessage(r), "
"); fwrite(data.table(year = y, pdf_page = p, side = s, error = conditionMessage(r)), sprintf("failed_%d.csv", y), append = file.exists(sprintf("failed_%d.csv", y))); next }
    r$cells[, `:=`(year = y, page = p, side = s)]
    r$layout <- L
    saveRDS(r, sprintf("cells_%d_%d_%s.rds", y, p, s))
    if (min(r$cols$n) >= 8) { x <- r$cols$xr; attr(x, "wq") <- median(r$cols$wq); attr(x, "pitch") <- r$pitch; tpl[[paste(s, length(x))]] <- x }
    f <- attr(r$cols, "fit")
    cat(y, p, s, "| ages", L$ages, "| cols", nrow(r$cols), "| words per col", paste(r$cols$n, collapse = " "),
        "|", if ("template_shift" %in% names(f)) paste("template shift", f[["template_shift"]]) else paste("grid matched", f[["matched"]]),
        "| pitch", round(r$pitch, 1), "| rotation", round(r$rotation, 2), "| sec", round(as.numeric(difftime(Sys.time(), t0, units = "secs"))), "\n")
  }
}
