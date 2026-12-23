# Spain: deaths by province, sex and cause (44 causes), 1941-1946

Data: `spain_ine_deaths_province_cause44_sex_1941-1946.csv`, 27,000 rows (6 years, 50 provinces, 2 sexes, 44 causes and the total). Built by `code/107_spain_province_cause44_1941_1946.R`.

Source: INE, *Movimiento natural de la población de España*, volumes 1941-1946, table XLI, "Defunciones por causas (Nomenclatura abreviada)" by province, PDF pages 94-102. Deaths by year of registration.

Columns: `year`, `province`, `province_code` (INE), `sex`, `cause_no` (abridged list, or `total`), `cause_label`, `deaths`, `pdf_page`, `source`, `note`. `source` says where the figure comes from: 20 causes and the total were already in `spain_ine_deaths_province_cause_groups_sex_1933-1946.csv`; the other 24 were read from page images on 2026-12-23.

## Checks

- Every column, over the 50 provinces, equals the national table by age (`spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv`): 540 of 540. The 300 columns read now also equal their printed total.
- The 44 causes add up to the all-causes total of the province in the 600 rows (year, province, sex).

## Corrections

The row check was not possible before, with only 20 causes. It found four misread cells in the cause groups file, two pairs that cancelled within their column, and two misprints. The first five are corrected in that file too (`code/92_spain_cause_groups.R`).

| Year | Cause | Province, sex | Before | Now | |
|---|---|---|---|---|---|
| 1942 | 6 respiratory tuberculosis | Cáceres, men | 202 | 292 | misread |
| 1942 | 6 respiratory tuberculosis | Palencia, men | 190 | 100 | misread |
| 1946 | 40 suicide | Álava, women | 2 | 0 | misread |
| 1946 | 40 suicide | Valladolid, women | 3 | 5 | misread |
| 1945 | 44 ill-defined | Barcelona, men | 334 | 339 | misprint: row and column both imply 339 |
| 1946 | 11 smallpox | Segovia, men | 1 | 0 | misprint: row and column both imply 0 |

## Limits

War deaths and judicial executions are inside cause 43 ("Otras muertes violentas o accidentales"); the detailed list separates them only for the whole country.
