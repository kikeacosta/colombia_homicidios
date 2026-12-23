# Transcribing births by province (INE volumes 1933-1946)

Folder: `C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/work/spain_births/`, page images
`b<year>_p<page>_left.png` / `_right.png` (280 dpi). Check the year and the table title in the heading.
Rows: the 50 provinces in the printed order (row 1 Alava to 50 Zaragoza) and TOTALES (row 51).

- 1933-1940, table I (a double page, 19 columns). Variables: `deliveries_single`, `deliveries_double`,
  `deliveries_multiple`, `deliveries_total`; `live_male`, `live_female`, `live_total` (nacidos vivos);
  `stillborn_male|female|total` (nacidos muertos; the male column is the last of the left page),
  `at_birth_male|female|total` (muertos al nacer), `before24h_male|female|total` (muertos antes de las 24 horas),
  `abortos_male|female|total` (total de abortos).
- 1941-1946, page 11, table III: `live_total`, `live_male`, `live_female` (the total comes first), `illegitimate_male`,
  `illegitimate_female`, `foundling_male`, `foundling_female`. Pages 13 and 14, tables V(1) and V(2): `m01` ... `m12`
  (live births by month) and `pct_h1`, `pct_h2` (the printed percentage of each half year, decimal point). Take the month
  names from the heads: a page may hold other than six months.

## What to write

`births_<year>.csv`, one line per cell: `year,row,province,variable,value,note`. Every cell gets a line, zeros too.
"»", "—" = 0. Province as printed. Marks such as (*) are footnotes, not figures.

## How to read

Read crops of about 17 rows by 5-6 columns, enlarged (R 4.5.2 with magick, `C:/Program Files/R/R-4.5.2/bin/Rscript.exe`,
code in a script file). The right page has no province names: count the rows from both ends. Pages are slightly tilted.
Old-style figures (1933, 1938-1946): 3, 4, 5, 7, 9 go below the line, 6 and 8 rise above it; 1 looks like a small I.
Type each page as a matrix of 51 rows and let a script turn it into lines. Be economical: one reading of each crop, then
go back only where a check fails.

## Checks, with a script, before the file counts as done

1. Every column: the 50 provinces add up to TOTALES (not the percentages).
2. Every row, 1933-1940: single + double + multiple = total deliveries; male + female = total in each group; stillborn +
   at_birth + before24h = abortos, by sex. 1941-1946: male + female = live_total; the 12 months = live_total; the
   half-year percentages agree with the months (within 0.02).

A failing row and a failing column cross at the wrong cell: look at it again. If the print itself does not add up after two
careful readings, keep what is printed and note `print disagrees: ...` in that cell. Never change a value only to make a
sum close. Quote notes that contain commas. Save each year as soon as it is checked.

Write only your own files in that folder, and temporary images in
`C:/Users/kikep/AppData/Local/Temp/claude/s/497837881734/scratchpad/births_<your group>`. Do not run git. Final report,
under 120 words: years done, rows and columns that fail and why.
