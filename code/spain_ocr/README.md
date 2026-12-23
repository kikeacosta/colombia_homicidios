# Spain INE volumes: digit reader for the tables of deaths

These are prototype scripts. They read the scanned yearly volumes of the INE (*Movimiento natural de la población de España*, 1933-1946) in `data_input/spain_mortality/` of the main checkout (`C:/Users/kikep/gits/colombia_homicidios`, not versioned; set `SPAIN_DATA` to use another folder). Their working copies, with the intermediate `.rds` files and logs, are in `data_input/spain_mortality/work/`. Until 2026-11-25 they lived in `D:/data/spain_mortality/`, an external drive that kept disconnecting.

| File | What it does |
|---|---|
| `ocr2.R` | Core of the reader. It renders a page, finds the grid of columns and rows, splits cells into digits (connected components), and classifies digits with kNN on 12×16 block features. It also does adaptive binarisation and the ditto sign. `OLDSTYLE=1` switches to old-style figures (1941 on). |
| `glyphs.R` | Feature extraction for the digit glyphs. |
| `step1.R` | Reads the cells of a year: `Rscript step1.R <year> <pages,comma,separated> tess`. Writes `cells_<year>_<page>_<side>.rds`. |
| `step2.R` | Trains the classifier on the year's glyphs: `Rscript step2.R <year>`. Writes `train_<year>.rds`. |
| `step4.R` | Self-training against the printed column totals and one-digit repairs: `Rscript step4.R <year>`. Writes `read_<year>.rds` and reports the columns that add up, are open or were repaired. |
| `assemble.R`, `review.R` | Assemble the cells into a table and list the cells to review. |
| `run_all.sh` | Runs steps 1, 2 and 4 for the 15-44 pages of every year (page numbers per year inside). |
| `find_age2.R` | Finds the pages of the table "Defunciones clasificadas por edades y provincias" in each volume, from the PDF text layer. |
| `merge_causes.R`, `causes_agent_brief.md`, `causes_agent_brief_1933-1935.md` | Merge and check the violent causes by province and sex for 1933-1942, which agents transcribed from the page images (1936-1942 with the first brief, 1933-1935 with the second). This is the source of `data_input/reference/spain_ine_deaths_province_cause_sex_1933-1942.csv`. Run it from the project root. Every column adds up to its printed total. The all-causes column matches the deaths by province and sex in every year that prints it. The 1934 volume has no all-causes column in this table, so 1934 has 9 items. In 1933-1935 the homicide items 172-175 add up to the separate table "Homicidio (Rúbrica núm. 41)"; in 1934 they also match it province by province. |
| `census_pages.R`, `census_agent_brief.md` | Page images and brief for the 1930 and 1940 censuses (population by province, sex and age); assembled by `code/100_spain_census_population.R`. |
| `prov_age_cause_pages.R`, `prov_age_cause_agent_brief.md` | Page images and brief for table XXIII, deaths by province, sex, age group and cause (abridged list of 43 causes, one double page per cause, 1933-1940); assembled by `code/102_spain_province_age_cause.R`. |
| `births_pages.R`, `births_agent_brief.md`, `births_check.R` | Births by province 1933-1946 (tables I, III, V); assembled by `code/103_spain_province_births.R`. |
| `prov_age_cause_check.R` | Checks that table: columns, rows, and the province totals against the detailed list of causes, which was read apart. |

## State

- The age table gives deaths by province, sex and single year of age (0 to 110, plus age not stated). There are about 9 double pages per year in 1933-1940, and more in 1941-1946.
- The reader checks every column against its printed total. On the 15-44 pages, 58-92 % of the columns add up without help, depending on the year.
- The rows can also be checked: each province and sex must add up to the totals already transcribed in `data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv`.
- The scripts use relative paths, so run them from a working folder that holds a copy of them.

## All ages (2026-12-18)

Years 1933-1946 are read for every age, in `work/spain_ages/run_all/y<year>` (copies of `run/y<year>`, which is left as the 15-44 reading made it). The steps:

| File | What it does |
|---|---|
| `make_todo.R` (without the age argument) | Lists every column the reader did not close, plus the last half pages, for the agents (`agents/y<year>_all`, brief `age_agent_brief.md`). |
| `merge_assemble.sh <year>` | Copies `run/y<year>` to `run_all/y<year>`, adds the agents' `manual_<year>.csv` to the earlier manual cells (where both have a cell, the earlier, double-read one is kept) and runs `assemble_ages.R`, which checks columns and rows. |
| `rows_agent_brief.md` | Brief for the agents that read again, on the image, the province x sex rows that do not add up (`agents/y<year>_rows`). The machine "repair" can hide errors: when it misreads a printed column total, it changes a cell to match it, and the column seems to add up. Only the row check finds these. |
| `align_check.R <year>` | Finds columns that add up but sit one row off against the provinces (compared with the province totals, as read and shifted one row); written to `misaligned_<year>.csv` for the row agents. Very sparse columns give false alarms. |
| `apply_corrections.sh <year>`, `apply_corrections.R` | Add the agents' `corrections_<year>.csv` (and `run_all/extra_<year>.csv`) as manual cells and assemble again. |
| `ref1544.R <years>` | Compares ages 15-44 with the published double-read file and writes `extra_<year>.csv` for the cells that differ. |
| `extract_ages_all.R` | Writes `data_input/reference/spain_ine_deaths_province_sex_age_1933-1946.csv` with its checks (see its `_notes.md`). |

`strip.R` labels rows from the cells files; on several pages those grids lost the top rows, so the labels are off by 1 to 9 rows. The agents counted provinces from Álava.

## Ages 1947-1950 (2026-12-23)

`run_ages.sh` and `age_layout.csv` also cover 1947-1950. The reader fails on 1947 (too few cells labelled to train it) and reads 1948 badly (two styles of figures), so both years were read by eye. In 1949 and 1950 it closed about half of the columns, but on three pages it had moved columns one position. The figures are kept in `code/109_spain_province_age_1947_1950.R`, not in the working folder.

## Cause groups, after the agents (2026-12-19)

`merge_causes_groups.sh <year>...` puts the agents' `manual_<year>.csv` in `spain_causes2/run/y<year>`, assembles, and runs `align_causes.R`. Causes have no row check (only some rubrics are read), and a column whose cells sit one row off still adds up. `align_causes.R` compares each rubric with its own pattern by province in the other years, as read and shifted one row, and the violent causes cell by cell with `spain_ine_deaths_province_cause_sex_1933-1942.csv`, which agents read apart. It also lists columns equal to a neighbour or far from the same rubric in the other years: the reader can take the dotted leaders for a column, and then its columns hold the neighbouring ones. Both errors appeared in 1937 and 1938. The columns left to the machine are then compared with the print (`verify_totals_causes.R`), and the wrong ones read again into `manual2_<year>.csv`, which replaces them. In 1936-1938 the comparison found 78 wrong columns of 166 left to the machine (37 of 57, 31 of 79, 10 of 30); all were read again and add up. The years already published, 1933-1935 and 1939-1946, show none.
