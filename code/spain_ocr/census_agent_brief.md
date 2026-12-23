# Transcribing the census population by single year of age and sex, by province

Images: `C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/work/spain_census/<census>/<province>/p<page>.png`
(250 dpi; INE archive). `<census>` is 1930 or 1940. You are given a list of provinces.

**Use only the table of the whole province** ("RESUMEN DE LA PROVINCIA" or "PROVINCIA DE ..."), not
the one of the capital ("(CAPITAL)"), which often comes first in the same file. The table runs over two
or more pages; the first page may be only a title. Population present on census day (de hecho).

## What to write

One file per province, `<census>/<province>/pop_<census>_<province>.csv`, columns:
`census,province,age,male,female,both,note` (1930) or
`census,province,age,male,m_single,m_married,m_widowed,female,f_single,f_married,f_widowed,note` (1940).

- One row per printed age: `0` for under 1 year, `1`, `2`, ... up to the last age with anybody in it, then
  `over` for the open group at the end ("De más años", "100 y más", ...; put its printed name in the note),
  `unknown` for "No consta la edad", and `total` for the printed totals. Ages above the last person need no
  row. If the table prints an age group instead of single years, use the printed bounds (`85-89`).
- 1930: `male` and `female` are the two TOTAL columns, `both` is TOTAL GENERAL.
- 1940: `male` and `female` are the Total columns; S, C, V are single, married, widowed. On the women's half
  the columns run the other way (V, C, S, Total). If the table has a "no consta" column, add it as
  `m_unknown`, `f_unknown`.
- Integers without separators; "»", "—", "." or blank = 0. Quote notes that contain commas.
- A digit that cannot be read: work it out from the checks and say so in the note.

## How to read

Crop the page into bands of about 25 rows, with the header or age labels in view, and look at them enlarged
(R 4.5.2 with magick, `C:/Program Files/R/R-4.5.2/bin/Rscript.exe`; put the code in a script file). The pages
are often slightly tilted: follow each line with the age label, and do not let a value slip one row. Old-style
figures: 3, 4, 5, 7, 9 go below the line, 6 and 8 rise above it. Thousands use a dot.

## Checks, run with a script, for every province

1. Every row: 1930 `male + female = both`; 1940 `single + married + widowed (+ unknown) = total`, for each sex.
2. Every column: ages + over + unknown = printed total.

Look again at the image for every row or column that fails. If the print itself does not add up after two
careful readings, keep what is printed and write in the note `print disagrees: ...`. Never change a value only
to make a sum close. Save each province as soon as it is checked.

Write only in the folders of your provinces, and temporary images in
`C:/Users/kikep/AppData/Local/Temp/claude/s/497837881734/scratchpad/census_<your group>`. Do not run git and do not
touch any other file. Final report, under 150 words: provinces done, checks that fail and why, anything unusual
(a missing page, ages printed in groups).
