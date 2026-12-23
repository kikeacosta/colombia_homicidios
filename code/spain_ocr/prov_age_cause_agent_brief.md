# Transcribing deaths by province, sex and age group for one cause (table XXIII)

Folder: `C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/work/spain_prov_age_cause/y<year>/`.
Each table is one double page, given as `c<cause>_left.png` and `c<cause>_right.png` (280 dpi; the halves overlap a
little). The heading on the right half names the cause and its number ("Rúbrica núm. 41"): **check that it is the one
you were asked for, and stop on that table if it is not.** Source volume:
`C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/ine_historia_<year>.pdf`.

Rows: the 50 provinces in the printed order (alphabetical, Alava to Zaragoza; row 1 to 50) and TOTALES (row 51).
Columns: men and women (Var., Hem.) for each age group (under 1, 1-4, 5-9, ..., 65-69, 70 and over; 1933 may end in
another open group: use the printed heads), age not stated (No consta), and TOTAL men, women and both.

## What to write

`c<cause>_<year>.csv`, one line per cell: `year,cause,row,province,age_group,sex,deaths,note`

- `age_group`: `<1`, `1-4`, `5-9`, ..., `65-69`, `70+` (as printed), `unknown`, `total`; `sex`: `male`, `female`, and
  `both` for the last column. Every cell gets a line, zeros too. "»", "—", "." = 0. Thousands use a dot.
- `province` as printed, `row` 1 to 51. The printed labels at the foot of the list are sometimes jumbled or half a line
  off (Teruel, Toledo, Valencia, Valladolid): count the rows of figures, there are 50, and go by their order.

## How to read

Make crops of about 17 rows by 8 columns with the province names or a neighbouring column in view, enlarged
(R 4.5.2 with magick, `C:/Program Files/R/R-4.5.2/bin/Rscript.exe`, code in a script file). The right half has no
province names: number the rows by counting every line, marks of zero included, from both ends. Pages are slightly tilted.
Old-style figures (1933 and 1938-1940): 3, 4, 5, 7, 9 go below the line, 6 and 8 rise above it.
It is easiest to type each half as a matrix of 51 rows, and let a script turn it into lines.

## Checks, with a script, before the file counts as done

1. Every column: the 50 provinces add up to TOTALES.
2. Every province and the TOTALES row: ages + unknown = total, for men and for women; men + women = both.

A failing row and a failing column cross at the wrong cell: look at it again on the image. A pair of cells swapped
between neighbouring rows shows as two rows failing by opposite amounts. If the print itself does not add up after two
careful readings, keep what is printed and note `print disagrees: ...` in that cell. Never change a value only to make a
sum close. Quote notes that contain commas. Save each table as soon as it is checked.

Write only your own files in those folders, and temporary images in
`C:/Users/kikep/AppData/Local/Temp/claude/s/497837881734/scratchpad/pac_<your group>`. Do not run git. Final report, under
150 words: tables done, rows and columns that fail and why.

## Pace

Read the whole page images first (they are usually legible) and make crops only for illegible parts or where a check fails.
In 1933 the open age group is `60+` and the table has the number XXVII. Do the years in the order given.
