# Which volumes print old-style figures (0, 1, 2 short; 3-9 rise or descend)?
# From the training glyphs of each year (train_<year>.rds, step2.R): the
# height of a 0 relative to a 7. Lining figures: about 1; old-style: about 0.7.
# Usage: Rscript figure_style.R <run_folder>
suppressPackageStartupMessages(library(data.table))
run <- commandArgs(TRUE)[1]
for (d in sort(list.dirs(run, recursive = FALSE))) {
  y <- sub("^y", "", basename(d)); f <- file.path(d, sprintf("train_%s.rds", y)); if (!file.exists(f)) next
  tr <- readRDS(f)
  h <- tr$X[, "height"]; lab <- tr$y
  r <- median(h[lab == "0"]) / median(h[lab == "7"])
  cat(y, "| height 0 / 7:", round(r, 2), "| glyphs", length(lab), "|", if (r < 0.85) "OLD-STYLE" else "lining", "\n")
}
