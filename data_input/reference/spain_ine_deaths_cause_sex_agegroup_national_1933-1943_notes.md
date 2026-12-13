# Spain: deaths by cause, sex and age group, whole country, 1933, 1935, 1939, 1940, 1941, 1942, 1943

Data: `spain_ine_deaths_cause_sex_agegroup_national_1933-1943.csv`, one line per year, cause, age group and sex. Built by `code/94_spain_national_cause_age.R`.

Source: INE, *Movimiento natural de la población de España*, yearly volumes. 1933: table XXIV; 1934-1940: table XXI, "Defunciones clasificadas por causas de muerte, sexo y edad" (abridged list of 43 causes); 1941-1943: table XLII, "Resumen de la Nación" (abridged list of 44 causes). Deaths by year of registration.

Cells were transcribed from 300-dpi page images (one transcriber per year). Every age-and-sex column was checked against the printed TOTAL row, every cause row against its printed all-ages total, and the all-ages total by sex against the sum of the provinces in `spain_ine_deaths_province_sex_1926-1946.csv`. Where a printed total disagrees with the sum of its cells the printed cells are kept and `note` says so; cells that could not be read and were derived from the totals are also noted.

Columns: `cause_no` is the number in the abridged list (`total` for all causes); `age_group` as printed (`<1m`, `1-2m`, `3-5m`, `6-11m` are months; `1`, `2`, `3`, `4` single years in 1941-; `unknown` age not stated; `total` all ages); `sex` male, female, and `total` where the table prints both sexes. The age bands differ by year: the open top band is 60+ in 1933 and 70+ in later years.

`group` maps the cause to the 18 groups used in `spain_ine_deaths_province_cause_groups_sex_1933-1943.csv` where the abridged rubric fits one group; empty where it does not (for example avitaminoses are inside a wider rubric of general diseases). `group_note` says where the rubric is wider or narrower than the group.

## Checks

| year | causes | age groups | columns adding up | rows adding up | national male (provinces) | national female (provinces) | cells with a note |
|---|---|---|---|---|---|---|---|
| 1933 | 43 | 15 | 32 of 32 | 88 of 88 | 201985 (201985) | 192765 (192765) | 0 |
| 1935 | 43 | 17 | 36 of 36 | 88 of 88 | 197710 (197710) | 186857 (186857) | 2 |
| 1939 | 43 | 17 | 36 of 36 | 88 of 88 | 262772 (262772) | 207342 (207342) | 0 |
| 1940 | 43 | 17 | 36 of 36 | 88 of 88 | 233513 (233513) | 191375 (191375) | 2 |
| 1941 | 44 | 23 | 48 of 48 | 88 of 90 | 269463 (269463) | 214904 (214904) | 2 |
| 1942 | 44 | 23 | 47 of 48 | 89 of 90 | 203941 (203941) | 180761 (180761) | 1 |
| 1943 | 44 | 23 | 46 of 48 | 84 of 90 | 182889 (182889) | 166157 (166157) | 8 |

## Notes in the data

Where a column and a row disagree by the same amount through one cell, the cell was read again at 3-4x zoom: 1942 TOTAL row, age 2, men (3353, causes sum to 3553); 1943 cause 14, men 35-39 (180; totals point to 140); 1943 cause 25, women 55-59 (197; totals point to 177). In all three the print shows the figure kept, so the disagreement is in the source.

- 1935, cause 14, 65-69 male: figure illegible in print; derived as printed row total minus other age groups (also fits column total)
- 1935, cause 15, 65-69 male: figure illegible in print; derived as printed row total minus other age groups (also fits column total)
- 1940, cause 6, 60-64 male: misaligned cell fixed by column sums
- 1940, cause 38, 50-54 female: cell printed with a speck, read as dash (0); row adds to printed total
- 1941, cause 3, total female: printed row total disagrees: sum 30 vs printed 31
- 1941, cause 4, total female: printed row total disagrees: sum 368 vs printed 367
- 1942, cause total, 2 male: printed total disagrees: sum 3553 vs printed 3353
- 1943, cause total, 35-39 male: printed total disagrees: sum 6027 vs printed 5987
- 1943, cause total, 55-59 female: printed total disagrees: sum 6927 vs printed 6907
- 1943, cause 14, total male: printed total disagrees: sum 3551 vs printed 3511
- 1943, cause 18, total male: printed total disagrees: sum 642 vs printed 644
- 1943, cause 18, total female: printed total disagrees: sum 1017 vs printed 1018
- 1943, cause 19, total male: printed total disagrees: sum 214 vs printed 212
- 1943, cause 19, total female: printed total disagrees: sum 39 vs printed 38
- 1943, cause 25, total female: printed total disagrees: sum 5575 vs printed 5555

## Groups

- 1 total of all causes: TOTALES (abridged list of 43 causes (1933-1940))
- 1 total of all causes: TOTAL (abridged list of 43 causes (1933-1940))
- 1 total of all causes: TOTAL(ES) (abridged list of 43 causes (1933-1940))
- 1 total of all causes: TOTALES (abridged list of 44 causes (1941-))
- 2 violent deaths (homicide, war, executions): Homicidio (abridged list of 43 causes (1933-1940)); homicide only; includes infanticide (list 172); war and executions (196-198) are in the violent-death rubric
- 2 violent deaths (homicide, war, executions): Homicidios (abridged list of 44 causes (1941-)); homicide only; includes infanticide (list 172); war and executions (196-198) are in the violent-death rubric
- 3 suicide: Suicidio (abridged list of 43 causes (1933-1940))
- 3 suicide: Suicidios (abridged list of 44 causes (1941-))
- 4 accidents and other violent or accidental deaths: Muerte violenta o casual, excepto suicidio y homicidio (abridged list of 43 causes (1933-1940)); 1933-1940: list 176-198, includes war wounds and executions (196-198)
- 4 accidents and other violent or accidental deaths: Muerte violenta o casual (excepto suicidio y homicidio) (abridged list of 43 causes (1933-1940)); 1933-1940: list 176-198, includes war wounds and executions (196-198)
- 4 accidents and other violent or accidental deaths: Accidentes de automóviles (abridged list of 44 causes (1941-))
- 4 accidents and other violent or accidental deaths: Otras muertes violentas o accidentales (abridged list of 44 causes (1941-)); 1933-1940: list 176-198, includes war wounds and executions (196-198)
- 6 ill-defined or unspecified causes: Causas no especificadas o mal definidas (abridged list of 43 causes (1933-1940)); includes sudden death (list 199); groups 5 and 6 cannot be separated
- 6 ill-defined or unspecified causes: Causas no expresas o mal definidas (abridged list of 44 causes (1941-)); includes sudden death (list 199); groups 5 and 6 cannot be separated
- 7 diseases of the heart: Enfermedades del corazón (abridged list of 43 causes (1933-1940))
- 7 diseases of the heart: Enfermedades del corazón (abridged list of 44 causes (1941-))
- 8 other diseases of the circulatory system: Hemorragia cerebral, embolia o trombosis cerebral (abridged list of 43 causes (1933-1940)); loose: cerebral haemorrhage, embolism or thrombosis, as in the province table
- 8 other diseases of the circulatory system: Otras enfermedades del aparato circulatorio (abridged list of 43 causes (1933-1940))
- 8 other diseases of the circulatory system: Lesiones intracraneanas de origen vascular (abridged list of 44 causes (1941-)); loose: cerebral haemorrhage, embolism or thrombosis, as in the province table
- 8 other diseases of the circulatory system: Otras enfermedades del aparato circulatorio (abridged list of 44 causes (1941-))
- 9 tuberculosis of the respiratory system: Tuberculosis del aparato respiratorio (abridged list of 43 causes (1933-1940))
- 9 tuberculosis of the respiratory system: Tuberculosis del aparato respiratorio (abridged list of 44 causes (1941-))
- 10 other tuberculosis: Otras tuberculosis (abridged list of 43 causes (1933-1940))
- 10 other tuberculosis: Otras tuberculosis (abridged list of 44 causes (1941-))
- 11 typhus (exanthematic): Tifus exantemático (abridged list of 43 causes (1933-1940))
- 11 typhus (exanthematic): Tifus exantemático (abridged list of 44 causes (1941-))
- 12 typhoid and paratyphoid fever: Fiebre tifoidea y paratifoidea (abridged list of 43 causes (1933-1940))
- 12 typhoid and paratyphoid fever: Fiebres tifoidea y paratifoideas (abridged list of 44 causes (1941-))
- 13 influenza: Gripe (abridged list of 43 causes (1933-1940))
- 13 influenza: Gripe o influenza (abridged list of 44 causes (1941-))
- 14 pneumonia, bronchopneumonia and bronchitis: Bronquitis (abridged list of 43 causes (1933-1940))
- 14 pneumonia, bronchopneumonia and bronchitis: Neumonía (abridged list of 43 causes (1933-1940))
- 14 pneumonia, bronchopneumonia and bronchitis: Bronquitis (abridged list of 44 causes (1941-))
- 14 pneumonia, bronchopneumonia and bronchitis: Neumonías (abridged list of 44 causes (1941-))
- 15 diarrhoea and enteritis: Diarrea y enteritis (abridged list of 43 causes (1933-1940))
- 15 diarrhoea and enteritis: Diarrea y enteritis (abridged list of 44 causes (1941-))
- 17 senility: Senilidad (abridged list of 43 causes (1933-1940))
- 17 senility: Senilidad (abridged list of 44 causes (1941-))
- 18 cancer and other malignant tumours: Cáncer y otros tumores malignos (abridged list of 43 causes (1933-1940)); excludes tumours of unspecified malignancy (list 55), which the abridged list puts with non-malignant tumours
- 18 cancer and other malignant tumours: Cáncer y otros tumores malignos (abridged list of 44 causes (1941-)); excludes tumours of unspecified malignancy (list 55), which the abridged list puts with non-malignant tumours
