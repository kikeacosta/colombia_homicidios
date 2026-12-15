# Prepares the folder of the agent that transcribes the cause-of-death columns
# the reader could not close (mapped rubrics only), and the half pages the
# reader could not lay out: Rscript make_todo_causes.R <year> <causes2_folder>
# Writes <causes2>/agents/y<year>/ with todo_<year>.csv, the map, items,
# strip.R, the cells files and BRIEF.md.
suppressPackageStartupMessages(library(data.table))
a <- commandArgs(TRUE); y <- as.integer(a[1]); base <- a[2]
run <- file.path(base, "run", sprintf("y%d", y)); out <- file.path(base, "agents", sprintf("y%d", y))
dir.create(out, showWarnings = FALSE, recursive = TRUE)
it <- fread(file.path(base, sprintf("y%d", y), sprintf("items_%d.csv", y)), colClasses = list(character = "item"))
lay <- fread(file.path(run, "age_layout.csv"))
cc <- fread(file.path(run, sprintf("colcheck_%d.csv", y)), colClasses = list(character = "age"))
todo <- cc[col_ok == FALSE & sex %in% c("male", "female"), .(pdf_page, side, col, age, sex, what = "column")]
todo <- merge(todo, it[, .(age = item, pdf_page, side)], by = c("age", "pdf_page", "side"))
ff <- file.path(run, sprintf("failed_%d.csv", y))
if (file.exists(ff)) { f <- unique(fread(ff)[, .(pdf_page, side)]); todo <- rbind(todo, f[, .(age = NA_character_, pdf_page, side, col = NA_integer_, sex = NA_character_, what = "halfpage")]) }
setcolorder(todo, c("pdf_page", "side", "col", "age", "sex", "what")); setorder(todo, pdf_page, side, col)
fwrite(todo, file.path(out, sprintf("todo_%d.csv", y)))
fwrite(lay, file.path(out, "age_layout.csv")); fwrite(it, file.path(out, sprintf("items_%d.csv", y)))
src <- dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)))
invisible(file.copy(file.path(src, "strip.R"), out, overwrite = TRUE)); invisible(file.copy(file.path(src, "causes_agent_brief2.md"), file.path(out, "BRIEF.md"), overwrite = TRUE))
for (f in list.files(run, sprintf("^cells_%d_.*rds$", y), full.names = TRUE)) invisible(file.copy(f, out, overwrite = TRUE))
cat(y, "| open mapped columns", sum(todo$what == "column"), "| half pages to transcribe", sum(todo$what == "halfpage"), "\n")
