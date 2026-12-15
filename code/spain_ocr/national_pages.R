# Renders the pages of the national table of deaths by cause, sex and age group
# (table XXI, XXIV in 1933, for 1933-1940; table XLII for 1941-1946) at 300 dpi
# for the transcribing agents, with the brief:
# Rscript national_pages.R <out_folder>
# Writes <out>/y<year>/p<page>.png and BRIEF.md.
library(pdftools)
dir <- Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality")
out <- commandArgs(TRUE)[1]
# pages located from the PDF text layer (titles); the table may continue on the next page
pages <- list(`1933` = 60:61, `1934` = 49:50, `1935` = 46:47, `1936` = 47:48, `1937` = 49:50,
              `1938` = 48:49, `1939` = 50:51, `1940` = 48:49,
              `1941` = 103:108, `1942` = 103:108, `1943` = 103:108,
              `1944` = 103:108, `1945` = 103:108, `1946` = 103:108)
src <- dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)))
for (y in names(pages)) {
  d <- file.path(out, paste0("y", y)); dir.create(d, showWarnings = FALSE, recursive = TRUE)
  for (p in pages[[y]]) {
    f <- file.path(d, sprintf("p%d.png", p))
    if (!file.exists(f)) pdf_convert(file.path(dir, sprintf("ine_historia_%s.pdf", y)), pages = p, dpi = 300, filenames = f, verbose = FALSE)
  }
  invisible(file.copy(file.path(src, "national_agent_brief.md"), file.path(d, "BRIEF.md"), overwrite = TRUE))
  cat(y, "pages", paste(pages[[y]], collapse = " "), "\n")
}
