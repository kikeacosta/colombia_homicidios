# Brief: find the misread cells in the rows that do not add up, deaths by age, province and sex, Spain, one year

Accuracy matters more than speed. Every number you write must be what is printed.

## Why
Every column of the age table of your year adds up to its printed total for Spain, but some rows (one province and one sex, summed over all ages and "no consta") do not equal the deaths of that province and sex in the summary table. Errors of this kind are usually one misread digit in two cells of the same column that cancel in the column sum (for example 7 read as 1 in one province and 1 read as 7 in another), or a cell read under the neighbouring province. The gaps look like 1, 10, 100, or a digit difference (6, 3, 5).

## Inputs (in your folder)
- `rowcheck_<YEAR>.csv`: every province x sex; the rows with `row_ok = FALSE` are yours. `gap = ref_total - sum_ages`: positive means the cells read sum too low.
- `ages_<YEAR>.csv`: one line per cell: `pdf_page, side, col, row, age, sex, deaths, status`. `status`: `adds_up` / `repaired` = read by a machine (most likely wrong); `manual` = transcribed by an agent (less likely, but possible).
- `age_layout.csv`, `strip.R` and the `cells_*.rds` files, as in the transcription brief: `Rscript strip.R <year> <pdf_page> <side> <col_from> <col_to> <out.png>` renders the province names plus those columns at 300 dpi. Its row labels can be off by a row or two on some pages: count the provinces yourself.
- Source PDF: `C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/ine_historia_<YEAR>.pdf`.

## Method
- R: `"/c/Program Files/R/R-4.5.2/bin/Rscript.exe"`. Write R scripts with the Write tool; run them from your folder.
- Start with pairs: rows of the same sex whose gaps cancel (e.g. +100 and -100, or five rows at +1 and one at -5) usually share the misread column. Read those rows side by side, page by page, comparing every cell with `ages_<YEAR>.csv`. Machine cells first.
- A correction must keep its column adding up: if you change a cell, find the other cell(s) of the same column that compensate, and change them only if the image shows it.
- Never alter a value to force a check. If a row cannot be closed and every cell is read as printed, say so: the printed row or the summary table may itself be wrong.

## Output
`corrections_<YEAR>.csv` in your folder: `year, pdf_page, side, col, row, age, sex, old, new, note`. One line per cell you change, with what you saw in `note`. Then a check: after applying the corrections, which rows add up and whether every changed column still adds up.

## Report back (short)
Rows closed, cells corrected (machine or manual), rows still open and why.

## Columns under the wrong provinces
`misaligned_<YEAR>.csv` (may be empty) lists machine columns that add up to their printed total but whose values look shifted by one row against the provinces (the reader's grid lost or gained a row on that page). Transcribe each of these columns again in full, all 50 provinces plus TOTALES, counting the provinces yourself, and write every cell that differs as a correction. Do this first: it usually closes many rows at once.
