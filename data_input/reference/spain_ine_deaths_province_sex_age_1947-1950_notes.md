# Spain: deaths by province, sex and age (all ages), 1947-1950

Data: `spain_ine_deaths_province_sex_age_1947-1950.csv`, one line per year, province, sex and age (43,600 lines). Built by `code/109_spain_province_age_1947_1950.R`, which holds the figures as printed. It continues `spain_ine_deaths_province_sex_age_1933-1946.csv`, with the same columns.

Source: INE, *Movimiento natural de la población de España*, volumes of 1947-1950, table "Defunciones por edades". PDF pages 58-79 (1947, 1948), 57-78 (1949) and 59-80 (1950). Deaths by year and province of registration. 50 provinces, men and women.

`age`: single years 0 to 104, then `105-109`, `110-114`, `115-119` and `unk` (age not stated), as printed. Ages with no deaths are stored as 0.

## How it was read

1947 and 1948 were read by eye from the page images (2026-12-23), because the digit reader fails on their type. In 1949 and 1950 the reader's columns were kept where they add up, and the others were read by eye. The row check then found what the column check cannot see: three pages where the reader had placed columns one position off (1949 p.72; 1950 p.68 and p.74), and columns "repaired" to a wrong total (1949 p.65, p.74 and p.77). All were read again.

`how_verified`: `image` (read by eye), `column_total` (digit reader, its column adds up), `column_and_row_total` (see below).

## Checks

| check | result |
|---|---|
| columns (one age and sex) against the printed total of Spain | 868 of 872 |
| rows (province and sex) against `spain_ine_deaths_province_sex_1947-1950.csv` | 392 of 400 |
| printed totals by age group against `spain_ine_deaths_cause_sex_agegroup_national_1947-1950.csv` | 160 of 160 |

The counts are after the corrections below.

## Cells set by the totals (`column_and_row_total`)

The printed value disagrees with both its column and its row, and both imply the same other value. The file holds the implied value and the note gives the printed one.

| year | province | sex | age | printed | implied |
|---|---|---|---|---|---|
| 1947 | Barcelona | men | 81 | 123 | 133 |
| 1947 | Burgos | men | 59 | 32 | 36 |
| 1947 | Córdoba | women | 71 | 59 | 69 |
| 1947 | Huesca | women | 46 | 3 | 8 |
| 1947 | Oviedo | men | 80 | 101 | 102 |
| 1947 | Teruel | women | 90 | 15 (first digit broken) | 5 |
| 1947 | Toledo | women | 84 | 44 | 48 |
| 1947 | Vizcaya | men | 58 | 46 | 40 |
| 1948 | Ciudad Real | men | 3 | 51 | 31 |
| 1948 | Ciudad Real | women | 68 | 32 | 52 |
| 1948 | León | women | 62 | 29 | 39 |
| 1948 | Málaga | men | 0 | 609 | 601 |
| 1948 | Pontevedra | women | 2 | 33 | 44 |
| 1948 | Vizcaya | women | 62 | 35 | 33 |
| 1949 | Almería | women | 90 | 38 | 32 |
| 1949 | Baleares | women | 88 | 139 | 39 |
| 1949 | Madrid | women | 74 | 27 | 207 |
| 1949 | Zaragoza | women | 48 | 52 | 32 |
| 1950 | Ávila | men | 2 | 21 | 26 |
| 1950 | Baleares | women | 88 | 36 | 39 |
| 1950 | Toledo | men | 32 | 4 | 8 |

## What stays open

The totals do not say which cell is wrong, so the figures are kept as printed. The gaps are of 1 to 3 deaths.

- 1947, women: ages 70 and 80 are each 1 short of the printed total. Lérida, Palmas (Las) and Soria are each 1 short over all ages, and Logroño has 1 too many.
- 1948, men: ages 63 and 77 are each 2 short. Badajoz and Santa Cruz de Tenerife are each 2 short over all ages.
- 1949, women: Álava has 3 too many and Albacete 3 too few, with every column adding up: two figures of one age are probably interchanged.

Two errors that cancel in both their columns and their rows would not be seen.
