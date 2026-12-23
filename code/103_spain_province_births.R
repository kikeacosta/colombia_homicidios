# Spain, births by province 1933-1946: live births by sex, stillbirths and deaths before 24 hours by sex
# (1933-1940), legitimacy and month of birth (1941-1946). Assembles SPAIN_DATA/work/spain_births
# (code/spain_ocr/births_*), one line per province, year and variable.
suppressMessages(library(data.table))
dir <- Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"); out <- "data_input/reference/"
g <- fread(paste0(out, "spain_ine_deaths_province_cause_groups_sex_1933-1946.csv"), encoding = "UTF-8", colClasses = list(character = c("province_code", "item")))
r <- unique(g[year == 1935, .(province, province_code)]); r[, key := gsub("[^a-z]", "", tolower(iconv(sub(" ?\\(.*", "", province), "UTF-8", "ASCII//TRANSLIT")))]
setorder(r, key); r[, row := .I]; stopifnot(nrow(r) == 50)
x <- rbindlist(lapply(list.files(file.path(dir, "work/spain_births"), "^births_[0-9]{4}\\.csv$", full.names = TRUE), fread, encoding = "UTF-8", colClasses = list(character = "note", numeric = "value")))
x[is.na(note), note := ""]; x[, printed := value]
# Santa Cruz de Tenerife, August 1945: the column, the year's births and the half-year percentage all need 893
x[year == 1945 & row == 38 & variable == "m08", `:=`(value = 893, note = "set from the row and column totals; printed 1893")]
# the printed names must be those of the row, whatever the order of the reading
k <- merge(unique(x[row <= 50, .(year, row, province)]), r[, .(row, key)], by = "row"); k[, p := gsub("[^a-z]", "", tolower(iconv(sub(" ?\\(.*", "", province), "UTF-8", "ASCII//TRANSLIT")))]
cat("names that differ from the row:\n"); print(k[p != key])
x[, province := NULL]; x <- merge(x, rbind(r[, .(row, province, province_code)], data.table(row = 51L, province = "Spain", province_code = "00")), by = "row")
bad <- x[!grepl("^pct", variable), .(gap = value[row == 51] - sum(value[row <= 50])), by = .(year, variable)][gap != 0]
cat("columns off:\n"); print(bad)
w <- dcast(x, year + row ~ variable, value.var = "value"); stopifnot(w[year <= 1940 | live_male + live_female == live_total, .N] == nrow(w))
setorder(x, year, row)
fwrite(x[, .(year, province, province_code, variable, value, printed, note)], paste0(out, "spain_ine_births_province_1933-1946.csv"))
cat(nrow(x), "rows, years", paste(unique(x$year), collapse = " "), "\n")
# sex ratio and year-to-year change, to show a wrong digit that the sums could not
w <- w[row <= 50]; w[, sr := live_male / live_female]; cat("sex ratio outside 0.98-1.18:\n"); print(w[sr < .98 | sr > 1.18, .(year, row, live_male, live_female, sr = round(sr, 3))])
print(x[row == 51 & variable %in% c("live_male", "live_female", "live_total"), dcast(.SD, year ~ variable, value.var = "value")])
