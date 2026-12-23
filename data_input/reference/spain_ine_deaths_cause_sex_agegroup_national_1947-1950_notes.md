# Spain: deaths by cause, sex and age group, whole country, 1947-1950

Data: `spain_ine_deaths_cause_sex_agegroup_national_1947-1950.csv`, 8,640 rows (4 years, 44 causes and the total, 23 age groups and the total, 2 sexes). Built by `code/106_spain_national_cause_age_1947_1950.R`, which holds the figures as printed. Same columns as `spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv`, which it continues; it is a separate file so that the input of the models does not change.

Source: INE, *Movimiento natural de la población de España*, volumes 1947-1950, table XLII, "Defunciones por causas (Nomenclatura abreviada) y edades. Resumen de la Nación". Read once from page images on 2026-12-23. Deaths by year of registration; children who died within 24 hours of birth are not included.

## Checks

- The 44 causes add up to the printed total in the 192 columns, and the ages to the printed total of the cause in the 360 rows, after the five misprints below.
- The totals by sex equal the 50 provinces (`spain_ine_deaths_province_sex_1947-1950.csv`) in the 8 year-sex pairs.
- Suicide, homicide, motor vehicles and other violent deaths equal the detailed list (`spain_ine_deaths_violent_causes_detailed_national_1947-1950.csv`) in the 32 cells.

## Misprints

In five cells the row and the column both imply the same other value, which is used; `note` gives the printed one.

| Year | Cause | Age, sex | Printed | Used |
|---|---|---|---|---|
| 1947 | 20 vitamin deficiencies and other general diseases | 6-11 months, men | 231 | 331 |
| 1947 | 44 ill-defined | 4 years, women | 62 | 52 |
| 1948 | 26 bronchitis | 40-44, men | 76 | 66 |
| 1949 | 29 diarrhoea and enteritis | 6-11 months, men | 1,622 | 1,922 |
| 1950 | 25 other circulatory | 5-9, men | 21 | 31 |
