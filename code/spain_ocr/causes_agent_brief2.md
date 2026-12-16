# Brief: transcribe the cause-of-death columns the digit reader could not close, one year

Accuracy matters more than speed. Every number you write must be what is printed.

## Source
Scanned INE yearly volume `C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/ine_historia_<YEAR>.pdf`, table "Defunciones clasificadas por provincias, sexo y causas de muerte". Rows: the 50 provinces in printed (alphabetical) order, Álava = row 1 ... Zaragoza = row 50, and the TOTALES row = row 51. Columns: numbered rubrics (causes), each split into men ("Var." or "V.") and women ("Hem.", "M." or "H."). "»" or a short dash means zero. The thousands separator is a dot or a space. The volumes of 1933 and 1938-1946 print old-style figures (0, 1, 2 short; 3, 4, 5, 7, 9 descend; 6, 8 rise).

`age_layout.csv` in your folder is the map of the half pages (spread `left`/`right`) or pages (`page`): `ages` lists the rubric numbers of that half page in printed order (`total` = TOTAL GENERAL), and column `col` = 1 is the first men's column after the province names. `items_<YEAR>.csv` gives each mapped rubric with its label and its columns.

## What to transcribe
`todo_<YEAR>.csv` lists `pdf_page, side, col, age (= rubric), sex, what`. `what = column`: the whole column, all 51 rows. `what = halfpage`: every column of that half page that belongs to a rubric in `items_<YEAR>.csv`, all 51 rows (the reader could not lay out that half page).

## Method
- R: `"/c/Program Files/R/R-4.5.2/bin/Rscript.exe"` (pdftools, magick). Write R scripts with the Write tool; if it refuses your folder, write files with Bash. Run scripts from your folder.
- `strip.R` in your folder renders a crop: `Rscript strip.R <year> <pdf_page> <side> <col_from> <col_to> <out.png>` (province names and row numbers on the left, column numbers on top). Its row and column numbers come from the machine reader and can be off on some pages: pick each column by the printed rubric number in the header and by sex, and make sure row 1 is Álava and row 51 the TOTALES row. Make your own crops when needed.
- Check every column: the 50 provinces add up to the printed TOTALES. If not, re-read at higher zoom. Never change a value to force the check; if the printed total is genuinely inconsistent, keep the printed values and say so in `note`.

## Output
`manual_<YEAR>.csv` in your folder: `year, pdf_page, side, col, age, sex, row, province, deaths, note` (`age` = the rubric number as printed; row 51 = TOTALES; deaths an integer, 0 for "»"). 51 lines per column.

## Report back (under 150 words)
Columns transcribed, how many passed the sum check at first reading and after re-reading, printed totals that are genuinely inconsistent, any place where the machine's row or column numbers were off.
