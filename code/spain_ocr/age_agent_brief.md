# Brief: transcribe the columns the digit reader could not close, deaths by age, province and sex, Spain, one year

Accuracy matters more than speed. Every number you write must be what is printed.

## Source
Scanned INE yearly volume `C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/ine_historia_<YEAR>.pdf`, table "Defunciones clasificadas por edades y provincias". Rows: the 50 provinces in printed (alphabetical) order, Álava = row 1 ... Zaragoza = row 50, and the TOTALES row = row 51. Columns: single years of age, each split into "Var." (men, odd column) and "Hem." (women, even column). "»" (or a short dash) means zero. The thousands separator is a dot or a space. The volumes of 1933 and 1938-1946 print old-style figures (0, 1, 2 short; 3, 4, 5, 7, 9 descend; 6, 8 rise), so read carefully.

The layout of your year, one line per half page (spread `left` / `right`) or page (`page`), is in `age_layout.csv` in your folder: `ages` lists the ages of the half page in order (`a:b` = single ages a to b; `unk` = "no consta la edad"; `total` = the TOTALES column; `>110` = "más de 110 años"), and column `col` = 1 is the first "Var." column from the left.

## What to transcribe
`todo_<YEAR>.csv` in your folder lists what to transcribe: `pdf_page, side, col, age, sex, what`.
- `what = column`: the whole column, all 51 rows (50 provinces and TOTALES). The machine reading of this column does not add up to the printed total.
- `what = halfpage`: every column of that half page, all 51 rows.

## Method
- R: `"/c/Program Files/R/R-4.5.2/bin/Rscript.exe"` (pdftools, magick). Write R scripts with the Write tool (bash heredocs mangle backslashes) and run them with Bash. Work only in your folder.
- `strip.R` in your folder renders a crop: `Rscript strip.R <year> <pdf_page> <side> <col_from> <col_to> <out.png>` writes the province names plus those columns at 300 dpi, top and bottom halves stacked (if the crop misses the column, widen it with the optional args `<extra_left_px> <extra_right_px>`). Read the image with the Read tool. You may also render your own crops.
- Read each column top to bottom. Check: the sum of the 50 provinces equals the printed TOTALES value. If not, re-read at higher zoom (crop a few rows only). Never alter a value to force the check; if the printed total is genuinely inconsistent with the printed cells, keep the printed values and say so in `note`.
- For a `halfpage`, the same check per column. In the `total` column, men and women by province must also equal `ref_totals_<YEAR>.csv` (in your folder); report differences, do not change values.

## Output
- `manual_<YEAR>.csv` in your folder with columns `year, pdf_page, side, col, age, sex, row, province, deaths, note` (row 51 = TOTALES; deaths an integer, 0 for "»"). One line per cell, 51 per column.
- Your scripts, in your folder. Do not modify anything outside it.

## Report back (short)
Columns transcribed, how many passed the sum check at first reading and after re-reading, the columns where the printed total itself is inconsistent, and anything odd in the scan.
