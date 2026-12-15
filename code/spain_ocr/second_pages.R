# Prepares the blind second reading of the ages 15-44 of the age table
# ("Defunciones clasificadas por edades y provincias"), one folder per year:
#   Rscript second_pages.R <out_folder> [years...]
# Writes <out>/y<year>/ with the 300-dpi page images (p<page>.png), the layout
# of the half pages that hold ages 15-44 (layout_<year>.csv, from
# age_layout.csv) and BRIEF.md (second_reading_brief.md). Nothing of the first
# reading is copied: the second reader must not see its values.
suppressPackageStartupMessages({ library(pdftools); library(data.table) })
dir <- Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality")
a <- commandArgs(TRUE); out <- a[1]
years <- if (length(a) > 1) as.integer(a[-1]) else 1933:1946
src <- dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)))
lay <- unique(fread(file.path(src, "age_layout.csv")))
ages_of <- function(s) unlist(lapply(strsplit(s, ";")[[1]], function(p) if (grepl("^[0-9]+:[0-9]+$", p)) { r <- as.integer(strsplit(p, ":")[[1]]); r[1]:r[2] } else suppressWarnings(as.integer(p))))
lay[, has := vapply(ages, function(s) any(ages_of(s) %in% 15:44, na.rm = TRUE), logical(1))]
for (y in years) {
  d <- file.path(out, sprintf("y%d", y)); dir.create(d, showWarnings = FALSE, recursive = TRUE)
  l <- lay[year == y & has == TRUE, .(year, pdf_page, side, ages, n_cols)]
  fwrite(l, file.path(d, sprintf("layout_%d.csv", y)))
  for (p in unique(l$pdf_page)) {
    f <- file.path(d, sprintf("p%d.png", p))
    if (!file.exists(f)) pdf_convert(file.path(dir, sprintf("ine_historia_%d.pdf", y)), pages = p, dpi = 300, filenames = f, verbose = FALSE)
  }
  invisible(file.copy(file.path(src, "second_reading_brief.md"), file.path(d, "BRIEF.md"), overwrite = TRUE))
  cat(y, "pages", paste(unique(l$pdf_page), collapse = " "), "\n")
}
