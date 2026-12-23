# Spain: deaths by province, sex and cause (44 causes), 1947-1950

Data: `spain_ine_deaths_province_cause44_sex_1947-1950.csv`, 18,000 rows (4 years, 50 provinces, 2 sexes, 44 causes and the total). Built by `code/110_spain_province_cause44_1947_1950.R`, which holds the figures as printed. It continues `spain_ine_deaths_province_cause44_sex_1941-1946.csv` with the same causes and labels; the column `source` of that file is `how_verified` here.

Source: INE, *Movimiento natural de la población de España*, volumes 1947-1950, table XLI, "Defunciones por causas (Nomenclatura abreviada)", PDF pages 95-103 (1947, 1948), 94-102 (1949) and 96-104 (1950). Deaths by year of registration. Read once, by eye, from the page images on 2026-12-23.

## Checks

After the corrections below:

- Every column equals its printed total and the national table by age (`spain_ine_deaths_cause_sex_agegroup_national_1947-1950.csv`): 360 of 360.
- The 44 causes add up to the deaths of the province in `spain_ine_deaths_province_sex_1947-1950.csv`: 400 of 400 rows.

Errors that cancel in both their columns and their rows would not be seen.

## Misprints (`column_and_row_total`)

All were seen on enlarged images. The file holds the implied value and the note gives the printed one.

| Year | Cause | Province, sex | Printed | Now |
|---|---|---|---|---|
| 1947 | 43 other violent or accidental | Barcelona, men | 653 | 753 (*) |
| 1947 | 28 other respiratory | Madrid, men | 175 | 275 (*) |
| 1948 | 21 meningitis | Navarra, men | 39 | 30 (*) |
| 1948 | 23 other nervous system | Zamora, men | 39 | 30 (*) |
| 1948 | 34 other urinary and genital | Santa Cruz de Tenerife, men | 8 | 7 |
| 1949 | 4 whooping cough | Soria, women | 2 | 3 |
| 1949 | 6 respiratory tuberculosis | Granada, women | 328 | 228 |
| 1949 | 31 liver | Barcelona, women | 271 | 217 |
| 1949 | 44 ill-defined | Jaén, women | 855 | 355 |
| 1949 | total | Burgos, women | 2,253 | 2,252 |
| 1950 | 24 heart | Lugo, men | 619 | 519 |
| 1950 | 29 diarrhoea and enteritis | Ávila, women | 90 | 93 |
| 1950 | 39 senility | Oviedo, women | 456 | 356 |

(*) Two cells of the same year and sex miss the same amount, so the totals also allow the two crossed cells. In 1947 the other reading is Barcelona cause 28 (482 to 582) and Madrid cause 43 (479 to 579). The one used fits the neighbouring years: Barcelona cause 43 has 768 in 1948 and 762 in 1949, and Madrid cause 28 has 316 in 1946 and 278 in 1948. In 1948 the other reading is Zamora cause 21 (40 to 31) and Navarra cause 23 (28 to 19); a 9 set for a 0 explains both cells of the one used.

## Printed labels that are wrong

- 1948, p. 99 (causes 21-25): the names from Orense to Salamanca are printed in reverse order. The figures follow the usual order, as the row sums show.
- 1948, p. 101 (causes 31-35): Baleares and Badajoz are interchanged in the names only.
- 1948, p. 100: the headings V. and M. of bronchitis are interchanged; the national table gives the sexes.
- 1950, p. 96: whooping cough is headed "3" instead of "4".

## Limits

War deaths and judicial executions are inside cause 43. Only the national detailed list separates them (men, 1947-1950: 1,696, 1,613, 1,174 and 997, "con inscripciones diferidas"), so late registrations cannot be counted by province. A high cause 43 in one province and year is not enough to infer them: Cádiz 1947 (223 men and 118 women, against 120 and 31 in 1949) is the year of the explosion of the naval depot in that city.
