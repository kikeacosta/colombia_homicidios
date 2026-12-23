# Spain: deaths by province, sex and single year of age 15-44, 1933-1946

Data: `spain_ine_deaths_province_sex_age15-44_1933-1946.csv`, one line per year, province, sex and age. Built by `code/98_spain_ages_second_reading.R`.

Source: INE, *Movimiento natural de la población de España*, yearly volumes, table "Defunciones clasificadas por edades y provincias". Deaths by year of registration, by province of registration.

Two independent readings. The first was made by a digit reader checked column by column against the printed totals for Spain, with the columns it could not close transcribed from the page images. The second was a blind transcription of all the cells from the page images, also checked against the printed totals. Every cell where the two readings differ was looked up again on the image.

Cells: 42000. The readings differed in 19 (0.05 %): the first reading was right in 0, the second in 19, neither in 0. The error rate of the first reading, before this check, was therefore 0.05 %.

`how_verified`: the first reading's check (`column_total`, `column_total_repaired`, `agent`) followed by `+second_reading` where the two readings agree; `resolved_from_image` where they differed and the cell was read again; `column_and_row_total` (see below).

## Cells set by the totals (`column_and_row_total`)

In these cells the printed value, read twice, disagrees with both its column total for Spain and its row total for the province (all ages, `spain_ine_deaths_province_sex_age_1933-1946.csv`), and both totals imply the same other value. The file holds the implied value; the note gives the printed one. Their columns are in the list below and add up once the cell is set.

| year | province | sex | age | printed | implied |
|---|---|---|---|---|---|
| 1935 | Zaragoza | male | 16 | 13 | 12 |
| 1935 | Zamora | female | 21 | 12 | 14 |
| 1937 | Badajoz | female | 24 | 37 | 34 |
| 1946 | Vizcaya | male | 22 | 25 | 28 |
| 1946 | Valladolid | male | 25 | 16 | 12 |

## By year

| year | cells | second reading: columns adding up | differ | first right | second right | neither |
|---|---|---|---|---|---|---|
| 1933 | 3000 | 60 of 60 | 0 | 0 | 0 | 0 |
| 1934 | 3000 | 60 of 60 | 8 | 0 | 8 | 0 |
| 1935 | 3000 | 58 of 60 | 0 | 0 | 0 | 0 |
| 1936 | 3000 | 58 of 60 | 2 | 0 | 2 | 0 |
| 1937 | 3000 | 59 of 60 | 0 | 0 | 0 | 0 |
| 1938 | 3000 | 59 of 60 | 0 | 0 | 0 | 0 |
| 1939 | 3000 | 60 of 60 | 0 | 0 | 0 | 0 |
| 1940 | 3000 | 60 of 60 | 0 | 0 | 0 | 0 |
| 1941 | 3000 | 60 of 60 | 1 | 0 | 1 | 0 |
| 1942 | 3000 | 60 of 60 | 1 | 0 | 1 | 0 |
| 1943 | 3000 | 60 of 60 | 5 | 0 | 5 | 0 |
| 1944 | 3000 | 60 of 60 | 2 | 0 | 2 | 0 |
| 1945 | 3000 | 59 of 60 | 0 | 0 | 0 | 0 |
| 1946 | 3000 | 57 of 60 | 0 | 0 | 0 | 0 |

## Columns whose printed total disagrees with its cells

In these columns the 50 provinces, as printed and read twice, do not add up to the printed total for Spain; the cells are kept as printed, except those set by the totals above and 1938 Córdoba, age 34, female, which both readings gave as 26 and is 20 on the image (its column then adds up). In 1946, age 22, female, the provinces from Álava to Jaén (rows 1-23) do not fit their row totals either (gaps from -50 to +20, -13 in all): that half of the column seems misprinted, and it is kept as printed.

- 1935, age 16, male: cells sum to 655, printed total 654
- 1935, age 21, female: cells sum to 858, printed total 860
- 1936, age 36, male: cells sum to 1892, printed total 2892
- 1936, age 38, male: cells sum to 1788, printed total 788
- 1937, age 24, female: cells sum to 1174, printed total 1171
- 1938, age 34, female: cells sum to 1003, printed total 997
- 1945, age 44, female: cells sum to 882, printed total 832
- 1946, age 22, female: cells sum to 981, printed total 968
- 1946, age 22, male: cells sum to 1423, printed total 1426
- 1946, age 25, male: cells sum to 1385, printed total 1381
