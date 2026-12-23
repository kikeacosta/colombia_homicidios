# Page images of the births by province (INE volumes 1933-1946) for the transcribing agents
# (births_agent_brief.md):  Rscript births_pages.R <year>
# 1933-1940 table I (births by sex, legitimacy, stillbirths); 1941-1946 table III and tables V(1), V(2) by month.
# Output: SPAIN_DATA/work/spain_births/b<year>_p<page>_{left,right}.png (280 dpi)
suppressMessages({library(pdftools); library(magick)})
dir <- Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality")
y <- commandArgs(TRUE)[1]
pg <- list(`1933` = 9, `1934` = 9, `1935` = 8, `1936` = 9, `1937` = 9, `1938` = 9, `1939` = 11, `1940` = 9)[[y]]; if (is.null(pg)) pg <- c(11, 13, 14)
for (p in pg) {
  i <- image_read(pdf_render_page(file.path(dir, sprintf("ine_historia_%s.pdf", y)), page = p, dpi = 280)); w <- image_info(i)$width; h <- image_info(i)$height
  o <- file.path(dir, "work/spain_births", sprintf("b%s_p%d", y, p))
  if (w > h) { image_write(image_crop(i, sprintf("%dx%d+0+0", round(w * 0.515), h)), paste0(o, "_left.png")); image_write(image_crop(i, sprintf("%dx%d+%d+0", round(w * 0.515), h, round(w * 0.485))), paste0(o, "_right.png")) } else image_write(i, paste0(o, "_left.png"))
  cat(y, p, w, h, "\n")
}
