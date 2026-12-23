# Page images of table XXIII, deaths by province, sex, age group and cause (abridged list of
# 43 causes, one page per cause), INE volumes 1933-1940, for the transcribing agents
# (prov_age_cause_agent_brief.md):
#   Rscript prov_age_cause_pages.R <years, e.g. 1933,1934> <causes, e.g. 41,42>
# Output: SPAIN_DATA/work/spain_prov_age_cause/y<year>/c<cause>_left.png and _right.png (280 dpi)
suppressMessages({library(pdftools); library(magick)})
dir <- Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality")
a <- commandArgs(TRUE); years <- strsplit(a[1], ",")[[1]]; causes <- as.integer(strsplit(a[2], ",")[[1]])
# PDF page of cause k = k + offset, from the headings "(Rubrica num. k)" in the text layer
offset <- c(`1933` = 131, `1934` = 70, `1935` = 67, `1936` = 68, `1937` = 70, `1938` = 69, `1939` = 71, `1940` = 69)
# 1934: one page more from about cause 34 on (cause 33 is on page 103, cause 36 on page 107)
page_of <- function(y, k) k + offset[[y]] + (y == "1934" && k >= 34)
for (y in years) for (k in causes) {
  d <- file.path(dir, "work/spain_prov_age_cause", paste0("y", y)); dir.create(d, FALSE, TRUE)
  o <- file.path(d, sprintf("c%d_%s.png", k, c("left", "right"))); if (all(file.exists(o))) next
  i <- image_read(pdf_render_page(file.path(dir, sprintf("ine_historia_%s.pdf", y)), page = page_of(y, k), dpi = 280))
  w <- image_info(i)$width; h <- image_info(i)$height
  image_write(image_crop(i, sprintf("%dx%d+0+0", round(w * 0.515), h)), o[1]); image_write(image_crop(i, sprintf("%dx%d+%d+0", round(w * 0.515), h, round(w * 0.485))), o[2])
}
