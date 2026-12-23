# Spain: deaths by province, sex and age (all ages), 1933-1946

Data: `spain_ine_deaths_province_sex_age_1933-1946.csv`, one line per year, province, sex and age. Built by `code/spain_ocr/extract_ages_all.R` from the assembled readings in `data_input/spain_mortality/work/spain_ages/run_all/` of the main checkout (not versioned).

Source: INE, *Movimiento natural de la población de España*, yearly volumes, table "Defunciones clasificadas por edades y provincias". Deaths by year of registration, by province of registration. 50 provinces, men and women.

`age`: single years 0 to 110 (1933-1940) or 0 to 104 (1941-1946); the open ages as printed (`>110`; in 1941-1946 `105-109`, `110-114`, `115-119`); `unk` = "no consta la edad". Ages with no deaths are printed "»" and stored as 0.

## How it was read

1. A digit reader read every cell and checked each column (one age and sex) against its printed total for Spain (`code/spain_ocr/`).
2. The columns that did not add up, and the last half page of each year (the oldest ages, "no consta" and the totals), were transcribed from the page images by agents; every column checked against its printed total.
3. Row check: each province and sex, summed over all ages and "no consta", against the deaths in `spain_ine_deaths_province_sex_1926-1946.csv`. Rows that did not add up were read again on the image. This found errors the column check cannot see: pairs that cancel within a column, whole columns placed one row or one column off (1934 p.36, 1937 p.36, 1944 p.59, 1946 p.58 and p.76), and columns whose printed total the machine had also misread. `row_check` marks these cells.
4. Ages 15-44 equal `spain_ine_deaths_province_sex_age15-44_1933-1946.csv`, read twice, in every cell.
5. The 43 causes of table XXIII add up to these deaths by province, sex and age group, 1933-1940, in all 13,400 cells. This found three misreadings no total could show, because the machine had also misread the column totals: Barcelona women 1938, age 51 (125, read 325) and age 69 (302, read 102), and Madrid men 1939, age 69 (257, read 251); corrected on the image on 2026-12-23. In 1941-1946 there is no such check.
6. The provinces, added up, equal the national deaths by sex and single age in the input data of the Human Mortality Database (`code/104_spain_hmd_check.R`) in 2,849 of 2,856 cells of 1933-1946. In the other seven HMD follows a misprinted column total: 1934 women 11 and 13, 1936 men 36 and 38, 1938 women 60 and 61 (see below), and 1946 women 22. HMD took its numbers from the same volumes, so this checks the reading, not the registration.

## Checks

| year | cells | columns adding up to the printed total | province x sex rows adding up to the summary table |
|---|---|---|---|
| 1933 | 11300 | 228 of 228 | 100 of 100 |
| 1934 | 11300 | 226 of 228 | 100 of 100 |
| 1935 | 11300 | 228 of 228 | 100 of 100 |
| 1936 | 11300 | 226 of 228 | 100 of 100 |
| 1937 | 11300 | 227 of 228 | 100 of 100 |
| 1938 | 11300 | 226 of 228 | 100 of 100 |
| 1939 | 11300 | 228 of 228 | 100 of 100 |
| 1940 | 11300 | 228 of 228 | 100 of 100 |
| 1941 | 10900 | 220 of 220 | 100 of 100 |
| 1942 | 10900 | 220 of 220 | 100 of 100 |
| 1943 | 10900 | 220 of 220 | 100 of 100 |
| 1944 | 10900 | 220 of 220 | 100 of 100 |
| 1945 | 10900 | 219 of 220 | 100 of 100 |
| 1946 | 10900 | 219 of 220 | 78 of 100 |

Columns that do not add up while all their rows do, so the printed total is wrong, not the cells (cells / printed total): 1934 women 11 (516 / 506) and 13 (555 / 565); 1936 men 36 (1892 / 2892) and 38 (1788 / 788); 1937 women 9 (695 / 595); 1938 women 60 (3834 / 2834) and 61 (1610 / 2610); 1945 women 44 (882 / 832).

Rows that do not add up:
- 1946, women, 22 of the 23 provinces from Álava to Jaén: gaps from -50 to +20 that add up to -13, the excess of the column of women aged 22 (cells 981, printed total 968). Both readings agree with the print, so the upper half of that column seems misprinted. Kept as printed: do not use 1946, women, age 22 by province for these provinces.

`how_verified`: `column_total` (machine reading, its column adds up), `column_total_repaired` (machine reading after a one-digit repair), `agent` (transcribed from the image), `row_check` (found by the row check and read again on the image), `column_and_row_total` (see below); `+second_reading` where the cell, at ages 15-44, equals the double-read file.

## Cells set by the totals (`column_and_row_total`)

In these cells the printed value disagrees with both its column total and its row total, and both imply the same other value. The file holds the implied value and the note gives the printed one (decided on 2026-12-18). Those at ages 15-44 are set in the same way in the 15-44 file (`code/98_spain_ages_second_reading.R`).

| year | province | sex | age | printed | implied |
|---|---|---|---|---|---|
| 1935 | Zaragoza | men | 16 | 13 | 12 |
| 1935 | Zamora | women | 21 | 12 | 14 |
| 1937 | Badajoz | women | 24 | 37 | 34 |
| 1940 | Zaragoza | men | 0 | 522 | 622 |
| 1943 | Lugo | women | 89 | 20 | 21 |
| 1944 | Almería | women | 110-114 | 1 | 0 |
| 1945 | Burgos | women | 47 | 4 | 11 |
| 1946 | Vizcaya | men | 22 | 25 | 28 |
| 1946 | Valladolid | men | 25 | 16 | 12 |

## Values read with low confidence

A few printed digits are faint, cut or blotted; where the sums leave one possible value, that value was taken and the note says so. 1934: Burgos women 77. 1936: Jaén (637) and Oviedo (111) women 1, whose last digit is missing in the print; Teruel women 0, Valladolid women 82, Vizcaya women 81, Zamora women 89; Tarragona (43) and Zaragoza (55) women 79, whose last digit could be 3 or 5 (only this pair makes their rows add up). 1937: women 3, on the fold. 1938: Álava women 58, Granada women 81, Santander women 98 (3 or 5). 1940: Teruel women "no consta". 1935: Zaragoza men 16, Barcelona men 62. 1942: Barcelona women 67, Albacete men 69, Baleares women total.
