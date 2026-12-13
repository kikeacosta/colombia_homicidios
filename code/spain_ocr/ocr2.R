# Cell and glyph extraction for the INE single-age tables by province.
# geometry: columns from a sparse OCR (clusters of right edges of numbers),
# rows from a regular lattice anchored on the totals row (ocr_half4 logic).
# each cell becomes a binary matrix with the rule lines painted white, and is
# split into glyphs by the vertical projection of its ink.
# old-style figures (1941-1946 volumes): 0, 1 and 2 are short, 3-9 rise or descend
SPAIN_DATA <- Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality") # scanned INE volumes and working folders
OLDSTYLE <- Sys.getenv("OLDSTYLE") == "1"
suppressPackageStartupMessages({library(magick); library(tesseract); library(data.table)})
eng_sparse <- tesseract(options = list(tessedit_char_whitelist = "0123456789.", tessedit_pageseg_mode = "11"))
eng_cell <- tesseract(options = list(tessedit_char_whitelist = "0123456789.", tessedit_pageseg_mode = "7", classify_bln_numeric_mode = "1"))
runs <- function(v) { r <- rle(v); e <- cumsum(r$lengths); s <- e - r$lengths + 1; data.frame(s = s[r$values], e = e[r$values]) }
bbox_df <- function(d) { b <- do.call(rbind, lapply(strsplit(d$bbox, ","), as.numeric)); d$x1 <- b[, 1]; d$y1 <- b[, 2]; d$x2 <- b[, 3]; d$y2 <- b[, 4]; d$yc <- (d$y1 + d$y2) / 2; as.data.table(d) }
smooth <- function(v, k) { z <- as.numeric(stats::filter(v, rep(1 / k, k), sides = 2)); z[is.na(z)] <- 0; z }

# the image(s) of a table: halves of a spread, or the whole page
table_images <- function(year, page, dpi = 300) {
  img <- image_read(pdftools::pdf_render_page(file.path(SPAIN_DATA, sprintf("ine_historia_%d.pdf", year)), page = page, dpi = dpi))
  w <- image_info(img)$width; h <- image_info(img)$height
  prep <- function(x) image_convert(x, colorspace = "gray") |> image_normalize()
  if (w > h) list(left = prep(image_crop(img, geometry_area(round(w / 2) - 10, h, 0, 0))),
                  right = prep(image_crop(img, geometry_area(round(w / 2) - 10, h, round(w / 2) + 10, 0))))
  else list(page = prep(img))
}

# columns as a regular grid of (men, women) pairs: x = a + P * pair + d * sex.
# the clusters of right edges of numbers miss the columns printed as ditto
# signs, merge neighbouring columns and catch dot leaders; the grid fixes all
# three once the expected number of columns is known. a column found close to
# its grid position keeps its own position (the scans are warped); a missing
# one is placed from the grid, shifted by the residual of its nearest neighbours
grid_cols <- function(d, cols, K, width, tol = 40, template = NULL) {
  cc <- cols[n >= 8]; if (nrow(cc) < 4) cc <- cols[n >= 4] # sparse tables (rare causes): fewer numbers per column
  # pages of the oldest ages are mostly ditto signs: too few numbers to fit a
  # grid, so the column positions of a full page of the same side are shifted
  # onto the few numbers there are
  if (nrow(cc) < 0.75 * K && !is.null(template) && length(template) == K) {
    sh <- -70:70
    sc <- sapply(sh, function(s) sum(sapply(d$x2, function(x) min(abs(template + s - x))) < 15))
    gx <- template + sh[which.max(sc)]
    d[, cl := sapply(x2, function(x) { r <- abs(gx - x); if (min(r) < tol) which.min(r) else NA_integer_ })]
    d <- d[!is.na(cl)]
    out <- data.table(cl = seq_len(K), col = seq_len(K), xr = gx, wq = attr(template, "wq"), n = 0L)
    st <- d[, .(n = .N, xr = median(x2)), by = cl]; out[st, n := i.n, on = "cl"]
    out[st[n >= 5], xr := i.xr, on = "cl"]
    attr(out, "fit") <- c(P = diff(gx[c(1, 3)]), score = max(sc), matched = NA, template_shift = sh[which.max(sc)])
    return(list(cols = out, d = d))
  }
  if (nrow(cc) < 4) stop("too few columns to fit a grid and no template of ", K, " columns")
  best <- NULL; j <- 0:(K - 1)
  for (P in seq(180, 340, by = 1)) for (q in seq(0.40, 0.62, by = 0.01)) {
    rel <- P * (j %/% 2) + q * P * (j %% 2)
    a <- unique(round(as.vector(outer(cc$xr, rel, "-"))))
    a <- a[a > 100 & a + max(rel) <= width]  # the whole grid inside the image (the last column can touch the fold)
    if (!length(a)) next
    pos <- outer(a, rel, "+")                     # candidate grids x positions
    sc <- numeric(length(a))
    for (k in seq_len(nrow(cc))) { r <- abs(pos[, 1] - cc$xr[k]); for (c in seq_len(K)[-1]) r <- pmin(r, abs(pos[, c] - cc$xr[k])); sc <- sc + cc$n[k] * pmax(0, 1 - r / tol) }
    w <- which.max(sc); if (is.null(best) || sc[w] > best$s) best <- list(s = sc[w], x = pos[w, ])
  }
  gx <- best$x
  # the scans stretch towards the outer edge: refit with a curvature term on
  # the columns matched so far, and match again
  tt <- j %/% 2; ss <- j %% 2
  for (it in 1:4) {
    m <- sapply(cc$xr, function(x) { r <- abs(gx - x); if (min(r) < tol) which.min(r) else NA_integer_ })
    ok <- !is.na(m); if (sum(ok) < 5) break
    fit <- lm(x ~ t + I(t^2) + s, data.frame(x = cc$xr[ok], t = tt[m[ok]], s = ss[m[ok]]), weights = cc$n[ok])
    gx <- as.numeric(predict(fit, data.frame(t = tt, s = ss)))
  }
  # match each found column to its grid position (anything nearer to it than
  # to the next column)
  tol <- max(tol, 0.42 * min(diff(gx)))
  m <- sapply(cols$xr, function(x) { r <- abs(gx - x); if (min(r) < tol) which.min(r) else NA_integer_ })
  res <- rep(NA_real_, K)
  for (k in seq_len(K)) { h <- which(m == k); if (length(h)) { h <- h[which.max(cols$n[h])]; res[k] <- cols$xr[h] - gx[k] } }
  xr <- gx
  for (k in seq_len(K)) {
    if (!is.na(res[k])) xr[k] <- gx[k] + res[k]
    else if (any(!is.na(res))) { nb <- which(!is.na(res)); nb <- nb[order(abs(nb - k))][1:min(2, length(nb))]; xr[k] <- gx[k] + mean(res[nb]) }
  }
  # words to the nearest column; their own right edges then fix the position
  d[, cl := sapply(x2, function(x) { r <- abs(xr - x); if (min(r) < tol) which.min(r) else NA_integer_ })]
  d <- d[!is.na(cl)]
  wq0 <- median(cols$wq)
  out <- data.table(cl = seq_len(K), col = seq_len(K), xr = xr, wq = wq0, n = 0L)
  st <- d[, .(xr = median(x2), wq = quantile(x2 - x1, 0.9), n = .N), by = cl]
  for (k in seq_len(nrow(st))) if (st$n[k] >= 5) out[cl == st$cl[k], `:=`(xr = st$xr[k], wq = st$wq[k], n = st$n[k])] else out[cl == st$cl[k], n := st$n[k]]
  attr(out, "fit") <- c(P = diff(gx[c(1, 3)]), score = best$s, matched = sum(!is.na(res)))
  list(cols = out, d = d)
}

# rows from the numbers themselves: the vertical centres of the numbers read by
# the sparse OCR, each column shifted by its lag onto the reference column, are
# fitted by 50 evenly spaced province rows, a gap and the totals row (the
# arrangement that catches the most numbers); then each row moves to the median
# centre of its own numbers (the scans are warped), smoothed along the rows.
# returns indices into ys.
row_lattice <- function(d, cols, lag, ys, pitch, n_rows) {
  j <- match(d$cl, cols$cl); yw <- d$yc - lag[j] - ys[1] + 1
  yw <- yw[!is.na(yw) & yw >= 1 & yw <= length(ys)]
  L <- length(ys); H <- tabulate(round(yw), L)
  best <- NULL
  for (p in seq(0.97, 1.03, by = 0.005) * pitch) {
    hw <- round(0.3 * p); Hb <- as.numeric(stats::filter(H, rep(1, 2 * hw + 1), sides = 2)); Hb[is.na(Hb)] <- 0
    for (g in seq(1.45, 2.8, by = 0.05) * p) {
      r <- round(c((0:(n_rows - 1)) * p, (n_rows - 1) * p + g))
      y1 <- 1:(L - max(r)); if (!length(y1)) next
      sc <- numeric(length(y1)); for (k in seq_along(r)) sc <- sc + Hb[y1 + r[k]]
      # the gap above the totals row (1.5 to 2.5 rows in the volumes) and the row
      # just above the first province hold no numbers
      sc <- sc - 2 * Hb[pmin(L, y1 + round((n_rows - 1) * p + g / 2))] - 2 * Hb[pmax(1, y1 - round(p))]
      w <- which.max(sc); if (is.null(best) || sc[w] > best$s) best <- list(s = sc[w], rows = y1[w] + r, p = p)
    }
  }
  rows <- best$rows; p <- best$p
  off <- sapply(seq_along(rows), function(i) { z <- yw[abs(yw - rows[i]) < 0.4 * p]; if (length(z) >= 3) median(z) - rows[i] else NA_real_ })
  if (sum(!is.na(off)) >= 10) {
    k <- which(!is.na(off)); off <- approx(k, off[k], seq_along(off), rule = 2)$y
    off <- as.numeric(runmed(off, 5, endrule = "median"))
    rows <- round(rows + off)
  }
  list(rows = pmax(1, pmin(L, rows)), pitch = p, score = best$s)
}

table_cells <- function(g, n_rows = 50, min_words = 12, max_lag = 45, tess = FALSE, n_cols = NA, template = NULL, straightened = FALSE, extra_top = 6) {
  h <- image_info(g)$height
  a <- as.integer(image_data(g, "gray"))[, , 1]; dark <- a < 120
  hr <- runs(rowMeans(dark) > 0.35); cand <- hr$s[hr$s > h * 0.6 & hr$s < h * 0.97]
  # the bottom rule of the table: the lowest strong rule (a rule may also run
  # between the provinces and the totals row)
  bottom <- if (length(cand)) max(cand) else round(h * 0.9)
  hl <- which(rowMeans(dark) > 0.25); hl <- unique(pmin(nrow(dark), pmax(1, c(hl - 2, hl - 1, hl, hl + 1, hl + 2)))); dark[hl, ] <- FALSE
  d <- bbox_df(ocr_data(g, engine = eng_sparse))
  d <- d[grepl("[0-9]", word) & y2 < bottom + 120] # the totals may lie just under that rule
  d <- d[order(x2)][, cl := cumsum(c(1, diff(x2) > 35))]; d_all <- copy(d)
  keep <- d[, .N, by = cl][N >= min_words, cl]; d <- d[cl %in% keep]
  cols <- d[, .(xr = median(x2), wq = quantile(x2 - x1, 0.9), n = .N), by = cl][order(xr)][, col := .I]
  dy <- d_all[order(cl, yc), .(dd = diff(yc)), by = cl]$dd; pitch <- median(dy[dy > 20 & dy < 60])
  if (!is.finite(pitch)) pitch <- if (!is.null(template)) attr(template, "pitch") else 36
  if (!is.na(n_cols)) { gc <- grid_cols(d_all, cols, n_cols, ncol(dark), template = template); cols <- gc$cols; d <- gc$d }
  # the sparse OCR splits "1.056" at the dot, so the measured width of the
  # numbers can be too short: a cell is at least 70 % of the column spacing
  if (nrow(cols) >= 2) cols[, wq := pmax(wq, 0.7 * median(diff(sort(xr))))]
  # in some volumes (1934) the strongest low rule runs between the provinces
  # and the totals row: the table then ends under the lowest number of the
  # fullest column
  bottom0 <- bottom
  yl <- median(d[, .(m = max(yc)), by = cl]$m) # lowest number of most columns
  if (is.finite(yl) && yl > bottom - 0.5 * pitch) bottom <- round(yl + 0.8 * pitch)
  top <- max(1, round(bottom0 - (n_rows + extra_top) * pitch)) # widened below if the table starts higher
  ys <- top:(bottom - 3)
  prof <- sapply(seq_len(nrow(cols)), function(j) {
    xl <- max(1, round(cols$xr[j] - min(cols$wq[j], 170) - 14)); xr <- min(ncol(dark), round(cols$xr[j] + 8))
    s <- dark[ys, xl:xr, drop = FALSE]; s[, colMeans(s) > 0.4] <- FALSE # vertical rules
    # horizontal rules that do not cross the whole page (the rule above the
    # totals row is broken at every column): they would pull the row lattice
    hr2 <- which(rowMeans(s) > 0.6); hr2 <- unique(pmin(nrow(s), pmax(1, c(hr2 - 1, hr2, hr2 + 1)))); s[hr2, ] <- FALSE
    smooth(rowSums(s), 5)
  })
  ref <- which.max(cols$n)
  lag <- sapply(seq_len(nrow(cols)), function(j) {
    cc <- sapply(-max_lag:max_lag, function(L) { i <- seq_along(ys); k <- i + L; ok <- k >= 1 & k <= length(ys); suppressWarnings(cor(prof[i[ok], ref], prof[k[ok], j])) })
    if (all(is.na(cc))) 0L else (-max_lag:max_lag)[which.max(cc)]
  })
  al <- sapply(seq_len(nrow(cols)), function(j) { k <- seq_along(ys) + lag[j]; v <- rep(0, length(ys)); ok <- k >= 1 & k <= length(ys); v[ok] <- prof[k[ok], j]; v })
  P <- smooth(rowSums(al), 15)
  # a rotated scan shows as a lag that grows across the page; a column then
  # also drifts sideways from top to bottom and its last digit is cut. turn
  # the image level and start again (once)
  if (!straightened && nrow(cols) >= 4) {
    s <- unname(coef(lm(lag ~ cols$xr, weights = cols$n + 1))[2])
    if (is.finite(s) && abs(s) > 0.002) {
      deg <- -atan(s) * 180 / pi
      r <- table_cells(image_repage(image_rotate(image_background(g, "white"), deg)), n_rows, min_words, max_lag, tess, n_cols, template, straightened = TRUE, extra_top = extra_top)
      r$rotation <- deg; return(r)
    }
  }
  lat <- row_lattice(d, cols, lag, ys, pitch, n_rows)
  rows_ref <- lat$rows; pitch <- lat$pitch
  # the first row at the very top of the range: the table may start higher
  if (rows_ref[1] < 1.5 * pitch && top > 1 && extra_top < 22) return(table_cells(g, n_rows, min_words, max_lag, tess, n_cols, template, straightened = straightened, extra_top = extra_top + 8))
  # the sparse OCR reads few of the wide totals, so the totals row is placed by
  # the gap alone: move it to the ink peak within half a row
  k <- max(1, rows_ref[n_rows + 1] - round(0.5 * pitch)):min(length(ys), rows_ref[n_rows + 1] + round(0.5 * pitch))
  rows_ref[n_rows + 1] <- k[which.max(P[k])]
  out <- list(); mats <- list()
  for (j in seq_len(nrow(cols))) {
    xr <- min(ncol(dark), round(cols$xr[j] + 6))
    xlw <- max(1, round(cols$xr[j] - min(cols$wq[j], 170) - 16 - 70))
    rule_x <- xlw - 1 + which(colMeans((a < 120)[ys, xlw:xr, drop = FALSE]) > 0.35)
    rule_x <- unique(c(rule_x - 2, rule_x - 1, rule_x, rule_x + 1, rule_x + 2))
    for (i in seq_along(rows_ref)) {
      wide <- if (i == length(rows_ref)) 70 else 0
      xl <- max(1, round(cols$xr[j] - min(cols$wq[j], 170) - 16 - wide))
      yc <- ys[rows_ref[i]] + lag[j]
      y0 <- max(1, round(yc - 0.55 * pitch)); y1 <- min(h, y0 + round(1.1 * pitch) - 1)
      xr_c <- if (i == length(rows_ref)) min(ncol(dark), xr + 14) else xr # totals can stick out on the right
      m <- a[y0:y1, xl:xr_c, drop = FALSE]
      rc <- intersect(rule_x, xl:xr_c) - xl + 1; m[, rc] <- 255L
      hrow <- intersect(hl, y0:y1) - y0 + 1; m[hrow, ] <- 255L
      b <- binarize(m)
      key <- sprintf("%d_%d", j, i); mats[[key]] <- m
      t <- NA_character_
      if (tess) {
        cr <- image_read(array(as.raw(t(ifelse(b, 0L, 255L))), dim = c(1, ncol(m), nrow(m)))) |> image_border("white", "12x12")
        t <- if (sum(b) < 25) "" else gsub("[^0-9.]", "", ocr(image_scale(cr, "300%"), engine = eng_cell))
      }
      sp <- d[cl == cols$cl[j] & abs(yc - (y0 + y1) / 2) < 0.45 * pitch]
      out[[length(out) + 1]] <- data.table(col = j, row = i, cid = key, x0 = xl, y0 = y0, ink = sum(b), tess = t,
                                           sparse = if (nrow(sp)) sp$word[1] else NA_character_, sparse_conf = if (nrow(sp)) sp$confidence[1] else NA_real_)
    }
  }
  list(cells = rbindlist(out), mats = mats, cols = cols, pitch = pitch, lag = lag, rotation = 0)
}


# connected components (8-neighbours) of a binary matrix: label matrix, 0 = background
cc_label <- function(b) {
  L <- matrix(ifelse(b, seq_along(b), Inf), nrow(b)); nr <- nrow(b); nc <- ncol(b)
  sh <- function(M, dy, dx) { o <- matrix(Inf, nr, nc)
    ys <- max(1, 1 + dy):min(nr, nr + dy); xs <- max(1, 1 + dx):min(nc, nc + dx)
    if (length(ys) && length(xs) && min(ys) <= max(ys) && min(xs) <= max(xs)) o[ys, xs] <- M[ys - dy, xs - dx]; o }
  repeat {
    M <- L
    for (dy in -1:1) for (dx in -1:1) if (dy | dx) M <- pmin(M, sh(L, dy, dx))
    M[!b] <- Inf
    if (identical(M, L)) break
    L <- M
  }
  L[!b] <- 0; L
}

# glyphs of a cell. components that look like digits (tall enough) set the text
# band; pieces inside the band are kept, specks, dots and rule remnants are
# dropped; pieces overlapping in x are one glyph; over-wide glyphs (touching
# digits) are split into equal parts. returns a list of binary matrices with
# attribute x (left, right) in cell coordinates.
cell_glyphs <- function(b, dw = 15, hmin = if (OLDSTYLE) 10 else 17) {
  if (!is.logical(b)) b <- binarize(b)
  b[, colSums(b) > 0.85 * nrow(b)] <- FALSE
  if (sum(b) < 20) return(list())
  # slanted rule pieces: once the text band is known, pixel columns with a run
  # of ink above or below it (digits stay inside the band) are erased
  L <- cc_label(b)
  ids <- setdiff(unique(as.vector(L)), 0)
  cm <- rbindlist(lapply(ids, function(k) { w <- which(L == k, arr.ind = TRUE)
    data.table(y0 = min(w[, 1]), y1 = max(w[, 1]), ww = diff(range(w[, 2])) + 1, area = nrow(w)) }))
  big <- cm[y1 - y0 + 1 >= hmin & area >= 25 & ww >= 4]
  if (nrow(big)) {
    t0 <- max(1, round(median(big$y0)) - 2); t1 <- min(nrow(b), round(median(big$y1)) + 2)
    # a rule crosses the band: ink both above and below it (marks left by the
    # row above sit only on top)
    if (t0 > 1 && t1 < nrow(b)) {
      ab <- colSums(b[1:(t0 - 1), , drop = FALSE]); be <- colSums(b[(t1 + 1):nrow(b), , drop = FALSE])
      rx <- which(ab >= 2 & be >= 2)
      if (FALSE && length(rx)) { b[, rx] <- FALSE; L <- cc_label(b) }
    }
  }
  ids <- setdiff(unique(as.vector(L)), 0)
  cm <- rbindlist(lapply(ids, function(k) { w <- which(L == k, arr.ind = TRUE)
    data.table(id = k, y0 = min(w[, 1]), y1 = max(w[, 1]), x0 = min(w[, 2]), x1 = max(w[, 2]), area = nrow(w)) }))
  cm[, `:=`(hh = y1 - y0 + 1, ww = x1 - x0 + 1)]
  cm <- cm[!(ww <= 3 & hh > 0.6 * nrow(b))] # rule remnants
  big <- cm[hh >= hmin & area >= 25 & ww >= 4]
  if (!nrow(big)) return(list())
  top <- median(big$y0); bot <- median(big$y1); bh <- bot - top + 1
  # pieces must touch the text band; small pieces are kept only when they lie
  # under a digit-like piece (a broken stroke), standalone ones must be tall
  # and not hair-thin (rule remnants, thousands dots, specks)
  # pieces lying wholly outside the band (marks from the row above or below) go;
  # the rest are grouped by overlap in x, and a group is a glyph when, taken
  # together, it is tall enough and not hair-thin (faint digits print broken)
  cm <- cm[y1 >= top - 2 & y0 <= bot + 2 & area >= 4]
  if (!nrow(cm)) return(list())
  setorder(cm, x0); cm[, grp := cumsum(c(1, head(cummax(x1), -1) < x0[-1] - 0))]
  # a faint 0, 6 or 8 can print as two narrow halves almost touching: merge
  # neighbouring narrow groups when the gap is tiny and the pair is digit-wide
  # (two real 1s are ~10 px apart)
  repeat {
    gs <- cm[, .(gx0 = min(x0), gx1 = max(x1)), by = grp][order(gx0)]
    if (nrow(gs) < 2) break
    gap <- gs$gx0[-1] - gs$gx1[-nrow(gs)] - 1; wl <- gs$gx1 - gs$gx0 + 1
    k <- which(gap <= 3 & wl[-nrow(gs)] < 0.75 * dw & wl[-1] < 0.75 * dw & (gs$gx1[-1] - gs$gx0[-nrow(gs)] + 1) <= 1.3 * dw)
    if (!length(k)) break
    cm[grp == gs$grp[k[1] + 1], grp := gs$grp[k[1]]]
  }
  gs <- cm[, .(gy0 = min(y0), gy1 = max(y1), gx0 = min(x0), gx1 = max(x1), ga = sum(area)), by = grp]
  gs <- gs[gy1 - gy0 + 1 >= (if (OLDSTYLE) 0.4 else 0.6) * bh & gx1 - gx0 + 1 >= 4 & ga >= 20]
  cm <- cm[grp %in% gs$grp]
  if (!nrow(cm)) return(list())
  out <- list()
  for (gk in unique(cm$grp)) {
    z <- cm[grp == gk]; x0 <- min(z$x0); x1 <- max(z$x1)
    yy <- max(1, min(z$y0)):min(nrow(b), max(z$y1))
    g <- matrix(L[yy, x0:x1, drop = FALSE] %in% z$id, length(yy))
    wdt <- ncol(g); n <- if (wdt > 1.6 * dw) max(1, round(wdt / dw)) else 1
    cuts <- round(seq(0, wdt, length.out = n + 1))
    for (q in seq_len(n)) {
      gq <- g[, (cuts[q] + 1):cuts[q + 1], drop = FALSE]
      rq <- which(rowSums(gq) > 0); cq <- which(colSums(gq) > 0)
      if (!length(rq)) next
      o <- gq[min(rq):max(rq), min(cq):max(cq), drop = FALSE]
      attr(o, "x") <- x0 - 1 + cuts[q] + range(cq)
      out[[length(out) + 1]] <- o
    }
  }
  out
}

# the totals cell is wide and may catch the end of the neighbouring total:
# keep the glyphs from the right edge leftwards while the gaps stay small
right_group <- function(gs, max_gap = 30) {
  if (length(gs) < 2) return(gs)
  x <- t(sapply(gs, attr, "x"))
  keep <- length(gs)
  for (k in rev(seq_len(length(gs) - 1))) { if (x[k + 1, 1] - x[k, 2] - 1 > max_gap) break; keep <- c(k, keep) }
  gs[keep]
}

# feature vector of a glyph: block averages on a 12 x 16 grid plus shape
glyph_feat <- function(g, nx = 12, ny = 16) {
  h <- nrow(g); w <- ncol(g)
  ry <- pmin(ny, floor((seq_len(h) - 1) / h * ny) + 1); rx <- pmin(nx, floor((seq_len(w) - 1) / w * nx) + 1)
  m <- matrix(0, ny, nx); n <- matrix(0, ny, nx)
  for (i in seq_len(h)) { m[ry[i], ] <- m[ry[i], ] + tapply(g[i, ], factor(rx, 1:nx), sum, default = 0); n[ry[i], ] <- n[ry[i], ] + tabulate(rx, nx) }
  f <- as.vector(m / pmax(n, 1))
  c(f, aspect = 3 * w / h, height = h / 30)
}

# threshold of each cell halfway between its background and its darkest ink,
# so that faint print is not lost; a cell without contrast is blank
binarize <- function(m) {
  bg <- median(m); ink <- quantile(m, 0.02)
  if (bg - ink < 50) return(matrix(FALSE, nrow(m), ncol(m)))
  m < min(190, (bg + ink) / 2)
}
