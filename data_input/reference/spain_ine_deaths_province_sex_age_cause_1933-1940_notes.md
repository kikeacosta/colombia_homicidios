# Spain, deaths by province, sex, age group and cause, 1933-1940

Source: INE, *Movimiento natural de la población de España*, volumes 1933-1940, table XXIII (XXVII in 1933), "Defunciones
clasificadas por provincias, sexo, grupos de edades y causas de muerte" (abridged international list, 43 causes, one double
page per cause; not found in the volumes of 1941 and 1942, and only national in 1943-1946). Transcribed by reading agents on
the page images on 2026-12-23 (`code/spain_ocr/prov_age_cause_agent_brief.md`), one reading per table; assembled and checked
by `code/102_spain_province_age_cause.R`.

**Complete: the 43 causes in the eight years, 344 tables.** Cause 9 (plague) has no deaths.
**War wounds and executions are in cause 42** (violent or accidental death), not in 41 (homicide).

Columns: `year`, `province`, `province_code` (`00` = Spain, the printed TOTALES row), `cause` (abridged number),
`cause_label`, `sex` (`both` only for the total), `age_group` (`<1`, `1-4`, five-year groups, `70+`; **1933 ends in `60+`**;
`unknown`, `total`), `deaths` (use this), `printed`, `note`. Do not add `total` to the ages or `00` to the provinces.

## Checks

- Every column adds up to the printed TOTALES and every row (ages + unknown) to its total, after the cells below.
- **The 43 causes add up to all deaths by province, sex and age group** (`spain_ine_deaths_province_sex_age_1933-1946.csv`,
  another table of the volumes, read apart) in 13,399 of 13,400 cells. The other one is Madrid, men 65-69, 1939: 1,295 here,
  1,289 there. The table of single ages is known to fall 6 short of the total of Madrid men that year, so its misprint is at
  ages 65-69 and this table is right.
- This check led to two misreadings in the single-age file (Barcelona women 1938, ages 51 and 69), corrected there.
- An error could now only remain if two causes were misread by opposite amounts in the same province, sex and age, and each
  again in another age and another province.
- Province totals against the detailed list (`spain_ine_deaths_province_cause_groups_sex_1933-1946.csv`), read apart from
  another table, for the 15 causes with the same content (`code/spain_ocr/prov_age_cause_check.R`): equal in all of the
  12,000 but diarrhoea 1934, women of Albacete and Jaén, 50 each, where the detailed list itself is misprinted. The other
  differences found were misreadings of the detailed list or five misprints of it, corrected there (`code/92_spain_cause_groups.R`).

## Cells changed (`printed` keeps the original)

- Set from the row and column totals, which both imply the value:

| year | cause | cell | printed | used |
|---|---|---|---|---|
| 1933 | 1 typhoid | Barcelona, men 60+ | 5 | 6 |
| 1933 | 11 other tuberculosis | Jaén, men 45-49 | 3 | 5 |
| 1934 | 10 respiratory tuberculosis | Guipúzcoa, women 50-54 | 0 | 6 |
| 1934 | 38 congenital debility | Cádiz, men 1-4 | 8 | 18 |
| 1935 | 23 other nervous system | Baleares, men 25-29 | 3 | 2 |
| 1936 | 15 cancer | Las Palmas, women 1-4 | 0 | 1 |
| 1936 | 25 other circulatory | Santander, women 35-39 | 0 | 1 |
| 1936 | 29 diarrhoea | Madrid, women, total | 907 | 909 |
| 1936 | 41 homicide | Spain, women of unknown age | 24 | 249 |
| 1936 | 43 ill-defined | Valencia, women, total | 65 | 165 |
| 1937 | 3 smallpox | Spain, men 15-19 | 0 | 1 |
| 1938 | 24 heart | Córdoba, women 70+ | 325 | 326 |
| 1940 | 24 heart | Guipúzcoa, men <1 | 2 | 6 |

- 1935, cause 11 (other tuberculosis), women 30-34: the column is hidden in the binding. Its 51 values are the total of
  women minus the other ages; the sum of the 43 causes confirms every province. Single cells hidden in the binding in cause
  19 (1935) and causes 20 and 21 (1936) were derived in the same way.
- 1935, cause 43 (ill-defined), total of both sexes, 12 provinces from Albacete to Córdoba: the unit digits are printed one
  row too high; the total is men + women.
- 1938 suicide, Huelva men 50-54: a broken mark on the page, read as 1 from the row and column totals.
- Other broken or faint digits have a `note`.

## Oddities of the source, kept

- 1936, cause 27 (pneumonia), Toledo men: 48 deaths at 40-44 and none at 70+. The table of all deaths by age agrees in both
  groups, so the deaths were tabulated so, not misprinted here.
- 1936, cause 20, Valencia: many deaths of unknown age.
