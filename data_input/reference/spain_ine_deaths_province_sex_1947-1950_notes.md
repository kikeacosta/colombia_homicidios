# Spain: deaths by province and sex, 1947-1950

Data: `spain_ine_deaths_province_sex_1947-1950.csv`. Built by `code/105_spain_deaths_prison_war_1947_1950.R`, which holds the figures as printed. It continues `spain_ine_deaths_province_sex_1926-1946.csv`; it is a separate file so that the input of the models does not change.

Source: INE, *Movimiento natural de la población de España*, volumes 1947-1950, table XXV, "Defunciones. Provincias". Read once from page images on 2026-12-23. The INE's own historical series by province (table 6553) has the total from 1930 but men and women only from 1960.

Columns: `year` (of registration), `province`, `province_code` (`00` = Spain, the printed total), `sex` (`total` as printed), `deaths` (the figure to use), `printed` (the figure on the page), `pdf_page` (of `ine_historia_<year>.pdf`), `note`.

## Checks

- The 50 provinces add up to the printed total of Spain in the 12 columns, and men + women = total in the 204 rows, after correcting one misprint: **Zaragoza 1947 has 7,753 in print; its men (3,928) and women (3,645) make 7,573**, which is also what the total of Spain needs.
- The total equals the INE's historical series (table 6553 less the deaths under 24 hours of table 6559) in the 204 cells.

## Limits

- Deaths under 24 hours are not included, as in the volumes up to 1946.
- **Ceuta and Melilla are not included**: 1,646, 1,615, 1,530 and 1,534 deaths in the INE series.
