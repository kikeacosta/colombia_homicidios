# Spain: deaths in prisons by province, 1933-1946

Data: `spain_ine_deaths_prison_province_1933-1946.csv`. Built by `code/104_spain_prison_deaths_war_causes.R`, which holds the figures as printed.

Source: INE, *Movimiento natural de la población de España*, column "Fallecidos en establecimientos penitenciarios" of the summary of deaths by province: table XVII in 1933, XII in 1934-1940, XXIX ("Defunciones en Beneficencia") in 1941-1946. Read once from page images on 2026-12-23.

Columns: `year` (of registration), `province`, `province_code` (`00` = Spain, the printed total), `sex`, `deaths`, `printed`, `pdf_page` (of `ine_historia_<year>.pdf`). The volumes give men and women in 1933-1940 and only both sexes together in 1941-1946; for 1933-1940 `both` is our sum (`printed` = `no`). A dash in print is 0. Do not add `00` to the provinces or `both` to the sexes.

## Checks

- The 50 provinces add up to the printed total in the 22 printed columns (men and women in 1933-1940, both in 1941-1946), with no cell changed.
- The totals would not show a figure set against the neighbouring province. The rows of 1933 were read a second time on a larger image, without changes; the other years were read once.

## Limits

- **Place of registration, not of origin:** prisoners are counted in the province where they died.
- **Málaga prints a dash every year from 1938 to 1944, Salamanca in 1941-1943 and Valladolid in 1938-1939.** This looks like missing returns rather than no deaths, so the totals are probably too low.
- The volumes do not define the column. They do not say whether executed prisoners, or prisoners who died in hospitals, camps or labour battalions, are in it. In 1940 the registry has about 8,800 executions and this column 3,325 deaths, so most executions cannot be in it.
- These deaths are also in the tables by cause and age, under whatever cause was registered. They are not extra deaths.
