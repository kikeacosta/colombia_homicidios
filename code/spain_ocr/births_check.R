# Checks of the transcribed births by province:  Rscript births_check.R   (from the project root)
suppressMessages(library(data.table))
dir <- file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "work/spain_births")
for (f in list.files(dir, "^births_[0-9]{4}\\.csv$", full.names = TRUE)) {
  x <- fread(f, encoding = "UTF-8", colClasses = list(character = "note")); y <- x$year[1]
  stopifnot(!anyDuplicated(x[, .(row, variable)]), setequal(x$row, 1:51), x[, .N, by = variable][, all(N == 51)])
  n <- x[!grepl("^pct", variable)]; cl <- n[, .(gap = value[row == 51] - sum(value[row <= 50])), by = variable][gap != 0]
  w <- dcast(x, row ~ variable, value.var = "value")
  if (y <= 1940) { if (!"deliveries_total" %in% names(w)) w[, deliveries_total := deliveries_single + deliveries_double + deliveries_multiple] # not printed in 1933
    r <- w[, .(row, deliveries = deliveries_single + deliveries_double + deliveries_multiple - deliveries_total)]
    for (g in c("live", "stillborn", "at_birth", "before24h", "abortos")) r[, (g) := w[[paste0(g, "_male")]] + w[[paste0(g, "_female")]] - w[[paste0(g, "_total")]]]
    r[, babies := w$deliveries_single + 2 * w$deliveries_double + 3 * w$deliveries_multiple - w$live_total - w$abortos_total] # off by the quadruples
    for (s in c("male", "female", "total")) r[, paste0("parts_", s) := w[[paste0("stillborn_", s)]] + w[[paste0("at_birth_", s)]] + w[[paste0("before24h_", s)]] - w[[paste0("abortos_", s)]]]
  } else { m <- as.matrix(w[, sprintf("m%02d", 1:12), with = FALSE])
    r <- w[, .(row, live = live_male + live_female - live_total, months = rowSums(m) - live_total, pct1 = fifelse(abs(100 * rowSums(m[, 1:6]) / live_total - pct_h1) > .021, 1, 0), pct2 = fifelse(abs(100 * rowSums(m[, 7:12]) / live_total - pct_h2) > .021, 1, 0))] }
  b <- melt(r, id.vars = "row")[value != 0]
  cat(y, "| variables", uniqueN(x$variable), "| live births", x[row == 51 & variable == "live_total", value], "| columns off:", cl[, paste(variable, gap)], "| rows off:", b[, paste(row, variable, value)], "| notes", x[!is.na(note) & note != "", .N], "\n")
}
