# Page images (250 dpi, greyscale) of the census age tables, single years of age by
# sex and province, for the transcribing agents (census_agent_brief.md):
#   Rscript census_pages.R [part parts]     (part 1..parts, to run several at once)
# Input: SPAIN_DATA/census/censo1930_single_years_<province>.pdf (Murcia has no such
# table: censo1930_age_groups_murcia.pdf) and censo1940_ages_<province>.pdf, downloaded
# from the INE archive (census/download_log.csv has the addresses).
# Output: SPAIN_DATA/work/spain_census/<year>/<province>/p<page>.png; existing ones are kept.
suppressMessages({library(pdftools); library(magick)})
dir <- Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality")
f <- list.files(file.path(dir, "census"), "^censo1930_single_years_.*pdf$|^censo1930_age_groups_murcia.pdf$|^censo1940_ages_.*pdf$", full.names = TRUE)
a <- as.integer(commandArgs(TRUE)); if (length(a) == 2) f <- f[seq_along(f) %% a[2] == a[1] %% a[2]]
for (x in f) {
  b <- sub("\\.pdf$", "", basename(x)); y <- substr(b, 6, 9); p <- sub("^censo[0-9]+_(single_years|age_groups|ages)_", "", b)
  d <- file.path(dir, "work", "spain_census", y, p); dir.create(d, FALSE, TRUE)
  for (k in seq_len(pdf_info(x)$pages)) {
    o <- file.path(d, sprintf("p%d.png", k)); if (file.exists(o)) next
    suppressWarnings(suppressMessages(pdf_convert(x, pages = k, dpi = 250, filenames = o, verbose = FALSE)))
  }
}
cat(length(f), "provinces\n")
