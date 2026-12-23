# Spain, population by province, sex and single year of age in the censuses of
# 1930 and 1940 (population present on census day, "de hecho").
#
# Input (gitignored, SPAIN_DATA/work/spain_census/<census>/<province>/), transcribed by
# agents from the page images of code/spain_ocr/census_pages.R with
# code/spain_ocr/census_agent_brief.md:
#   pop_<census>_<province>.csv   1930: age, male, female, both
#                                 1940: age, male and female, each with single, married, widowed
# Checks: every age, men + women = printed both (1930) or marital states = total (1940);
# every column, ages = printed total of the province. A cell takes the value implied by
# the totals only where its row and its column both imply that same value; the printed
# value stays in `printed`.
# Output: data_input/reference/spain_ine_census_population_province_sex_age_1930_1940.csv
#         and _notes.md
suppressMessages(library(data.table))
dir <- file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "work/spain_census")
ref <- unique(fread("data_input/reference/spain_ine_deaths_province_sex_age_1933-1946.csv", encoding = "UTF-8", colClasses = list(character = "province_code"))[, .(province, province_code)])
slug <- function(s) { s <- iconv(s, "UTF-8", "ASCII//TRANSLIT"); gsub("[^a-z]+", "_", tolower(gsub("[^A-Za-z ]", "", s))) }
ref <- ref[, .SD[.N], by = province_code]   # spelling varies between volumes
stopifnot(nrow(ref) == 50)
ref[, slug := slug(province)]
ref[slug %like% "coru", slug := "coruna"][slug %like% "palmas", slug := "las_palmas"][slug %like% "tenerife", slug := "santa_cruz_de_tenerife"][slug %like% "castell", slug := "castellon_de_la_plana"]

out <- list(); chk <- list(); fail <- list()
for (f in list.files(dir, "^pop_[0-9]{4}_.*csv$", recursive = TRUE, full.names = TRUE)) {
  x <- fread(f, encoding = "UTF-8", colClasses = list(character = c("age", "note")))
  x[is.na(note), note := ""]
  y <- x$census[1]; p <- x$province[1]
  stopifnot(p %in% ref$slug, !anyDuplicated(x$age), "total" %in% x$age)
  r <- list()
  for (s in c("male", "female")) {
    o <- setdiff(c("male", "female"), s); i <- substr(s, 1, 1)
    # what the rest of the row says this cell should be (NA if the row prints no check)
    imp <- if (y == 1930) x$both - x[[o]] else rowSums(as.matrix(x[, grep(paste0("^", i, "_"), names(x), value = TRUE), with = FALSE]))
    r[[s]] <- data.table(age = x$age, sex = s, printed = x[[s]], implied = imp, note = x$note)
  }
  d <- rbindlist(r)
  gap <- d[, .(gap = printed[age == "total"] - sum(printed[age != "total"])), by = sex]
  d <- gap[d, on = "sex"]
  d[, population := printed]
  d[age != "total" & gap != 0 & !is.na(implied) & implied == printed + gap, `:=`(population = as.integer(implied), set = TRUE)]
  # the printed total itself: the row and the sum of the ages imply another value
  sm <- d[age != "total", .(sm = sum(population)), by = sex]
  d <- sm[d, on = "sex"]
  d[age == "total" & !is.na(implied) & implied != printed & implied == sm, `:=`(population = as.integer(implied), set = TRUE)]
  d[set == TRUE, note := trimws(paste0("printed ", printed, ", row and column totals both imply ", population, ifelse(note == "", "", "; ")  , note))]
  rows_ok <- if (y == 1930) d[!is.na(implied) & sex == "male", sum(implied == printed)] else d[, sum(implied == printed)]
  rows_n <- if (y == 1930) d[!is.na(implied) & sex == "male", .N] else nrow(d)
  g2 <- d[, .(gap = population[age == "total"] - sum(population[age != "total"])), by = sex]
  chk[[f]] <- data.table(census = y, slug = p, rows_ok, rows = rows_n, gap_male = g2[sex == "male", gap], gap_female = g2[sex == "female", gap],
    total_male = d[sex == "male" & age == "total", population], total_female = d[sex == "female" & age == "total", population], set = d[, sum(set %in% TRUE)])
  bad <- d[!is.na(implied) & implied != population]
  if (nrow(bad)) fail[[f]] <- bad[, .(census = y, slug = p, sex, age, printed, implied, note)]
  out[[f]] <- d[, .(census = y, slug = p, sex, age, population, printed, note)]
}
res <- merge(rbindlist(out), ref, by = "slug"); chk <- merge(rbindlist(chk), ref, by = "slug"); fail <- rbindlist(fail)
res[, ord := fcase(age == "over", 900, age == "unknown", 901, age == "total", 902, default = suppressWarnings(as.numeric(sub("-.*", "", age))))]
setorder(res, census, province_code, sex, ord); setorder(chk, census, province_code)
base <- "data_input/reference/spain_ine_census_population_province_sex_age_1930_1940"
fwrite(res[, .(census, province, province_code, sex, age, population, printed, note)], paste0(base, ".csv"))
print(chk[, .(provinces = .N, rows_ok = sum(rows_ok), rows = sum(rows), columns_ok = sum((gap_male == 0) + (gap_female == 0)), cells_set = sum(set), male = sum(total_male), female = sum(total_female)), by = census])
cat("columns still not adding up:\n"); print(chk[gap_male != 0 | gap_female != 0, .(census, province, gap_male, gap_female)])
cat("cells set by both totals:\n"); print(res[population != printed, .(census, province, sex, age, printed, population)])
cat("rows still failing:\n"); print(fail[sex == "male" | census == 1940, .(census, slug, sex, age, printed, implied)])

miss <- lapply(c(1930, 1940), function(y) ref[!province_code %in% chk[census == y, province_code], province])
nl <- c("# Spain: population by province, sex and single year of age, censuses of 1930 and 1940", "",
  sprintf("Data: `%s.csv`. Built by `code/100_spain_census_population.R`.", basename(base)), "",
  "Source: INE archive (Fondo documental), provincial tables by single year of age, population present (de hecho). 1930: *Censo de población de 1930*, volume III, \"Clasificación por edades, año por año\". 1940: *Censo de la población de España de 1940*, volume II, \"Clasificación por edades\". Transcribed from page images by one agent per province.", "",
  "Columns: `age` single years as printed; `over` is the open group at the end; `unknown` age not stated; `total` the printed total. Ages above the last person may have no row. `population` is the value to use; `printed` is the value in the volume, and `note` says why they differ.", "",
  sprintf("Provinces: 1930, %d of 50; 1940, %d of 50.%s", chk[census == 1930, .N], chk[census == 1940, .N],
    if (length(miss[[2]])) paste0(" Missing in 1940 (on 2026-12-23 the INE archive returned empty files for them): ", paste(miss[[2]], collapse = ", "), ".") else ""), "",
  "The 1940 census is widely held to overstate the population (see Ortega and Silvestre 2006).", "",
  "## Checks", "", "| census | province | ages adding up | gap in men | gap in women | men (total) | women (total) | cells set by totals |", "|---|---|---|---|---|---|---|---|",
  chk[, sprintf("| %d | %s | %d of %d | %d | %d | %d | %d | %d |", census, province, rows_ok, rows, gap_male, gap_female, total_male, total_female, set)], "",
  "Gap: total minus the sum of the ages, after setting the cells below.", "",
  "With the total of Valencia set, the provinces of 1930 add up to 23,563,867, the published population of Spain in that census.", "", "## Cells set by the totals", "", res[population != printed, sprintf("- %d, %s, %s, age %s: printed %d, used %d", census, province, sex, age, printed, population)], "",
  "## Other notes", "", unique(res[note != "" & population == printed & !age %in% c("over", "unknown"), .(census, province, age, note)])[, sprintf("- %d, %s, age %s: %s", census, province, age, note)])
writeLines(enc2utf8(nl), paste0(base, "_notes.md"), useBytes = TRUE)
