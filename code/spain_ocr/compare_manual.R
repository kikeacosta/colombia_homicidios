# Machine reading against the agents' transcription, cell by cell, in the
# columns the agents read (from the run folder): Rscript compare_manual.R <year>
suppressPackageStartupMessages(library(data.table))
y <- as.integer(commandArgs(TRUE)[1])
m <- fread(sprintf("manual_%d.csv", y))
cl <- readRDS(sprintf("read_%d.rds", y))$cl
fs <- list.files(".", sprintf("^cells_%d_.*rds$", y))
info <- data.table(f = seq_along(fs), pdf_page = as.integer(sub(sprintf("cells_%d_([0-9]+)_.*", y), "\\1", fs)), side = sub(".*_([a-z]+)\\.rds$", "\\1", fs))
x <- merge(merge(cl[, .(f, col, row, v)], info, by = "f"), m[, .(pdf_page, side, col, row, deaths)], by = c("pdf_page", "side", "col", "row"))
cat(y, "| cells compared", nrow(x), "| machine = agent", sum(x$v == x$deaths), "| differ", sum(x$v != x$deaths),
    sprintf("(%.1f %% of the cells in columns that did not add up)", 100 * mean(x$v != x$deaths)), "\n")
print(head(x[v != deaths, .(pdf_page, side, col, row, machine = v, agent = deaths)], 15))
