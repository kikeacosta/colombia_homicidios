# Spain, births by province, 1933-1946

Source: INE, *Movimiento natural de la población de España*, volumes 1933-1946: table I (1933-1940), tables III, V(1) and
V(2) (1941-1946). Transcribed by reading agents on the page images on 2026-12-23 (`code/spain_ocr/births_*`), assembled by
`code/103_spain_province_births.R`.

Columns: `year`, `province`, `province_code` (`00` = Spain), `variable`, `value` (use this), `printed`, `note`.

- All years: `live_male`, `live_female`, `live_total` (nacidos vivos).
- 1933-1940: deliveries (`deliveries_single`, `_double`, `_multiple`, `_total`; the total is not printed in 1933);
  `stillborn_*` (nacidos muertos), `at_birth_*` (muertos al nacer), `before24h_*` (muertos antes de las 24 horas) and their
  sum `abortos_*`, by sex.
- 1941-1946: `illegitimate_*`, `foundling_*` by sex; `m01`-`m12` live births by month; `pct_h1`, `pct_h2` printed
  percentage of each half year.

**Live births are the Spanish legal definition: a child who died before 24 hours is not counted as born alive, nor as a
death; it is in `before24h_*`.** Rates of infant mortality on the modern definition need those children in both.

Checks: every column adds up to the printed total and every row closes (sexes, groups, months, half-year percentages),
except as follows. Children counted from single, double and triple deliveries equal live births plus abortos, but for one
child for each quadruple delivery (footnoted in the volumes).
- August 1945, Santa Cruz de Tenerife: 893; printed 1,893 (column, row and percentage all need 893).
- 1943: the provinces add up to 100 less than the total printed for February and 100 more for April; left as printed. The
  offsetting gaps lie in the same half year, so the percentages cannot tell which cells are wrong.
- 1946, Málaga: 9,409 boys and 9,656 girls, the only province and year with a sex ratio below 0.98; the sums close, so it
  is as printed, but the two figures may have been switched by the source.

Each table was read once; an error that cancels in both row and column would not show. These are registered births: the
low counts of 1937-1939 and the higher one of 1940 may reflect late registration as well as births; the tables do not say.
