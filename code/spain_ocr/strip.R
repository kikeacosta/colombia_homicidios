# Crop of a few columns of the age table, at 300 dpi, with the row number
# (1-50 provinces, 51 = TOTALES) written on the left of every row, for reading
# by eye: Rscript strip.R <year> <pdf_page> <side> <col_from> <col_to> <out.png> [extra_left_px extra_right_px]
# Column and row positions come from cells_<year>_<page>_<side>.rds (step1.R)
# when it is in the folder; otherwise the whole half page is written.
suppressPackageStartupMessages({library(magick); library(data.table)})
a <- commandArgs(TRUE)
y <- as.integer(a[1]); p <- as.integer(a[2]); s <- a[3]; c0 <- as.integer(a[4]); c1 <- as.integer(a[5]); out <- a[6]
xl_extra <- if (length(a) >= 7) as.integer(a[7]) else 0; xr_extra <- if (length(a) >= 8) as.integer(a[8]) else 0
img <- image_read(pdftools::pdf_render_page(file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), sprintf("ine_historia_%d.pdf", y)), page = p, dpi = 300))
w <- image_info(img)$width; h <- image_info(img)$height
g <- if (s == "left") image_crop(img, geometry_area(round(w / 2) - 10, h, 0, 0)) else if (s == "right") image_crop(img, geometry_area(round(w / 2) - 10, h, round(w / 2) + 10, 0)) else img
g <- image_convert(g, colorspace = "gray")
fc <- sprintf("cells_%d_%d_%s.rds", y, p, s)
if (!file.exists(fc)) { image_write(g, out); cat("no cells file: whole half page written to", out, "\n"); quit(save = "no") }
r <- readRDS(fc); cols <- r$cols; cl <- r$cells
# the reader may have turned the half page level: the same turn here
if (!is.null(r$rotation) && r$rotation != 0) g <- image_repage(image_rotate(image_background(g, "white"), r$rotation))
x0 <- max(1, round(cols$xr[c0] - cols$wq[c0] - 60 - xl_extra)); x1 <- min(image_info(g)$width, round(cols$xr[c1] + 30 + xr_extra))
yc <- cl[col == c0, .(row, yc = y0 + 0.55 * r$pitch)][order(row)]
y0 <- max(1, round(min(yc$yc) - 3 * r$pitch)); y1 <- min(image_info(g)$height, round(max(yc$yc) + 1.5 * r$pitch))
crop <- image_crop(g, geometry_area(x1 - x0, y1 - y0, x0, y0))
lab <- image_blank(70, y1 - y0, "white")
for (k in seq_len(nrow(yc))) lab <- image_annotate(lab, sprintf("%d", yc$row[k]), size = 22, color = "blue", location = sprintf("+4+%d", round(yc$yc[k] - y0 - 12)))
# column numbers on top
top <- image_blank(x1 - x0 + 70, 40, "white")
for (j in c0:c1) top <- image_annotate(top, sprintf("c%d", j), size = 22, color = "red", location = sprintf("+%d+8", round(70 + cols$xr[j] - x0 - 40)))
im <- image_append(c(top, image_append(c(lab, crop))), stack = TRUE)
image_write(im, out)
cat("written", out, "| width", x1 - x0 + 70, "| rows", nrow(yc), "\n")
