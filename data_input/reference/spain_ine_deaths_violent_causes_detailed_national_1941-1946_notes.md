# Spain: violent and accidental deaths by detailed cause and sex, whole country, 1941-1946

Data: `spain_ine_deaths_violent_causes_detailed_national_1941-1946.csv`. Built by `code/104_spain_prison_deaths_war_causes.R`, which holds the figures as printed.

Source: INE, *Movimiento natural de la población de España*, volumes 1941-1946, table XL, "Defunciones por causas (Nomenclatura detallada). Resumen de la Nación", group XVII, rubrics 163-198. Read once from page images on 2026-12-23. The table is national; by province the volumes print only the abridged list, where war and executions are inside "Otras muertes violentas o accidentales".

Columns: `year` (of registration), `cause_no` (detailed list; `total` = printed total of the group), `cause_label` (as printed, with "Idem" written out), `group` (ours: suicide, homicide, war, execution, hunger or thirst, accident), `deferred_registrations`, `sex` (`both` as printed), `deaths`, `pdf_page`.

**Rubrics 196-198 (soldiers killed in war, civilians killed by war, judicial executions) carry the footnote "Con inscripciones diferidas"** (with deferred registrations). The volumes do not say how many of the deaths are deferred, nor the year in which they occurred.

## Checks

- The 36 rubrics add up to the printed total of the group in the 18 columns (6 years, men, women, both).
- Men + women = the printed total in the 222 rows.
- Suicide, homicide, motor vehicles and other violent or accidental deaths equal the abridged list by sex (`spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv`, another table, read apart) in the 48 cells.

## Limits

- Soldiers killed in war may include the dead of the Blue Division in Russia (1941-1943); the table does not separate them.
- "Otros accidentes" (195) is higher in 1941 (5,326) than in 1942-1946 (2,554-2,966); it may hold violence or hunger registered as accidents.
- "Hambre o sed" (189) is in the violent group: 1,093 deaths in 1941 and 1,120 in 1946.
