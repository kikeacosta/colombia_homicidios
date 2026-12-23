# Spain: deaths by the detailed list of 200 causes and sex, whole country, 1941-1946

Data: `spain_ine_deaths_causes_detailed200_national_1941-1946.csv`, 2,400 rows (6 years, 200 rubrics, 2 sexes). Built by `code/108_spain_causes_detailed_1941_1946.R`, which holds the figures as printed.

Source: INE, *Movimiento natural de la población de España*, volumes 1941-1946, table XL, "Defunciones por causas (Nomenclatura detallada). Resumen de la Nación", PDF pages 88-93. Read once from page images on 2026-12-23. Rubrics 163-198 (violent deaths) are those of `spain_ine_deaths_violent_causes_detailed_national_1941-1946.csv` (script 104). Deaths by year of registration.

Columns: `year`, `cause_no` (1-200), `cause_label` (as printed in 1941, with "Idem" written out and obvious spelling slips corrected), `group_no` and `group_label` (the 18 groups of the table), `abridged_cause_no` (the cause of the abridged list of 44 that holds the rubric), `sex`, `deaths`, `pdf_page`.

## Checks

- The rubrics add up to the printed total of their group, by sex, in every group and year, and the 200 rubrics to the printed grand total.
- Gathered into the 44 causes of the abridged list, they equal the national table by age, another table read apart, in the 528 cells (44 causes, 2 sexes, 6 years). The volumes print no correspondence between the two lists; ours is confirmed by these sums.

## What it adds

- It separates the deficiency diseases that the abridged list puts in cause 20 with other general diseases: scurvy (67), beriberi (68), pellagra (69), rickets (70) and other vitamin deficiencies (71). Scurvy: 1,666 deaths in 1941, 681, 160, 85, 80 and 546 in 1946.
- Hunger or thirst (189) is in the violent group; war and executions (196-198) include deferred registrations (see the notes of the violent causes file).

## Limits

The table is national. The column of both sexes was not transcribed; in 1946 it prints 12,906 for rubric 132 where men and women add up to 7,906, and 19,625 for its group where they add up to 14,625.
