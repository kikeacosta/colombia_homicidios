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

## State

- The age table gives deaths by province, sex and single year of age (0 to 110, plus age not stated). There are about 9 double pages per year in 1933-1940, and more in 1941-1946.
- The reader checks every column against its printed total. On the 15-44 pages, 58-92 % of the columns add up without help, depending on the year.
- The rows can also be checked: each province and sex must add up to the totals already transcribed in `data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv`.
- The scripts use relative paths, so run them from a working folder that holds a copy of them.
