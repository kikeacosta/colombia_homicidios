# Spain: all deaths and violent and accidental deaths by cause, sex and age, whole country, 1951-1979

Data: `spain_who_deaths_violent_causes_sex_age_national_1951-1979.csv`. Built by `code/112_spain_who_violent_causes_1951_1979.R`.

Source: WHO Mortality Database, raw files `morticd07.zip` (ICD-7, Spain 1951-1967) and `morticd08.zip` (ICD-8, Spain 1968-1979), in `data_input/who_mdb/` (not versioned, 10 MB, all countries). Spain is country 4280. No year is missing. Only all deaths (A000) and the external causes (A138-A150) were extracted; the other causes are in the same files.

Columns: `icd` is the revision and `cause_no` the code of the abbreviated list A; the same code means a different cause in each revision (suicide is A148 in ICD-7 and A147 in ICD-8), so use `group` or `icd_codes` to join years. `group` is our own. `age_group` "total" is the total of the source; the last age is 85+.

Checks: ages add up to the total in every row; the 150 causes add up to all deaths in the 58 year-sex pairs; 1951-1953 are identical to the INE volume (script 111) in the 1,872 cells by year, cause, sex and age.

War deaths (A150), both sexes:

| 1951 | 1952 | 1953 | 1954 | 1955 | 1956 | 1957 | 1958 | 1959 | 1960 | 1961 | 1962-1970 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 13 | 13 | 395 | 341 | 371 | 365 | 375 | 300 | 118 | 5 | 3 | 0 |

Then 0 to 2 a year, and 17 in 1979 (all men aged 40 or over).

- Years are years of registration. The late registration of war deaths went on until 1959; 1951 and 1952 are the anomaly, and the reason is not known. A search on 2026-12-24 found no explanation in the INE volumes or in the registration rules; the sources, the two conjectures and a test of the non-violent causes are in the notes of script 111 (`spain_ine_deaths_violent_causes_detailed_sex_age_national_1951-1953_notes.md`).
- The age looks like the age at death, not at registration: of the men with known age, 44-50 % are aged 20-34 in every year from 1953 to 1959, with no ageing. A man aged 25-29 in 1957 was at most 11 when the war ended.
- With the 1947-1950 volumes (5,262) these add up to about 7,600 war deaths registered in 1947-1961.

Limits: homicide and judicial executions cannot be separated (one code in both revisions; for 1951-1953 see the file of script 111). Deaths of undetermined intent have their own code only in ICD-8, and it is empty until 1976. The change of revision in 1968 breaks several accident series. A war death registered late under another cause is not in A150.
