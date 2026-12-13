# Prepares the folder of the agent that transcribes what the reader could not
# close in one year: Rscript make_todo.R <year> <run_folder> <agent_folder>
# Writes todo_<year>.csv (open columns and the half pages left to agents),
# ref_totals_<year>.csv (deaths by province and sex), and copies the layout,
# strip.R and the cells files (strip.R needs them to find columns and rows).
suppressPackageStartupMessages(library(data.table))
a <- commandArgs(TRUE); y <- as.integer(a[1]); run <- a[2]; out <- a[3]
# optional 4th argument: only these single ages (e.g. 15:44); no half pages then
age_sel <- if (length(a) >= 4) { r <- as.integer(strsplit(a[4], ":")[[1]]); as.character(r[1]:r[2]) } else NULL
proj <- Sys.getenv("PROJ", "C:/Users/kikep/gits/colombia_homicidios")
dir.create(out, showWarnings = FALSE, recursive = TRUE)
lay <- fread(file.path(run, "age_layout.csv"))[year == y]
cc <- fread(file.path(run, sprintf("colcheck_%d.csv", y)))
todo <- rbind(cc[col_ok == FALSE, .(pdf_page, side, col, age = as.character(age), sex, what = "column")],
              lay[mode == "agent", .(pdf_page, side, col = NA_integer_, age = ages, sex = NA_character_, what = "halfpage")])
if (!is.null(age_sel)) todo <- todo[what == "column" & age %in% age_sel]
setorder(todo, pdf_page, side, col)
fwrite(todo, file.path(out, sprintf("todo_%d.csv", y)))
ref <- fread(file.path(proj, "data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv"), encoding = "UTF-8", colClasses = list(character = "province_code"))
r <- ref[year == y & sex %in% c("male", "female") & !is.na(province_code) & province_code != ""]
ord <- unique(r[, .(province_code)])[, row := .I]
fwrite(merge(r, ord, by = "province_code")[order(row, sex), .(year, row, province, province_code, sex, deaths)], file.path(out, sprintf("ref_totals_%d.csv", y)))
fwrite(lay, file.path(out, "age_layout.csv"))
file.copy(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE))), "strip.R"), out, overwrite = TRUE)
for (f in list.files(run, sprintf("^cells_%d_.*rds$", y), full.names = TRUE)) file.copy(f, out, overwrite = TRUE)
cat(y, "| open columns", sum(todo$what == "column"), "| half pages", sum(todo$what == "halfpage"), "| cells to transcribe about", 51 * sum(todo$what == "column") + 51 * sum(lay[mode == "agent", n_cols]), "\n")
