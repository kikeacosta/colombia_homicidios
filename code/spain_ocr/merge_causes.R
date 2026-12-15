# merge the per-year transcriptions of violent causes, add province codes by
# printed row (1-50, alphabetical order as in the deaths file), check, write.
# Per-year files: D:/data/spain_mortality/work/spain_causes/causes_<year>.csv
# (1933-1935 transcribed 2026-12 with BRIEF_1933-1935.md, 1936-1942 with
# causes_agent_brief.md). Run from the project root.
suppressPackageStartupMessages(library(data.table))
s <- Sys.getenv("CAUSES_DIR", file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "work/spain_causes"))
proj <- Sys.getenv("PROJ", "C:/Users/kikep/gits/colombia_homicidios")
ref <- fread(file.path(proj, "data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv"), encoding = "UTF-8", colClasses = list(character = "province_code"))
ord <- ref[year == 1940 & sex == "total" & !is.na(province_code) & province_code != "", .(province_code)][, row := .I]
fs <- list.files(s, "^causes_19[34][0-9]\\.csv$", full.names = TRUE)
cat("files:", basename(fs), "\n")
x <- rbindlist(lapply(fs, fread, encoding = "UTF-8", colClasses = list(character = c("item", "note"))), fill = TRUE)
x[, row := as.integer(row)]
x[is.na(note), note := ""]
x <- merge(x, ord, by = "row", all.x = TRUE)
x[province == "TOTALES" | row == 51, province_code := NA_character_]
# checks: provinces add up to the printed totals, for every item and sex
chk <- merge(x[row <= 50, .(sum_prov = sum(deaths)), by = .(year, item, sex)],
             x[row == 51, .(printed = deaths), by = .(year, item, sex)], by = c("year", "item", "sex"), all = TRUE)
bad <- chk[is.na(printed) | sum_prov != printed]
cat("columns:", nrow(chk), "| not adding up:", nrow(bad), "\n"); if (nrow(bad)) print(bad)
# check: the all-causes column against the deaths by province and sex
tot <- x[row <= 50 & grepl("^(TOTAL|TG)", item)]
cmp <- merge(tot[, .(year, province_code, sex, deaths)], ref[, .(year, province_code, sex, ref = deaths)],
             by = c("year", "province_code", "sex"), all.x = TRUE)
cat("all-causes cells differing from the deaths file:\n"); print(cmp[is.na(ref) | deaths != ref])
print(x[, .(items = uniqueN(item), rows = .N, provinces = uniqueN(row[row <= 50])), by = year])
setorder(x, year, item, sex, row)
fwrite(x[, .(year, item, item_label, province, province_code, row, sex, deaths, pdf_page, note)],
       "data_input/reference/spain_ine_deaths_province_cause_sex_1933-1942.csv")
cat("written\n")
