# Brief: resolve the cells where two readings of the age table differ

Two independent readings of the INE table "Defunciones clasificadas por edades y provincias" (deaths by province, sex and single age 15-44) disagree on a few cells. Look each one up on the page image and write what is printed.

## Input
`C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/work/spain_second/diffs_<YEAR>.csv`: `year, province, province_code, sex, age, pdf_page, first, second, ...` (province_code 01-50 = row in printed order, Álava = 1 ... Zaragoza = 50; sex male = "Var.", female = "Hem.").
Page images: `.../spain_second/y<YEAR>/p<pdf_page>.png` (300 dpi); `layout_<YEAR>.csv` there says which ages are on each half page. You may render the PDF (`.../spain_mortality/ine_historia_<YEAR>.pdf`) at higher dpi.
The volumes of 1933 and 1938-1946 print old-style figures (3/5, 4/8, 7/9 easy to confuse).

## Method
- R: `"/c/Program Files/R/R-4.5.2/bin/Rscript.exe"` (magick, pdftools). Write scripts in `.../spain_second/resolve/` and run them there.
- For each cell, crop the column by the age printed in its header and the sex, with the province names, and zoom on the row (check the row by counting from Álava and by the name). Read the printed figure. Also read the printed TOTALES of the column and say whether the 50 provinces, with your value, add up to it.
- The two readings are hints only: write what the print shows, which may be neither.
- Never change a cell to make the column match its printed TOTALES. If the cells as printed do not add up to the printed total, keep each cell as printed and treat the total as the misprint (say so in `note`).

## Output
`.../spain_second/y<YEAR>/resolved_<YEAR>.csv` per year: `year, province_code, sex, age, deaths, read_by, note` (`read_by` = first, second or neither: which reading matches the print; `note`: anything uncertain, and for a column whose printed total disagrees with its cells, "printed total X, cells sum to Y").

## Report back (under 100 words)
Cells resolved per year, how many each reading had right, and any column whose printed total is inconsistent.
