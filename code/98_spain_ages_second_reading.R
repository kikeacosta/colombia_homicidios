# Spain, deaths by province, sex and single age 15-44, 1933-1946: second,
# independent reading and final file.
#
# First reading: $SPAIN_DATA/work/spain_second/first_reading_age15-44_1933-1946.csv
#   (digit reader checked against printed column totals, agents for the
#   columns it did not close). It was committed as
#   data_input/reference/spain_ine_deaths_province_sex_age15-44_1933-1946_provisional.csv
#   up to commit 707c6ed and removed once this final file was written.
# Second reading: $SPAIN_DATA/work/spain_second/y<year>/second_<year>.csv, a
#   blind transcription of the same 60 columns per year from the page images
#   (code/spain_ocr/second_pages.R and second_reading_brief.md).
# Differences: written to work/spain_second/diffs_<year>.csv; each is looked
#   up on the image and the printed value written to
#   work/spain_second/y<year>/resolved_<year>.csv
#   (year, province_code, sex, age, deaths, read_by, note; read_by = first,
#   second or neither).
#
# When every year has a second reading and every difference is resolved, writes
#   data_input/reference/spain_ine_deaths_province_sex_age15-44_1933-1946.csv
#   data_input/reference/spain_ine_deaths_province_sex_age15-44_1933-1946_notes.md
suppressPackageStartupMessages(library(data.table))
base <- file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "work", "spain_second")
f1 <- file.path(base, "first_reading_age15-44_1933-1946.csv")
first <- fread(f1, encoding = "UTF-8", colClasses = list(character = c("province_code", "note")))
years <- sort(unique(first$year))

stats <- list(); res <- list(); badcols <- list(); unresolved <- 0L; missing <- integer()
for (y in years) {
  f2 <- file.path(base, sprintf("y%d/second_%d.csv", y, y))
  if (!file.exists(f2)) { missing <- c(missing, y); next }
  s <- fread(f2, encoding = "UTF-8", colClasses = list(character = "note"))
  s[is.na(note), note := ""]
  # the second reading's own check: provinces against its printed TOTALES
  cs <- merge(s[row <= 50, .(sum50 = sum(deaths)), by = .(age, sex)], s[row == 51, .(age, sex, printed = deaths)], by = c("age", "sex"))
  badcols[[length(badcols) + 1]] <- cs[sum50 != printed, .(year = y, age, sex, sum50, printed)]
  s <- s[row <= 50, .(year, province_code = sprintf("%02d", row), sex, age = as.integer(age), second = deaths, second_note = note)]
  x <- merge(first[year == y], s, by = c("year", "province_code", "sex", "age"), all = TRUE)
  d <- x[is.na(deaths) | is.na(second) | deaths != second]
  fwrite(d[, .(year, province, province_code, sex, age, pdf_page, first = deaths, second, first_how = how_verified, second_note)], file.path(base, sprintf("diffs_%d.csv", y)))
  fr <- file.path(base, sprintf("y%d/resolved_%d.csv", y, y))
  r <- if (file.exists(fr)) fread(fr, colClasses = list(character = c("province_code", "note"))) else data.table(year = integer(), province_code = character(), sex = character(), age = integer(), deaths = integer(), read_by = character(), note = character())
  d <- merge(d, r[, .(year, province_code, sex, age, resolved = deaths, read_by, res_note = note)], by = c("year", "province_code", "sex", "age"), all.x = TRUE)
  unresolved <- unresolved + d[is.na(resolved), .N]
  stats[[length(stats) + 1]] <- data.table(year = y, cells = nrow(x), second_cols_adding_up = sum(cs$sum50 == cs$printed), second_cols = nrow(cs),
    differ = nrow(d), first_right = d[read_by == "first", .N], second_right = d[read_by == "second", .N], neither = d[read_by == "neither", .N], unresolved = d[is.na(resolved), .N])
  x <- merge(x, d[, .(year, province_code, sex, age, resolved, read_by, res_note)], by = c("year", "province_code", "sex", "age"), all.x = TRUE)
  x[, how := fifelse(is.na(resolved), "two_readings_agree", "resolved_from_image")]
  x[, first_val := deaths][!is.na(resolved), deaths := resolved]
  res[[length(res) + 1]] <- x
}
stats <- rbindlist(stats); print(stats)
if (length(missing)) cat("no second reading yet:", missing, "\n")
cat("unresolved differences:", unresolved, "\n")
if (length(missing) || unresolved > 0) quit(save = "no")

out <- rbindlist(res, fill = TRUE)
# a first-reading note about the column total no longer holds once the cell is
# read again (1943 Murcia F32: "printed total 930 but ... sum to 939")
out[how == "resolved_from_image" & grepl("printed total", note), note := ""]
out[how == "resolved_from_image", note := trimws(sprintf("%s readings differed (first %s, second %s); read again on the image (%s right)%s", fifelse(is.na(note) | note == "", "", paste0(note, ";")), first_val, second, read_by, fifelse(is.na(res_note) | res_note == "", "", paste0(": ", res_note))))]
out[, how_verified := fifelse(how == "two_readings_agree", paste0(how_verified, "+second_reading"), "resolved_from_image")]
out <- out[, .(year, province, province_code, sex, age, deaths, pdf_page, how_verified, note)]
# Cells whose printed value, read twice, disagrees with both its column total
# and its row total (all ages, spain_ine_deaths_province_sex_age_1933-1946.csv),
# and both totals imply the same value: the implied value is kept (decided
# 2026-12-18), as in the all-ages file.
set_by_totals <- fread("year,province_code,sex,age,printed,implied
1935,50,male,16,13,12
1935,49,female,21,12,14
1937,06,female,24,37,34
1946,48,male,22,25,28
1946,47,male,25,16,12", colClasses = list(character = "province_code"))
for (i in seq_len(nrow(set_by_totals))) {
  s <- set_by_totals[i]
  k <- out[, which(year == s$year & province_code == s$province_code & sex == s$sex & age == s$age)]
  stopifnot(length(k) == 1L, out$deaths[k] == s$printed)
  set(out, k, c("deaths", "how_verified", "note"),
      list(s$implied, "column_and_row_total", sprintf("read %d twice; set by the column and row totals", s$printed)))
}
# Cells both readings got wrong, found by the row check of the all-ages file and
# read again on the image: 1938 Cordoba F34 is 20 (a damaged old-style 0, at
# x-height; the 6 rises above it), and its column and row then add up.
k <- out[, which(year == 1938L & province_code == "14" & sex == "female" & age == 34L)]
stopifnot(length(k) == 1L, out$deaths[k] == 26L)
set(out, k, c("deaths", "how_verified", "note"), list(20L, "resolved_from_image", "both readings gave 26; the all-ages row check led back to the image: 20, a damaged 0; its column and row add up with it"))
setorder(out, year, province_code, sex, age)
f <- "data_input/reference/spain_ine_deaths_province_sex_age15-44_1933-1946.csv"
fwrite(out, f)
tot <- stats[, .(cells = sum(cells), differ = sum(differ), first_right = sum(first_right), second_right = sum(second_right), neither = sum(neither))]
nl <- c("# Spain: deaths by province, sex and single year of age 15-44, 1933-1946", "",
  sprintf("Data: `%s`, one line per year, province, sex and age. Built by `code/98_spain_ages_second_reading.R`.", basename(f)), "",
  "Source: INE, *Movimiento natural de la población de España*, yearly volumes, table \"Defunciones clasificadas por edades y provincias\". Deaths by year of registration, by province of registration.", "",
  "Two independent readings. The first was made by a digit reader checked column by column against the printed totals for Spain, with the columns it could not close transcribed from the page images. The second was a blind transcription of all the cells from the page images, also checked against the printed totals. Every cell where the two readings differ was looked up again on the image.", "",
  sprintf("Cells: %d. The readings differed in %d (%.2f %%): the first reading was right in %d, the second in %d, neither in %d. The error rate of the first reading, before this check, was therefore %.2f %%.",
          tot$cells, tot$differ, 100 * tot$differ / tot$cells, tot$first_right, tot$second_right, tot$neither, 100 * (tot$second_right + tot$neither) / tot$cells), "",
  "`how_verified`: the first reading's check (`column_total`, `column_total_repaired`, `agent`) followed by `+second_reading` where the two readings agree; `resolved_from_image` where they differed and the cell was read again; `column_and_row_total` (see below).", "",
  "## Cells set by the totals (`column_and_row_total`)", "",
  "In these cells the printed value, read twice, disagrees with both its column total for Spain and its row total for the province (all ages, `spain_ine_deaths_province_sex_age_1933-1946.csv`), and both totals imply the same other value. The file holds the implied value; the note gives the printed one. Their columns are in the list below and add up once the cell is set.", "",
  "| year | province | sex | age | printed | implied |", "|---|---|---|---|---|---|",
  set_by_totals[, sprintf("| %d | %s | %s | %d | %d | %d |", year, out[set_by_totals, on = .(year, province_code, sex, age), province], sex, age, printed, implied)], "",
  "## By year", "", "| year | cells | second reading: columns adding up | differ | first right | second right | neither |", "|---|---|---|---|---|---|---|",
  stats[, sprintf("| %d | %d | %d of %d | %d | %d | %d | %d |", year, cells, second_cols_adding_up, second_cols, differ, first_right, second_right, neither)], "",
  "## Columns whose printed total disagrees with its cells", "",
  "In these columns the 50 provinces, as printed and read twice, do not add up to the printed total for Spain; the cells are kept as printed, except those set by the totals above and 1938 Córdoba, age 34, female, which both readings gave as 26 and is 20 on the image (its column then adds up). In 1946, age 22, female, the provinces from Álava to Jaén (rows 1-23) do not fit their row totals either (gaps from -50 to +20, -13 in all): that half of the column seems misprinted, and it is kept as printed.", "",
  if (nrow(bc <- rbindlist(badcols))) bc[order(year, age, sex), sprintf("- %d, age %d, %s: cells sum to %d, printed total %d", year, age, sex, sum50, printed)] else "- none")
writeLines(nl, sub("\\.csv$", "_notes.md", f), useBytes = TRUE)
cat("wrote", f, nrow(out), "lines\n")
