# Colombia mortality: homicides from the sex ratio of all-cause mortality

Can the male/female ratio of all-cause mortality predict municipal homicide
rates in Colombia, and why does it work well only after about 1998?

The idea: where violence is high, male mortality rises disproportionately, so
the all-cause sex ratio carries a signal of violent deaths even where cause
coding is poor. This repository builds a municipal model of violent deaths
1985-2017 on that signal, decomposes the sex ratio by cause of death, and
studies why the relationship breaks down in some departments before ~1998.

## Four projects in one repository

The repository has grown into four projects that share code, data and output
folders. Only the script numbers (and the `intl_` prefix) separate them.

![Map of the four projects](figures/00_proyecto/mapa_proyectos.svg)

| Project | What it does | Scripts | Main documents |
|---|---|---|---|
| 1. Demographic reconstruction of Colombia | Population and mortality from the censuses and the 1923-1984 yearbooks: registration completeness (GGB, DDM), comparison with WPP, cohort-component reconstruction, adjusted mortality database | `10`-`14`, `18`, `19` (completeness), `21`-`47`, `50`-`53`, `60`-`63`, `historical/` | `output/mortalidad_colombia/`, `documents/inventario_*` |
| 2. Homicides from the sex ratio of deaths (Colombia) | Two generations: the municipal zero-inflated model 1985-2017 (`07`), and the departmental state-space model 1915-2019 (`65`) with the correction from registered to total homicides (`67`) | `00`-`09`, `15`-`17`, `20`, `65`-`69` | `documents/modelo_homicidios_departamental.md` |
| 3. The model in the Americas | The state-space model of `65` as functions (`70`), applied to Brazil, Mexico, the United States and Ecuador with hidden-block validation; tells where the sex ratio helps (violence above ~10 % of deaths) | `70`-`78`, `86`, `88`-`90`, `116`, `117`, `125` | `documents/reporte_validacion_internacional.md` |
| 4. The Spanish Civil War, 1936-1946 | Violent deaths by province from the excess of male deaths (direct estimator, `80`) and the state-space model (`87`); hunger and violence separated by age and cause in 1940-1942. Data collection (OCR of the INE volumes) is separate from the modelling | modelling: `79`-`85`, `87`, `91`, `93`, `95`-`97`, `99`, `113`, `118`, `119`, `132`, `134`, `135`, `139`, `140`, `141`, `142`, `143`; data: `92`, `94`, `94b`, `98`, `100`-`110`, `spain_ocr/` | `documents/reporte_prueba_ciega_estimador_espana.md` |

How they connect:

- All methods solve the same accounting identity: the male/female ratio of
  all deaths depends on the share of violent deaths, the share of men among
  the victims and the sex ratio of non-violent deaths.
- The reconstruction does not enter the estimation of `65`. It corrects the
  level afterwards: `67` takes registered homicides to totals with a
  completeness index built from the adjusted rates of `42`.
- `70` turns the core of `65` into functions used by the Americas (`72`) and
  by Spain (`87`).
- The comparison of methods (`82`, `86`, `88`, `90`) feeds back into the
  Colombia model: wider backward intervals, the logit version, and the
  periods where the sex ratio adds little (before 1966).

How much each component adds to the whole:
`documents/mapa_proyecto_y_utilidad.md`.

## Findings so far

The pre-1998 failure is a registration-completeness problem concentrated in
the Caribbean departments, not a cause-coding problem. Registered crude death
rates there ran at 1.7-2.8 per 1,000 in the late 1980s against 6.0-6.3 in
Antioquia, Bogotá and Santander, and a generalized growth balance puts adult
completeness at 0.20-0.51 in six Caribbean departments in 1985-95. Ill-defined
causes have a sex ratio near 1.1, not near the ~12 of homicide, so hidden
homicides do not explain the break. Details:
`documents/report_missing_deaths_caribbean_09_2026.html`.
Next steps (testing the under-registration hypothesis with DANE adjusted life
tables and the DDM package): `documents/plan_cleanup_and_underregistration.md`,
Plan B.

## Data

Not versioned (see `data_input/README.md` for the manifest and download links).

| Source | Years | Resolution | Used by |
|---|---|---|---|
| DANE, Estadísticas Vitales, defunciones no fetales (microdata) | 1979-2025 | individual deaths | 01 |
| DANE, municipal population projections by area, sex, age | 1985-2017 | municipality x year x sex x age | 03 |
| DANE, list 105 of causes (CIE-9 / CIE-10), `documents/` | 1979-2025 | code table | 00 |
| UCDP GED v25.1 | 1989-2025 | event | historical module |
| WHO Mortality Database extracts | 1950-- | country | historical module |
| DANE anuarios estadísticos, transcribed | 1923-1984 | department, municipality | historical module |

## Pipeline

Run from the project root with `Rscript run_all.R` (`Rscript` must be on the PATH; needs several GB of RAM for step 01). Packages: see the top of `code/00_setup.R`; `colmaps` comes from GitHub (`remotes::install_github("nebulae-co/colmaps")`). Tested with R 4.5.2.

Session rules are in `CLAUDE.md`; pending work is in `documents/pendientes.md`.

| Script | What it does |
|---|---|
| `00_setup.R` | packages, age recode, cause crosswalk, municipal panel builder |
| `01_load_microdata.R` | reads the 47 yearly files (1979-2025), harmonises layouts |
| `02_summarise_deaths.R` | municipal death counts by sex (and age): 1979-2025 for the mortality database and the descriptives, and a cut 1979-2023 for the estimation scripts, whose WPP inputs end in 2023; Caquetá 1979-1981 moved from code 83 to 18 |
| `03_population.R` | DANE projections to 5-year age groups |
| `04_descriptives.R` | national, department and municipal sex ratios vs homicide rates, 1985-2025 (run 11 and 11b first) |
| `05_municipal_panel.R` | model inputs: sex ratios, violent-death rates |
| `06_excess_deaths.R` | all-cause excess deaths per municipality |
| `07_model_zinb.R` | zero-inflated negative binomial mixed model |
| `08_model_validation.R` | observed vs predicted, maps, level-match statistics |
| `09_sex_ratio_by_cause.R` | cause-specific decomposition of the sex ratio |
| `10_registration_completeness.R` | GGB completeness by department, sex, period; DANE population scaled to WPP (138), as in 18 and 33 |
| `11_shared_dataset.R` | municipal file of deaths by cause group and population, 1985-2025, for sharing; also writes the cut to 2023 that the estimation scripts read |
| `11b_shared_dataset_age.R` | the same by 5-year age group (parquet), 1985-2025 and the cut to 2023 |
| `12_underregistration_test.R` | department-level test: correlation vs completeness |
| `13_extract_dane_lifetables.R`, `14_completeness_dane.R` | DANE conciliated life tables: implied completeness and expected sex ratio |
| `15_model_completeness.R` | municipal model with completeness |
| `16_age_placebo.R` | sex ratio at ages 50-79 (placebo) and 15-44 |
| `17_residence.R` | residence vs occurrence tabulation |
| `18_ddm_completeness.R`, `19_completeness_vs_correlation.R` | DDM completeness (GGB, SEG, hybrid) and its relation to the correlation |
| `65_homicide_backcast_dept.R` | prototype: state-space model of departmental homicides 1915-2019 (15 stable units) combining the sex ratios of deaths at all ages and at ages 15-44 (from 114), anuario homicides (with the counts transcribed in 120 and 121, some of them for a part of the unit), Policía and EEVV; hidden-block validation, and each new count hidden and predicted (`homicide_backcast_new_counts.csv`). The main model is the variant SYC; section 5b compares it with S (all ages only, the main model until December 2026), Y and SY. The intervals of the years without a count of the whole unit are widened with `intl_widen()` of 70 (tested in 123). Run 114 first |
| `66_homicide_munic_1958_1960.R` | prototype: municipal split of the 1958-1960 unit homicides from the sex ratio of deaths over age one, with the shrinkage weight calibrated on EEVV under 1958-60 conditions |
| `67_homicide_underregistration.R` | from registered to total homicides by unit, 1950-2019. Tests how much of the general under-registration reaches homicides (theta, against the Policía), builds a completeness index by unit before 1985, and gives the total of the project rule of 48 (`hom_total_combined`, the reference) and four scenarios for comparison. Needs 42, 47 and 51 |
| `68_backcast_predictive_plots.R` | figure only: redraws the predictive check of 65 (observed against predicted homicides by unit in the hidden blocks, and the readings of 1966-1978) from the tables 60 saves, without fitting the model, for four units and for all 15 units in four pages; units, variants, rate or count and scale are options at the top |
| `69_homicide_benchmark_simple.R` | benchmark: a negative binomial mixed model that distributes the national total of homicides among the units with the sex ratio (the municipal model of 07 one level up), against the state-space model of 65 in the same hidden blocks and with the same information |
| `114_deaths_15_44_unit_panel.R` | deaths at ages 15-44 by unit, year and sex for the 15 units of 65, 1923-1931, 1943-1944 and 1957-2019 (1957 partly estimated), from the printed tables and the EEVV microdata, checked against the printed totals, the WHO file and the deaths of 65; the national share of the victims aged 15-44, and the age and sex of the victims by unit from 1979. Run before 65 |
| `115_backcast_age_comparison.R` | compares the main model of 65 (SYC: sex ratios of all ages and of ages 15-44, with corrected intervals) with S (all ages only), Y and SY (tables of section 5b of 65): error and coverage by hidden block and unit, and 1966-1978 against the Policía, the WHO total and the vital statistics of Santander and Norte de Santander 1974-1975 |
| `123_backcast_interval_test.R` | test of the wider intervals that 65 uses (it fits nothing and checks that 65 applies the rule): applies the correction of 117 to the hidden blocks of 65 with three rules (none, only before the first count, every unit-year without a count), compares coverage and width, estimates b again with the blocks before 1985 and gives the limits of 1915-2019 before and after |
| `70_intl_model_functions.R` | functions only (sourced by 72): the core of the state-space model of 65 for any panel of deaths by unit, year, sex and cause, the hidden-block validation and the simple benchmark of 69 |
| `71_intl_brazil_panel.R` | Brazil: deaths by state, year, sex, age band and cause group, 1979-2020, aggregated from the SIM microdata read in place from `D:/data/brazil_mortality` (1979-1989: national DATASUS `.dbc` files, read with `microdatasus`); Tocantins kept within Goiás so that the 26 units are stable (nothing is copied into the project) |
| `72_intl_validation.R` | validation of the sex-ratio model by state outside Colombia: hidden interior blocks and a 15-year backcast, with deaths of all ages and of ages 15-44, state-space model against the simple benchmark; Colombia 1979-2019 through the same code as a reference |
| `73_intl_mexico_panel.R` | Mexico: deaths by state, year of occurrence, sex, age band and cause group, 1990-2025, from the INEGI dbf files of every year of registration in `D:/data/mexico_mortality` (files by year of registration, re-sorted by year of occurrence; state of occurrence where the residence is unknown) |
| `74_intl_us_panel.R` | United States: deaths by state, year, sex, age band and cause group, 1968-2004, streamed from the NCHS public-use zips in `D:/data/us_mortality` (the public files carry no state from 2005); column positions checked against the published national totals |
| `79_intl_spain_deaths_figure.R` | figure only: Spain 1936-1942, sex ratio of registered deaths by province, from the INE volumes transcribed into `data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv` (checked: men + women = total, provinces = printed totals) |
| `80_intl_spain_excess_male.R` | Spain 1936-1946: violent deaths by province and year estimated from the male deaths above the pre-war (1926-1935) sex ratio, with the share of men among the victims at 0.95 (0.90 as sensitivity) and a range from the peace-year variation; the excess deaths over the 1926-1935 trend split into violent and non-violent |
| `81_intl_spain_literature_check.R` | Spain: the estimate of 80 against the published counts by province (Salas 1977, registered war deaths and Nationalist-zone executions; Espinosa 2008, documented repression) and the national excess deaths of men and women of Ortega and Silvestre (2005); sources in `data_input/reference/spain_literature_deaths_province.csv` and its `_notes.md` |
| `81b_intl_spain_literature_plot.R` | Spain: figure of section 5.1 of the Spain report, our national totals against the published ones and violent deaths 1936-1939 by province against Salas (reads the tables of 80 and 81) |
| `82_intl_blind_test_spain_estimator.R` | blind test of the Spain estimator of 80 where the causes are known (Ecuador, Mexico, Colombia from the EEVV microdata by age, Brazil, United States): violent deaths and the split of the excess estimated from deaths by sex only, against the causes; also the observed share of men among violent deaths and the change of the sex ratio of non-violent deaths. Report: `documents/reporte_prueba_ciega_estimador_espana.md` |
| `83_intl_spain_causes_check.R` | Spain 1936-1942: the excess-male estimate of 80 against the violent causes registered by province and sex (homicide, war wounds, executions; abridged list in 1941-1942), transcribed into `data_input/reference/spain_ine_deaths_province_cause_sex_1933-1942.csv`; share of men among the registered victims (pi) |
| `84_intl_spain_uncertainty.R` | Spain 1936-1946: one 90 % interval for the violent deaths of 80, the excess and its non-violent part, by period, year and province, from 2,000 draws of the pre-war sex ratio (error, year-to-year variation, drift), pi (0.92-0.98) and the expected deaths (trend, coefficients, noise) |
| `85_intl_spain_bombing.R` | Spain 1936-1940: violent deaths with the women killed taken from the registry (at least 3 % of victims) instead of pi = 0.95, and checked against the published bombing deaths by province (`data_input/reference/spain_bombing_deaths_province.csv` and its `_notes.md`); bombings kill both sexes, so pi = 0.95 counts about a fifth of each bombing death |
| `86_intl_three_methods.R` | the three methods in the same hidden blocks of 72: the state-space model, the simple regression and the direct estimator of 80, by unit-year and on unit totals of each block; the direct estimator matches the state-space model only where violence weighs a lot (Colombia) and fails where it weighs little |
| `87_intl_spain_state_space.R` | Spain 1926-1946: the state-space model of 65/70 (logit) on deaths by province and sex, with the violent causes registered in 1933-1946 (1936-1938 from 83; 1941-1946 homicide plus the excess of other violent or accidental deaths) as a floor (the share of violence the registry holds is estimated) and the speed of the non-violent ratio learned in 1926-1935; iterated extended Kalman filter. The pre-war national trend of the ratio is a sensitivity (`SPAIN_TREND=1`, outputs `*_trend.csv`) |
| `88_intl_holdout_2015.R` | one test for every country: violent deaths of 2011-2018 hidden, and the estimates of each method (interpolation, state-space, simple regression, direct) for 2015 by state against the vital statistics |
| `89_intl_maps.R` | maps of registered and estimated violent deaths as % of deaths: the five countries in the most dynamic year of each (from 90, and from 150 in the files ending in `_oos`) and Spain 1936-1939 (from 80, 83, 87); Natural Earth admin-1 boundaries in `data_input/geo/natural_earth/` (not versioned) |
| `90_intl_dynamic_years.R` | observed against estimated violent deaths by state in the most dynamic year of each country, hidden with 5 years on each side (Colombia 1991, Mexico 2011, Brazil 2014, US 1991; Ecuador 2023 as a forecast from 2017); the four methods are refitted on those blocks |
| `91_intl_spain_ages_15_44.R` | Spain 1934-1946: the male excess at ages 15-44 against the other ages, each with its own pre-war sex ratio (1933, 1935), to separate repression (young men) from hunger (children and the old) in 1940-1942; reads the age extract `data_input/reference/spain_ine_deaths_province_sex_age15-44_1933-1946.csv` from the Spain data session, read twice blind (19 cells corrected) |
| `92_spain_cause_groups.R` | Spain data session: deaths by province, sex and 18 cause groups, 1933-1935 and 1939-1946, from the INE volumes (`data_input/reference/spain_ine_deaths_province_cause_groups_sex_1933-1946.csv`) |
| `93_intl_spain_cause_excess.R` | Spain 1934 and 1939-1946: excess deaths by cause group and sex (pre-war trend of the total split with the 1933 + 1935 cause shares), and the male excess inside each cause over its own pre-war sex ratio, which splits the all-cause estimator exactly into the causes where the extra men were registered; reads `data_input/reference/spain_ine_deaths_province_cause_groups_sex_1933-1946.csv` (Spain data session, script 92) |
| `94_spain_national_cause_age.R` | Spain data session: national deaths by cause (43-44 items), sex and age group, 1933 and 1935-1946 (`data_input/reference/spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv`) |
| `94b_spain_data_availability.R` | Spain: chart of which data exist, which are transcribed and used, and which are only in PDF or not online (status written by hand; update when a transcription ends) |
| `95_intl_spain_crisis_sex_ratio.R` | Spain 1926-1946: does a mortality crisis move the sex ratio of the non-violent deaths? Slope of that ratio on the female excess where violence is small (peace 1926-1935, also instrumented; 1936-1940 province-years with little registered violence; 1941-1942 in the least violent provinces), and the excess-male estimate of 80 with the crisis-adjusted ratio |
| `96_intl_spain_cause_age.R` | Spain 1936-1946: excess deaths by cause group, age and sex, and the male excess inside each cause and age over its own pre-war sex ratio, to tell hunger (old men and women too) from hidden violence (men 15-44) inside the non-violent causes; reads `data_input/reference/spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv` (Spain data session, script 94; national only) |
| `97_intl_spain_hunger_violence.R` | Spain 1940-1942: one estimate of violence from the causes by age of 96, comparing the excess of men and women at 15-44 and 45-59 to take hunger out of the non-violent male excess (ratio R of the relative excess of men to women, solved jointly with the hidden violence; R measured at older ages as sensitivity); then the national age shape of each cause applied to the province causes of 93 to split each province into registered violence, hidden violence and hunger |
| `98_spain_ages_second_reading.R` | Spain data session: blind second reading of the province extract of ages 15-44, 1933-1946; compares the two readings and writes the final file once every difference is resolved on the image |
| `104_spain_prison_deaths_war_causes.R` | Spain data session: deaths in prisons by province, 1933-1946, and the violent causes of the detailed list (war, executions, homicide, accidents) for the whole country, 1941-1946, from the INE volumes (`data_input/reference/spain_ine_deaths_prison_province_1933-1946.csv`, `data_input/reference/spain_ine_deaths_violent_causes_detailed_national_1941-1946.csv`) |
| `105_spain_deaths_prison_war_1947_1950.R` | Spain data session: the continuation to 1947-1950 of deaths by province and sex, deaths in prisons by province, and the violent causes of the detailed list (war, executions), from the INE volumes; the totals by province are checked against the INE historical series (`data_input/reference/spain_ine_deaths_province_sex_1947-1950.csv`, `spain_ine_deaths_prison_province_1947-1950.csv`, `spain_ine_deaths_violent_causes_detailed_national_1947-1950.csv`) |
| `106_spain_national_cause_age_1947_1950.R` | Spain data session: the continuation to 1947-1950 of the national deaths by cause (44 items), sex and age group (`data_input/reference/spain_ine_deaths_cause_sex_agegroup_national_1947-1950.csv`) |
| `107_spain_province_cause44_1941_1946.R` | Spain data session: deaths by province, sex and the whole abridged list of 44 causes, 1941-1946; the causes add up to the total of every province and sex (`data_input/reference/spain_ine_deaths_province_cause44_sex_1941-1946.csv`) |
| `108_spain_causes_detailed_1941_1946.R` | Spain data session: national deaths by the detailed list of 200 causes and sex, 1941-1946 (scurvy, pellagra, hunger, war, executions apart), checked against the abridged list (`data_input/reference/spain_ine_deaths_causes_detailed200_national_1941-1946.csv`) |
| `109_spain_province_age_1947_1950.R` | Spain data session: the continuation to 1947-1950 of deaths by province, sex and single year of age, checked against the printed totals, the deaths by province and sex and the causes by age (`data_input/reference/spain_ine_deaths_province_sex_age_1947-1950.csv`) |
| `110_spain_province_cause44_1947_1950.R` | Spain data session: the continuation to 1947-1950 of deaths by province, sex and the 44 causes, checked against the printed totals, the national table by age and the deaths by province and sex (`data_input/reference/spain_ine_deaths_province_cause44_sex_1947-1950.csv`) |
| `99_intl_spain_hunger_ratio_provinces.R` | Spain 1940-1942: the hunger ratio R of 97 measured at 15-44 with the province extract (low-violence provinces, and all provinces controlling for 1936-1940 violence), the province split with each province's own women at 15-44, and 90 % intervals for the violence of 1940-1942 (Poisson noise and resampled provinces) |
| `111_spain_violent_causes_age_1951_1953.R` | Spain data session: violent and accidental deaths (E800-E999) by detailed cause, sex and age, whole country, 1951-1953, checked against the printed totals; war deaths drop to 13 in 1951 and 1952 and come back to 395 in 1953 (`data_input/reference/spain_ine_deaths_violent_causes_detailed_sex_age_national_1951-1953.csv`) |
| `112_spain_who_violent_causes_1951_1979.R` | Spain data session: all deaths and violent and accidental deaths by cause, sex and age, whole country, 1951-1979, from the WHO Mortality Database (ICD-7 and ICD-8 files in `data_input/who_mdb/`); identical to 111 in 1951-1953; late-registered war deaths go on until 1959 (`data_input/reference/spain_who_deaths_violent_causes_sex_age_national_1951-1979.csv`) |
| `118_intl_spain_hunger_ratio_causes.R` | Spain 1939-1942: the hunger ratio R of 97 measured with the causes of 1939-1940 by province, sex and age (table XXIII, 102), by causes, provinces and way of computing the expected deaths, without the maternal deaths that 97 and 99 counted among the women; tests of carrying it to 1941-1942; the violence of 1940-1942 with it (64,600; 90 % interval 59,600-69,200) and the steps from 97. Run before 113 and 119 |
| `119_intl_spain_prison_deaths_provinces.R` | Spain 1933-1950: deaths in prison against the excess of men by province (about 13 % of the excess of 1940-1942; not added to the violence), where they were registered, and the hidden violence of each province with the R of 135 (replaces the split of 99) |
| `132_intl_spain_hunger_war_years.R` | Spain 1936-1939: hunger and disease taken out of the violence of the war years, with the hunger ratio R measured in 1937-1939 (table XXIII): violence 181,000 (90 % interval 178,000-185,000) instead of 193,500; by year and province. Run after 118 and before 113 |
| `134_intl_spain_postwar_reference.R` | Spain 1943-1946: the sex ratio of the non-violent deaths by age, 1926-1960, and a post-war reference (1947-1950): the unexplained excess of men of 1943-1945 disappears and that of 1946 is hunger at 45 and over; violence 1943-1946 29,000 (27,000-33,000) instead of 40,000-45,000. Uses the WHO files for 1951-1960 (not versioned). Run after 132 and before 135 |
| `135_intl_spain_hunger_1946.R` | Spain 1940-1942: the hunger ratio R tested with a second hunger, 1946, when there was little violence, and the normal level of men's deaths corrected with 134: violence 1940-1942 60,200 (90 % interval 56,100-64,000) instead of 64,600; other assumptions 52,000-72,000. Run after 118 and 134 and before 113 and 119 |
| `113_intl_spain_late_registration.R` | Spain 1936-1961: war deaths and executions by year of registration, bounds for the war deaths registered after 1939 and what they imply for the violence of the war and of 1940-1946 (section 4.4 of the Spain report), deaths in prisons, and the male excess by cause of the four provinces above Salas |
| `120_dane_dept_homicide_yearbooks_check.R` | Colombia data: checks the departmental homicides of 1966-1978 transcribed from the DANE yearbooks, registered deaths (causes 148 and 149) of Bogotá, Santander, Norte de Santander, Risaralda and Valle, and the Justice yearbooks 1970-1975, which count persons or offences in criminal proceedings, not deaths (`data_input/historical/dane_anuarios_dept_homicidios_*.csv`, `dane_justicia_homicidios_*.csv`) |
| `121_dane_homicides_1925_1961_check.R` | Colombia data: checks the homicides (registered deaths) transcribed for Bogotá 1925-1961 from the city yearbooks (all editions agree; 1926-1933 not usable) and for the whole country in 1950, and two figures obtained by difference: Valle del Cauca 1959 (995, not 52: the printed column is shifted one row) and Tolima 1961 (420: the page is missing in the scan) |
| `122_dane_causes_age_1951_1952.R` | Colombia data: deaths by the 44 causes, sex and age, whole country, 1951 and 1952, from the DANE yearbook 1951-1952 (tables 50 and 51); checks every row and column against the printed totals, table 45 and the violent causes by department, and writes `data_input/historical/dane_defunciones_causas_edad_1951_1952.csv` |
| `48_violent_rule.R` | functions only, sourced by 30, 42, 47, 50, 53, 67 and 124: the one rule for the under-registration of violent deaths (chosen on 2026-12-29). Registered x completeness^(-theta) until 1997, or the MSE conflict homicides if more, + disappearances, raised to the Policia or Romero-Meisel national count if larger (47), the latter without the suicides it includes. Each department takes the completeness of its unit of 67. After a new run of 65, run 67, 47, 42, 53, 50, 30, 62 and 124, in that order, and 67 once more. Report: `documents/criterio_subregistro_violentas.md` |
| `124_violent_underregistration_options.R` | comparison only: the previous rule of 42 (with 47) and that of 67 for the under-registration of violent deaths, the difference between their national series split into its parts, the evidence on theta (interval by resampling departments, jump of 1998, MSE), and the violent deaths, rates and life expectancy of 1950-2023 under each option. Report: `documents/criterio_subregistro_violentas.md`. Run after 42 and 47; stops if they do not give the option chosen |
| `126_dane_homicide_suspects_1940_1958_check.R` | Colombia data: checks the persons under investigation for homicide by department, 1940-1958, transcribed from two DANE bulletins (suspects, not deaths), and tests whether they can split the national homicides of 1950 among the 15 units: they do about as well as the neighbouring years, not better |
| `127_replicate_romero_meisel_2019.R` | replication of Romero-Prieto and Meisel-Roca (2019, Cuadro 1): homicides plus suicides 1945-1969 from the censuses, the registered deaths by age and a log-cubic model life table; 58,175 deaths in 1949-58 against their 57,737, and 39,662 net of the share of 1945-47 against 39,142; mean error by year 1.5 % (1968 is 13 % above). Reads the ages of 1945-1949 written by 128 |
| `129_romero_meisel_extension_test.R` | test only, nothing enters the series: the method of Romero-Prieto and Meisel-Roca (127) run on 1950-2017 and 1927-1928 with three populations. Close to the paper in 1950-1968 (5 % lower with the corrected censuses), but not usable as an estimator later: the model life table cannot hold the violence of young men and gives fewer deaths at 15-29 than those registered (72 % in 1991 and 61 % in 2010 with the WPP population); 1927-1928 depend on whether the census of 1928 is accepted |
| `130_nonviolent_lifetable_completeness.R` | test only, nothing enters the series: the model life table of 127 fitted to the non-violent deaths, with violence as a second exit from the population, and the completeness at ages 10-49 that follows, 1950-2017, with three populations. On simulated populations it recovers a completeness of 0.80 with an error of 0.03, whatever the violence. On the real data it does not pass the control in any of the 14 sex-period groups: the result depends on the population used (0.66 to 0.96 for men in 2006-2017). The completeness of 42 is kept. Needs `data_inter/ddm_census_inputs.rds` from 22 |
| `131_census_jumps_coverage.R` | test only, nothing enters the series: reads the jumps of the completeness of 130 at each census as changes of census coverage, with the level of NRC 1982. On simulated populations the error of the completeness falls from about 0.20 to 0.04 (the 95 % intervals hold the truth in 78-88 % of the years). On the real data the census and WPP populations agree within 0.03, and the completeness at 10-49 of 1969-1977 is 0.78 for men and 0.75 for women, against 0.92 and 0.94 in 42; no variant exceeds 0.82. The 1973 coverage comes out 0.04-0.06 below the post-census survey. Needs `data_inter/ddm_census_inputs.rds` from 22 |
| `133_dept_mortality_adjusted_1951_1964.R` | mortality adjusted component by component for 15 units by sex and age, 1951-1964 (as 50 for 1985-2023). Relative completeness = average of the index of 67 and a growth balance 1951-1964 open to migration (birthplace tables); national level of 42; under five from two child-mortality indices with the registered deaths as floor; violent deaths of option C. Ages of 1951-1956 estimated by raking. Run after 42 and 67 |
| `137_dept_mortality_adjusted_1965_1984.R` | the adjustment of 133 for 1965-1984, between 133 and 50: index of 67 moved by half its gap with growth balances of 1951-1964, 1964-1973, 1973-1985 and 1985-1995; 12 unit-years with departments missing from the tables are completed. Measures the joints, which are not forced: up to 1.3 years of e0 in 1964 and 1.8 in 1985. Needs the migration tables of the main folder; run after 42, 50, 67, 133 and 136 |
| `136_dept_growth_balance_open.R` | growth balance open to migration for the 29 units of 50, 1985-1995, 1995-2005 and 2005-2015: completeness relative to the country, the second measure that 50 averages with Adair-Lopez (33). Needs the migration tables of the main folder; run after 33 and before 50 |
| `138_population_to_wpp.R` | function (sourced by 10, 18, 33, 50 and 136): scales DANE's population by department to WPP 2024 by year, sex and age; DANE has 400 thousand people at 80+ in 1985 and WPP 158 |
| `139_intl_spain_late_registration_provinces.R` | Spain 1940-1961: the 42,600 war deaths registered after 1939 shared out by province, from the deaths above the usual accidents in "other violent or accidental deaths"; blind test in 1939-1940 (16-22 % in the wrong province, 45 % if shared equally); ten provinces hold 65 %; the gap with Salas is mostly in his executions, and his figure for the Nationalist zone almost surely holds the 22,641 judicial executions of 1939-1950. Run after 113 |
| `140_intl_spain_displaced_provinces.R` | Spain 1936-1939: the population of each province followed with two independent series, cancer deaths and births, to separate more people from higher mortality in the non-violent excess: about a third of it was more people in Jaén, Almería, Murcia and Alicante; Madrid rises; the impossible negative excesses of the provinces cut by the front disappear. Country totals and violence do not change. Run after 80 |
| `141_intl_spain_late_homicides.R` | Spain 1940-1946: how many of the homicides and executions registered after the war were deaths of the war, rubric by rubric (zone, counts by name, sex, age, province). Most of the homicides were victims of the Republican zone; the judicial executions are nearly all postwar where it can be checked. The violence of the war is 239,000 (225,000-250,000) instead of 220,000-260,000. Run after 139 |
| `142_intl_spain_hunger_age_profile.R` | Spain 1939-1942: hunger and hidden violence told apart by the shape of the male excess with age (5-69): hunger follows a smooth curve, violence a peak at 20-45. The violence of 1940-1942 is 55,500 or 61,200 depending on the curve, so the 60,200 of 135 stands and its high end falls from 72,000 to 69,000; no clear peak in 1941; in 1940 the hidden violence is in the ill-defined deaths. Run after 119 and 135 |
| `143_intl_spain_hidden_war_years.R` | Spain 1936-1939: the peak of young men in the non-violent causes, split into disease of barracks and camps (12,400 men, with the ages of soldiers) and suspect causes (6,700 men; the ill-defined have the ages of the executed). Counting only the suspect causes the violence is 179,000-180,000, so the 181,000 of 132 stands. About 1 minute. Run after 132 |
| `144_bol314_deaths_estimated_1973.R` | transcription and checks of three tables of DANE's Boletín 314 (1977): deaths of 1973 registered and estimated by department (four estimates), infant deaths, and Bayona's life tables of 1964 and 1973 |
| `145_completeness_1973_against_dane.R` | test only, nothing enters the series: the completeness of 42 and of 131 in 1973 against the estimates of 144, for the nation, by age and by unit. At 10-49 Bayona's table implies 0.90 (men) and 0.86 (women), between 42 (0.95, 0.96) and 131 (0.78, 0.74); in 1964 it agrees with 42. Run 144 first |
| `146_intl_backcast_bias.R` | test, five countries: where the error of the backcasts comes from and what reduces it. The drift of each unit's non-violent sex ratio, not the national one, is the problem; a trend does not help; estimating at ages 15-44 and scaling to all ages lowers the error from 21 to 12 % in Colombia and from 33 to 15 % in Brazil. Run 72 and 114 first; `INTL_REUSE=1` skips the fits |
| `147_intl_from_ages_15_44.R` | the version from the ages 15-44 (146) in the main tables of the international validation: errors against the other methods in the cells of 125, its own intervals and their correction, annual changes and the most dynamic year. Run 72, 114, 116, 125 and 146 first; about 1 minute, `reuse` skips the fits |
| `148_intl_methods_ages_15_44.R` | the three methods with the same information: the regression and the direct estimator of 125 also from the ages 15-44, and the state-space model without the sex ratio. About 40 % of the advantage over the regression between known years came from the age; in backcasts they tie. Run 72, 114, 125 and 147 first; about 1 minute, `reuse` skips the fits |
| `149_intl_spain_ratio_15_44_drift.R` | Spain: how far the sex ratio of the non-violent deaths at ages 15-44 moves in the years the estimates span, measured in the five American countries, and what that does to 91, 132 and 135. The range of the test by age falls to 53,000-80,000; the final figures barely move. Run 72, 91, 97, 132 and 135 first; about 30 seconds |
| `150_intl_report_sections_15_44.R` | sections 6.2 to 6.6 of the international report out of sample and with the version from the ages 15-44: error by unit and by block, the year of the largest change with all the methods of 125 (fitted here), and the figures (files ending in `_oos`). Run 72, 116, 125 and 147 first; 89 afterwards for the maps; under 1 minute |
| `151_colombia_covid.R` | violence and an epidemic at the same time: the violent deaths of Colombia 2020-2021 hidden and estimated out of sample with the methods of 125 and 147, with a version from the ages 15-29 and without the deaths coded as COVID, against pairs of ordinary years; Mexico and Ecuador with what 72 has. Run 01, 72 and 114 first; 4 to 7 minutes, or seconds with `reuse` |
| `76_intl_us_wonder_panel.R` | United States 1968-2020 by state and year for 72: microdata of 74 to 2004 and CDC WONDER tables from 2005 (state totals of violent deaths without sex, so that no suppressed count can be derived); narrow definition of violent deaths (no undetermined intent); states with suppressed counts dropped |
| `77_intl_ecuador_panel.R` | Ecuador: deaths by province, year, sex, age band and cause group, 1990-2024, from the INEC SPSS files in `D:/data/ecuador_mortality`; the provinces created after 1990 stay within their province of origin (21 stable units) |
| `75_intl_brazil_top4_figure.R` | figure only: observed and predicted violent deaths in the four Brazilian states with the highest share of violent deaths |
| `116_intl_out_of_sample.R` | the hidden blocks of 72 (and the dynamic years of 90) fully out of sample: the violent deaths of the hidden years are erased and all the parameters, the share of men among the victims and the national non-violent sex ratio are estimated again without them; error and coverage against the published version, and the changes from one year to the next |
| `117_intl_interval_calibration.R` | wider intervals for the backcast, growing with the distance to the nearest known year, calibrated on some countries and evaluated on the one left out (and on states left out); the result is `intl_widen()` in 70, which nothing applies by default |
| `125_intl_three_methods_out_of_sample.R` | the three methods of 86 and the common block 2011-2018 of 88 fully out of sample, all with the same information in the same cells (nothing of the hidden years, or only the national total); differences of error between methods with 95 % intervals from resampling whole states within each country; comparison with the published figures. Run after 72, 86, 88 and 116; `reuse` as argument repeats only the analysis |
| `128_dane_homicide_suicide_age_1945_1949.R` | Colombia data: suicides (causes 163-164) and homicides (165-168) by sex and age, whole country, 1945-1949, from the DANE yearbooks; checks every row against its printed total and each year against the summary of 44 causes, and writes `data_input/historical/dane_homicidios_suicidios_edad_1945_1949.csv` |
| `experimental/model_spatial.R` | spatial random-effect variant (not used for results) |
| `historical/` | 1923-1984 series, WHO and UCDP comparisons; see its README |

## Model

The dependent variable is violent deaths (DANE list 105 codes 101 homicide,
102 undetermined intent, 103 legal intervention) per municipality-year. The
model is a negative binomial with zero inflation, with log population as
offset and random intercepts for department and municipality. Covariates:
log all-cause sex ratio, log excess all-cause mortality, the department
violent-death rate interacted with the municipality's population share, and
a standardised all-cause crude death rate. Predictions are rescaled so
municipal totals match department totals each year.

## Completeness analysis

Generalized growth balance (Hill 1987) by department, sex and 10-year window,
plus an annual coverage index (natural-cause age-standardised rate relative to
the national one) anchored to the GGB levels. Caveats: GGB assumes no net
migration; population is DANE's projection, not a census count, so the result
is completeness relative to that projection.

## Outputs

- `output/deaths_pop_munic_1985_2025.csv.gz`: deaths by cause group (all causes, homicide, undetermined intent, legal intervention, suicide, accident, residual) and population by year, municipality and sex. **Start here if you only need the data.** Read `output/deaths_pop_munic_dictionary.md` first. The `_2023` version is the same file without 2024 and 2025, kept for the estimation scripts.
- `output/homicide_estimates_munic_1985_2017.csv.gz`: observed and model-estimated violent deaths and rates by municipality-year, with prediction intervals.
- `output/tables/completeness_ggb.csv`, `completeness_deptos.csv`: death-registration completeness by department.
- `figures/`: figures produced by the scripts.

## Known limitations

- Deaths are tallied by place of occurrence and population by residence.
- Department-level completeness is a floor on the correction; municipal
  completeness varies within departments.
- The 1998 death certificate and ICD-10 introduction coincide with the
  coverage jump, so the two cannot be separated with these data alone.

## Licence and citation

Code: MIT (`LICENSE`). Derived tables, figures and transcribed historical
series: CC-BY 4.0 (`LICENSE-DATA`). Cite as: Acosta E. Colombia mortality:
homicides from the sex ratio of all-cause mortality. 2026.
