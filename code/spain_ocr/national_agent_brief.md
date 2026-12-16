# Transcribing the national table of deaths by cause, sex and age group

Your folder holds 300-dpi images `p<page>.png` of the INE volume of one year. The table is
"Defunciones clasificadas por causas de muerte, según la Nomenclatura internacional
abreviada, y por grupos de edades" (table XXI; XXIV in 1933) in 1933-1940, or
"Defunciones por causas (Nomenclatura abreviada) y edades. Resumen de la Nación"
(table XLII) in 1941-1946. One row per cause (about 43-44 causes) plus the TOTAL(ES)
row; columns are age groups, each split into men (Var./V.) and women (Hem./M.).
The table runs over several pages; some images hold two printed pages. Images listed
in the folder may include a page that is not part of this table: skip it.

## What to write

`national_<year>.csv`, one line per cell, columns:
`year, pdf_page, cause_no, cause_label, age_group, sex, deaths, note`

- `cause_no` as printed (1, 2, ...); `cause_no = total` for the TOTAL row.
- `cause_label` as printed, without the list numbers in brackets; keep accents.
- `age_group` exactly as the header prints it, normalised to `<1m`, `1-2m`, `3-5m`, `6-11m`,
  `<1`, `1-4`, `5-9`, `15-19`, ..., `80+`, `unknown`, `total` (if there is an all-ages
  column). Use the printed bounds; write in the note if a header is unclear.
- `sex` = `male` or `female` (also `total` if the table prints a both-sexes column).
- `deaths`: integer; a dot or dash in the cell ("»", "—", ".") is 0.
- Also write `labels_<year>.csv`: `cause_no, cause_label, list_numbers` (the numbers of
  the detailed list printed in brackets after the label, if any).

## How to check

1. Each column (one age group and sex): the causes must add up to the printed TOTAL
   row. If not, re-read the column; if it still does not add up after two careful
   re-readings, keep what is printed and put `printed total disagrees: sum X vs printed Y`
   in the note of the TOTAL cell.
2. If the table prints an all-ages column, each cause row must add up to it; same rule.
3. The all-ages, all-causes total by sex must equal the national deaths by sex of
   `C:/Users/kikep/gits/colombia_homicidios/.claude/worktrees/spain-mortality-2d8c03/data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv`
   (sum of the provinces of that year and sex). Report the difference if any.

Never change a value to force a total. Crop and zoom the images (R magick:
`C:/Program Files/R/R-4.5.2/bin/Rscript.exe`) to read small digits; numbers above 999
use a dot or a space as thousands separator. Old-style figures (1933, 1938-1946):
3, 4, 5, 7, 9 descend below the line, 6 and 8 rise above it; do not mistake them.
Append each finished column to the CSV as soon as it is checked, so nothing is lost if
you are stopped. Write files with Bash if the Write tool refuses the folder. Work only in
your folder.
