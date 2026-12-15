# Brief: transcribe violent causes of death by province and sex, Spain, one year (1933, 1934 or 1935)

Accuracy matters more than speed. Every number you write must be what is printed.

## Source
Scanned INE yearly volume D:/data/spain_mortality/ine_historia_<YEAR>.pdf. The text layer of the numbers is not usable; read the page images.
Table "Defunciones clasificadas por provincias, sexo y causas de muerte, según la Nomenclatura internacional detallada": each PDF page is a two-page spread; rows are the 50 provinces in alphabetical order (Alava ... Zaragoza) plus a "TOTALES" row; columns are causes (item numbers in the header), each split into "Var." (men) and "Hem." (women). "»" means zero. Thousands separator is a dot or a space.

Candidate PDF pages (found from the text layer of the headers): 1933: 129, 130, 131 · 1934: 68, 69, 70 · 1935: 65, 66, 67. The homicide items are on the first of these, war wounds, executions, sudden death, ill-defined causes and TOTAL GENERAL on the last. Check neighbouring pages if an item is not there.

## What to transcribe (both sexes, all 50 provinces and the TOTALES row)
Item numbers as printed in that year's header (in 1936-1940 they were the ones below; check them, they may differ):
- 173 "Homicidio por arma de fuego", 174 "Homicidio por instrumento cortante o punzante", 175 "Otros homicidios" (skip infanticide 172)
- 195 "Muerte violenta cuya naturaleza (accidente, homicidio, suicidio) es desconocida"
- 196 "Heridas de guerra" (and any other column whose header mentions guerra)
- 197 "Ejecución en la población civil por los ejércitos beligerantes"
- 198 "Ejecución judicial"
- 199 "Muerte repentina", 200 "Causas no especificadas o mal definidas"
- the "TOTAL GENERAL" column (all causes), with item = "TOTAL GENERAL"
If an item is genuinely absent in this year's list, say so in the report; do not invent zeros.

## Method
- R: "/c/Program Files/R/R-4.5.2/bin/Rscript.exe" (pdftools, magick). Write R scripts with the Write tool (bash heredocs mangle backslashes); run them with Bash. Work in your own folder D:/data/spain_mortality/work/spain_causes/y<YEAR>/ (create it). The 1936 scripts in D:/data/spain_mortality/work/spain_causes/y1936/ (render.R, crops.R, transcribe_1936.R) show what worked; reuse them.
- Render the page at 250-300 dpi and crop narrow vertical strips (the province names plus 1-3 item columns; split top/bottom halves) so digits are legible. Read by eye. Watch the row alignment: scans can be skewed, so make sure each value sits on its province's row.
- Check every column: the sum of the 50 provinces equals the printed TOTALES value. If not, re-read the column at higher zoom. Never alter a value to force a check; if a printed total is genuinely inconsistent, keep the printed values and write a note.
- Also check the TOTAL GENERAL column: men and women by province must equal the deaths by province and sex in C:/Users/kikep/gits/colombia_homicidios/.claude/worktrees/spain-mortality-data-2ef66c/data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv (column deaths, sex male/female, same year; read province_code as character). Report any province where they differ; do not change values.
- Only for 1933, 1934 and 1935 there is a further table "Homicidio. (Rúbrica núm. 41.)" (1933 page 172, 1934 page 112, 1935 page 108), probably homicides by province. If it gives homicides by province and sex, compare its totals with items 173+174+175 (and 172 if it includes infanticide) and report the differences. Do not transcribe it into the output.

## Output
- D:/data/spain_mortality/work/spain_causes/causes_<YEAR>.csv with columns: year, item (as printed, e.g. "173"), item_label (Spanish header text, short), province (as printed; "TOTALES" for the totals row), row (1-50 in printed order, 51 for TOTALES), sex ("male"/"female"), deaths (integer), pdf_page, note. Write it as UTF-8.
- The R scripts you used, in your folder.
- Do not modify anything in the project folder (C:/Users/kikep/gits/...).

## Report back (short)
Items transcribed (number and label), whether every column passed the sum check (which cells you corrected after re-reading), national totals by item and sex, any check against the deaths file that failed, and what the Rúbrica 41 comparison showed.
