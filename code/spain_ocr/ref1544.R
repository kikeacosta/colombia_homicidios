# Compares run_all/y<year>/ages_<year>.csv with the published, double-read 15-44 file, and writes
# extra_<year>.csv (corrections format) with the reference value for every differing cell
library(data.table)
ref <- fread("C:/Users/kikep/gits/colombia_homicidios/data_input/reference/spain_ine_deaths_province_sex_age15-44_1933-1946.csv", colClasses = list(character = "province_code"))
for (y in as.integer(commandArgs(TRUE))) {
  x <- fread(sprintf("y%d/ages_%d.csv", y, y), colClasses = list(character = c("age", "province_code", "note")))
  x <- x[row <= 50 & age %in% as.character(15:44)][, age := as.integer(age)]
  m <- merge(x, ref[year == y, .(province_code, sex, age, ref = deaths)], by = c("province_code", "sex", "age"))
  d <- m[deaths != ref]
  cat(y, "| cells compared", nrow(m), "| differ", nrow(d), "| by status:", paste(names(table(d$status)), table(d$status), collapse = ", "), "\n")
  fwrite(d[, .(year = y, pdf_page, side, col, row, age, sex, old = deaths, new = ref, note = "value of the published double-read 15-44 file")], sprintf("extra_%d.csv", y))
}
