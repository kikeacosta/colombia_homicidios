# Spain: violent and accidental deaths by detailed cause, sex and age, whole country, 1951-1953

Data: `spain_ine_deaths_violent_causes_detailed_sex_age_national_1951-1953.csv`. Built by `code/111_spain_violent_causes_age_1951_1953.R`, which holds the figures as printed.

Source: INE, *Movimiento natural de la población de España*, volume 1951-1953, part II, "Defunciones por causas (Nomenclatura detallada), sexo y edades. Resumen de la Nación" (file `1951_1953_T2.pdf` of the INE; local copy `data_input/spain_mortality/ine_historia_1951_1953_T2.pdf`). PDF pages 52-61 (1951), 161-170 (1952) and 268-276 (1953); `pdf_page` gives the page of each figure. Read once from page images on 2026-12-23. Only E800-E999 was transcribed; the other causes, and the tables by province, are in the same volume.

Columns: `level` is the total (E800-E999), a printed group (such as E980-E985) or a single rubric; add up one level only. `group` is our own grouping, with the names of the 1941-1950 files. The printed group E980-E985 mixes homicide and judicial executions, so use the rubrics to separate them (E985 is executions; E984, injury by police intervention, is counted here as homicide). `age_group` "total" is the printed total by sex. A rubric missing in a year was not printed that year.

Checks: every rubric adds up to its printed total by sex (648 columns); the rubrics add up to their group (1,968 cells by year, sex and age) and the groups to E800-E999 (144 cells). Every cell also matches the WHO Mortality Database at the level of its abbreviated list (script 112).

Corrections and misprints:

- 1952, E915, men aged 35-39: 2 in print, 1 here. The total of the rubric (10) and the group E910-E936 at that age (214) both imply 1.
- Headings only, no effect on the figures: 1951, "Z 890" for E 890, and the order of men and women on PDF page 57 (the sums show that men come first, as elsewhere); 1952, "E 992" for E 922.
- Aspirin and salicylates is E 872 in 1951 and E 874 in 1952. Both codes are kept as printed.
- E971 reads "substancias sólidas y líquidas" in 1952 and "substancias analgésicas y soporíferas" in 1953. The file uses the 1952 wording.

War deaths (E990-E999, all of them in E999, "ocurridas después de haber cesado las hostilidades"), both sexes: 13, 13 and 395. Executions (E985): 7, 6 and 6. In 1950 they were 955 and 57 (`spain_ine_deaths_violent_causes_detailed_national_1947-1950.csv`).

What the break of 1951 shows:

- It coincides with the change to the sixth revision of the classification. The volume says that the causes of 1951 were coded again from the list of 200 causes to that of 999, and does not mention deferred registrations.
- The war deaths of 1951 and 1952 do not appear under another violent cause. Violent deaths of men without war and executions were 6,726 in 1950, 6,746 in 1951, 6,425 in 1952 and 6,125 in 1953, while the total fell by 961 from 1950 to 1951. This is a comparison of totals, not a proof: a small transfer could be hidden by a fall in other causes.
- War deaths come back in 1953: 388 men and 7 women, 334 of the men aged 15-49. The low figures of 1951-1952 are therefore not the end of the late registration. Whether those deaths were left out, coded outside the violent causes or not registered cannot be told from these tables.
- The series goes on in the WHO data (`spain_who_deaths_violent_causes_sex_age_national_1951-1979.csv`): 300 to 395 war deaths a year until 1958, 118 in 1959 and almost none from 1960. The ages do not grow over those years, so they look like ages at death, not at registration. The volume does not say when these deaths occurred.

Limits: causes are not fully comparable with 1950 (for example, "hambre o sed" had 278 deaths in 1950; the nearest rubric, E933, has 3, 8 and 0). Do not join the two series by rubric without a correspondence table.

## Search for an explanation of 1951-1952 (2026-12-24): none found

What the sources say:

- INE, volume 1951-1953, part II, foreword (dated 20 October 1958) and prologue: the documents of the sixth revision reached the INE late, when the roughly 322,000 death forms of 1951 were almost all coded with the list of 200 causes, and they had to be coded again with the list of 999. The coders did not know the new list, and the INE waited for four years of results before publishing, because the figures could be of doubtful acceptance. It does not mention war deaths or deferred registrations.
- INE, same volume, part I (1955; read on screen, not downloaded: https://www.ine.es/inebase_historia/1951_1953_T1.pdf), foreword and prologue, pages V-IX: the sixth revision applies from 1 January 1951. No mention of war deaths or deferred registrations was found. The tables were not reviewed.
- INE, volumes 1947-1950: the two war rubrics of the old list (196, military, and 197, civilians) carry the printed note "Con inscripciones diferidas". The 1951-1953 tables have a single rubric, E999, for deaths after the end of hostilities.
- Registration rules: the Decree of 8 November 1936 and the Order of 10 November 1936 regulated the registration of the dead and missing, and the Order of 17 May 1939 extended their deadlines to 31 December 1939 for the whole country (BOE no. 152, 1 June 1939, page 2989, https://www.boe.es/gazeta/dias/1939/06/01/pdfs/BOE-1939-152.pdf). The Civil Registry Act of 8 June 1957, in force from 1 January 1959, allows late registration through an administrative file (article 95; https://www.boe.es/buscar/act.php?id=BOE-A-1957-7537). No rule of 1950-1953 was found, but the BOE of those years was not searched issue by issue.

What the figures add:

- The deaths classified by cause in 1951 are 322,329, which agrees with the 322,000 forms of the prologue. So there is no sign that forms were left out of the cause tables.

Conjecture, not stated by any source:

- Coding: with the new list, coders may have placed late-registered war deaths under other causes in 1951 and 1952, and used E999 regularly only from 1953. The change of list falls in the right year, but it does not explain why 1952 is also low, and no other violent cause rises enough to hold them (see above). The non-violent causes do not support it either (next section).
- Registration: fewer files may have been resolved in those two years. Nothing found supports or rules it out.

It stays as a limit: read the 13 deaths of 1951 and of 1952 as a break in the series, not as the end of the late registration. Not consulted: Salas Larrazábal, *Pérdidas de la guerra* (1977), and the registry books.

### Non-violent causes (2026-12-24)

Test: the 137 non-violent causes of the abbreviated list A (A001-A137) in the WHO raw file `morticd07.zip` (`data_input/who_mdb/`), Spain, 1951-1960, men against women aged 15-49. From 1953 to 1957 there are 303-388 male war deaths a year, mostly aged 20-49. Had they gone to one other cause in 1951 and 1952, men of those ages should exceed what the women of that year and the 1953-1957 sex ratio of the cause imply. It was an exploratory calculation, not kept as a script.

- **1951: no candidate.** The largest excesses are about 170 (A080) and 130 (A082) deaths, both heart disease; ill-defined causes (A137) have 73.
- **1952: one odd cell, which does not look like war deaths.** A137 has an excess of about 430, but about 200 of it is a single age group: men aged 25-29, 429 deaths, against 210 at 20-24 and 190 at 30-34. It comes from rubric 782 (cardiovascular symptoms), printed as 301 against 98 and 90 (PDF page 160); the printed column adds up to its total, 5,689. War deaths spread over ages 20-49 in every other year. In 1953, with the war deaths back in E999, A137 still has an excess of about 280.
- **1952 has other irregular figures.** A106 (gallstones and cholecystitis) rises from 267 to 533 deaths of men and falls to 130 in 1953, and at ages under 50 it also rises in women and children, so it is not war. It suggests that the coding or tabulation of 1952 was uneven.

Conclusion: the war deaths of 1951 and 1952 were not moved in bulk to one other cause. Spread over many causes they could not be seen: about 350 deaths against 20,000-25,000 non-violent deaths of men aged 15-49, which fell by 22 % in 1952 and 12 % in 1953. The reason stays unknown.
