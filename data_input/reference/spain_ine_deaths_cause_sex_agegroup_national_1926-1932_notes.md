# Spain: deaths by cause, sex and age group, and by month, whole country, 1926-1932

Data: `spain_ine_deaths_cause_sex_agegroup_national_1926-1932.csv` and `spain_ine_deaths_month_sex_national_1926-1932.csv`. Built by `code/101_spain_national_1926_1932.R`. Continues in `spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv`.

Source: INE archive, *Movimiento de la población de España*, tables "Resumen general de las defunciones clasificadas por causas de muerte y por grupos de edades" and "Resumen de las defunciones por meses". Transcribed from page images by agents.

The abridged list has 38 causes in 1926-1930 and 43 in 1931-1932, so most rubrics break in 1931. In 1926-1930 violent deaths are one rubric (homicide and accidents together); homicide is separate from 1931. The open age band is 60+. The archive has no table by province and age, or by province and cause, for these years.

`deaths` is the value to use, `printed` the value in the volume; they differ only where the row and the column of the cell both imply another value (see `note`). `group` as in the 1933-1946 file.

## Checks

| year | causes | columns adding up | rows adding up | cells set | men (provinces) | women (provinces) | months add up | still open (total minus sum) |
|---|---|---|---|---|---|---|---|---|
| 1926 | 38 | 32 of 32 | 78 of 78 | 0 | 217060 (217060) | 203778 (203778) | yes |  |
| 1927 | 38 | 32 of 32 | 78 of 78 | 6 | 215735 (215735) | 204081 (204081) | yes |  |
| 1928 | 38 | 32 of 32 | 78 of 78 | 1 | 212323 (212323) | 200679 (200679) | yes |  |
| 1929 | 38 | 32 of 32 | 78 of 78 | 1 | 210097 (210097) | 197389 (197389) | yes |  |
| 1930 | 38 | 32 of 32 | 78 of 78 | 2 | 203774 (203774) | 190714 (190714) | yes |  |
| 1931 | 43 | 32 of 32 | 88 of 88 | 1 | 209805 (209805) | 199172 (199172) | yes |  |
| 1932 | 43 | 32 of 32 | 88 of 88 | 1 | 199717 (199717) | 189183 (189183) | yes |  |

## Notes in the data

- 1926, cause 23, 35-39 female: middle digit faint in print, read as 5 (357); row and column totals agree
- 1927, cause total, 1-4 male: printed total disagrees: sum 28432 vs printed 27432
- 1927, cause total, 10-14 female: printed total disagrees: sum 3138 vs printed 3129
- 1927, cause total, 15-19 female: printed total disagrees: sum 5244 vs printed 5234
- 1927, cause total, 20-24 male: printed total disagrees: sum 6084 vs printed 6082
- 1927, cause total, 25-29 male: hundreds digit broken in print (5.?06), read as 5606; column sum agrees
- 1927, cause total, 55-59 male: printed total disagrees: sum 10017 vs printed 10008
- 1927, cause total, total female: printed total disagrees: sum 204099 vs printed 204081
- 1927, cause 3, 10-14 female: printed 19; row and column totals both imply 10; as printed (19); row and column sums both exceed the printed totals by 9
- 1927, cause 3, total female: printed total disagrees: age groups sum 351 vs printed 342
- 1927, cause 9, 30-34 female: last digit small, read as 2 (132); row and column totals agree
- 1927, cause 13, 20-24 male: printed 2156; row and column totals both imply 2154; as printed (2156); row and column sums both exceed the printed totals by 2
- 1927, cause 13, total male: printed total disagrees: age groups sum 14069 vs printed 14067
- 1927, cause 18, 55-59 male: printed 959; row and column totals both imply 950; as printed (959); row and column sums both exceed the printed totals by 9
- 1927, cause 18, total male: printed total disagrees: age groups sum 14617 vs printed 14608
- 1927, cause 19, total female: printed 216.02 (misplaced separator), read as 21602; age groups agree
- 1927, cause 20, total female: printed 8597; row and column totals both imply 8579; printed total 8597 is 18 above the age groups; the column of totals also exceeds the printed TOTALES by 18 (probably 8579); printed total disagrees: age groups sum 8579 vs printed 8597
- 1927, cause 36, 15-19 female: printed 20; row and column totals both imply 10; as printed (20); row and column sums both exceed the printed totals by 10
- 1927, cause 36, total female: printed total disagrees: age groups sum 245 vs printed 235
- 1927, cause 37, 1-4 male: printed 7268; row and column totals both imply 6268; as printed (7268); row and column sums both exceed the printed totals by 1000, probably a misprint for 6268
- 1927, cause 37, total male: printed total disagrees: age groups sum 40313 vs printed 39313
- 1928, cause total, 20-24 female: two digits broken in print (5.??0), read as 5920; column sum agrees
- 1928, cause total, 60+ male: printed total disagrees: sum 71401 vs printed 71411
- 1928, cause 14, 30-34 female: only 2 printed (units digit missing), read as 26; row and column totals agree
- 1928, cause 34, 60+ male: printed 7962; row and column totals both imply 7972; as printed (7962); row and column sums both fall 10 short of the printed totals, probably a misprint for 7972
- 1928, cause 34, total male: printed total disagrees: age groups sum 7966 vs printed 7976
- 1929, cause total, total female: printed total disagrees: sum 197419 vs printed 197389
- 1929, cause 17, 5-9 male: middle digit not printed (6?6), read as 616; row and column sums agree
- 1929, cause 28, total female: printed 1556; row and column totals both imply 1526; printed total 1556 is 30 above the age groups; the column of totals also exceeds the printed TOTALES by 30 (probably 1526); printed total disagrees: age groups sum 1526 vs printed 1556
- 1930, cause total, 1-4 male: printed total disagrees: sum 26206 vs printed 26211
- 1930, cause total, 10-14 male: printed total disagrees: sum 2604 vs printed 2704
- 1930, cause total, 55-59 female: last digit blotted (looks like 6); read as 1, which closes the column and the row total
- 1930, cause 18, 1-4 male: printed 163; row and column totals both imply 168; print reads 163; row total and column total imply 168; kept as printed
- 1930, cause 18, total male: printed row total disagrees: ages sum 14034 vs printed 14039
- 1930, cause 35, 10-14 male: printed 169; row and column totals both imply 269; print reads 169; row total and column total imply 269; kept as printed
- 1930, cause 35, total male: printed row total disagrees: ages sum 4893 vs printed 4993
- 1931, cause total, <1 female: printed total disagrees: sum 34004 vs printed 34013
- 1931, cause 11, <1 female: printed 210; row and column totals both imply 219; print reads 210 (last digit broken); row total and column total imply 219; kept as printed
- 1931, cause 11, total female: printed row total disagrees: ages sum 3057 vs printed 3066
- 1932, cause total, 40-44 female: printed total disagrees: sum 4580 vs printed 4589
- 1932, cause 42, 40-44 female: printed 50; row and column totals both imply 59; print reads 50 (last digit broken); row total and column total imply 59; kept as printed
- 1932, cause 42, total female: printed row total disagrees: ages sum 1586 vs printed 1595
