# Brief: second, independent reading of deaths by age 15-44, province and sex, Spain, one year

Accuracy matters more than speed. Every number you write must be what is printed. This is a blind second reading: do not look for or open any earlier transcription of this table (anything outside your folder).

## Source
Your folder holds 300-dpi images `p<page>.png` of the scanned INE yearly volume (`C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/ine_historia_<YEAR>.pdf`, which you may render again at higher dpi), table "Defunciones clasificadas por edades y provincias".
- Rows: the 50 provinces in printed (alphabetical) order, Álava = row 1 ... Zaragoza = row 50, then the TOTALES row = row 51.
- Columns: single years of age, each split into "Var." (men) and "Hem." (women).
- "»" (or a short dash) means zero. The thousands separator is a dot or a space.
- The volumes of 1933 and 1938-1946 print old-style figures (0, 1, 2 short; 3, 4, 5, 7, 9 descend; 6, 8 rise): 3/5, 4/8 and 7/9 are easy to confuse, read carefully.

`layout_<YEAR>.csv` lists the half pages (`left` / `right` of a double page) or pages (`page`) that hold ages 15-44, with the ages printed on each (`a:b` = single ages a to b). Find each age by the age printed in the column header, not by position alone.

## What to transcribe
Every age from 15 to 44, men and women: 60 columns, 51 rows each (50 provinces and TOTALES). Skip the other ages on those pages.

## Method
- R: `"/c/Program Files/R/R-4.5.2/bin/Rscript.exe"` (magick, pdftools). Write R scripts with the Write tool, or with Bash if the Write tool refuses the folder, and run them from your folder. Crop the images (for example two or three columns plus the province names, top and bottom halves) and read the crops with the Read tool.
- Read each column top to bottom. Check that the 50 provinces add up to the printed TOTALES. If not, re-read at higher zoom (crop a few rows only) until you find the misread cell. Never alter a value to force the check; if the printed total is genuinely inconsistent with the printed cells, keep the printed values and say so in `note` on the TOTALES line.
- Make sure row 1 is Álava and row 50 Zaragoza in every crop: a column read one row off still adds up.
- Write each column to the output as soon as it is checked.

## Output
`second_<YEAR>.csv` in your folder with columns `year, pdf_page, side, age, sex, row, province, deaths, note` (sex = male / female; row 51 = TOTALES; deaths an integer, 0 for "»"). One line per cell, 51 per column, 3,060 lines in all.

## Report back (under 120 words)
Columns transcribed, how many passed the sum check at first reading and after re-reading, the columns whose printed total is inconsistent, anything odd in the scan.
