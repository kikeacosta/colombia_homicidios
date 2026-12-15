# Brief: map the cause-of-death table of one year (pages, rubrics, columns)

You map; you do not transcribe numbers. A machine reader will read the columns you map, and other agents will transcribe what it cannot close. Accuracy of the map matters: a wrong column number puts a death under the wrong cause.

## Source
Scanned INE yearly volume `C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/ine_historia_<YEAR>.pdf`. The table is "Defunciones clasificadas por provincias, sexo y causas de muerte":
- 1933-1940: the detailed international list (Nomenclatura internacional detallada, about 200 numbered rubrics). Each PDF page is a two-page spread (left half and right half). Rows are the 50 provinces (Álava ... Zaragoza) plus TOTALES. Each rubric has two columns, "Var." (men) then "Hem." (women). The header gives the rubric number and its text. The last spread usually has a "TOTAL GENERAL" column (all causes), possibly with a third "Total" column.
- 1941-1943: the abridged list (numbered rubrics, about 44), one table page per PDF page, columns "V." and "M." (or "H.").

Approximate PDF pages (from the text layer; check neighbours, and make sure you are on the table by province and sex, not on a table by age or by month that may follow it):
1933: about 112-131 · 1934: about 51-70 · 1935: about 48-66 · 1939: about 53-71 · 1940: about 51-68 · 1941, 1942, 1943: about 94-102.

## Groups to map
Assign each rubric that belongs to one of these groups (record every such rubric on its own line; the analyst may regroup later):
1. total of all causes (the TOTAL GENERAL column)
2. violent deaths: homicide (by firearm, cutting instrument, other), war wounds and other war deaths (bombing, gases), executions (by the belligerent armies, judicial)
3. suicide (all rubrics, every means)
4. accidents and other violent or accidental deaths (every accident rubric, violent death of unknown nature, infanticide: give these last two a note)
5. sudden death
6. ill-defined or unspecified causes
7. diseases of the heart
8. other diseases of the circulatory system (including cerebral haemorrhage, apoplexy, embolism and thrombosis of the brain, arteries, veins)
9. tuberculosis of the respiratory system
10. other tuberculosis (meninges, intestines, bones, skin, disseminated, etc.)
11. typhus (exanthematic typhus)
12. typhoid and paratyphoid fever
13. influenza (gripe)
14. pneumonia, bronchopneumonia and bronchitis (acute and chronic)
15. diarrhoea and enteritis
16. nutritional deficiencies and avitaminoses (pellagra, rickets, scurvy, beriberi, inanition, cachexia, other deficiencies)
17. senility
18. cancer and other malignant tumours (all sites)
If a rubric fits a group only loosely, map it and say why in `note`. If a group has no rubric in your year, say so in the report.

## Method
- R: `"/c/Program Files/R/R-4.5.2/bin/Rscript.exe"` (pdftools, magick). Write R scripts with the Write tool (bash heredocs mangle backslashes). Work only in your folder.
- Render pages at about 70-90 dpi to see the layout; crop the header band at 200-300 dpi to read rubric numbers and texts. View images with the Read tool.
- For each half page (spread) or page that holds at least one mapped rubric, count its numeric columns from left to right, starting at 1 with the first "Var."/"V." column after the province names. Record which column numbers each mapped rubric occupies.

## Output (in your folder)
1. `causes_layout_<YEAR>.csv`: `year,pdf_page,side,ages,n_cols,mode` — one line per half page (`left`/`right`) or page (`page`) that holds a mapped rubric. `ages` = the rubric numbers of ALL rubrics on that half page in printed order, separated by `;` (use `total` for TOTAL GENERAL). `n_cols` = number of numeric columns on that half page (normally 2 × rubrics; 2 × rubrics + 1 if TOTAL GENERAL has a third column). `mode` = `auto`.
2. `items_<YEAR>.csv`: `year,item,item_label,group,pdf_page,side,col_men,col_women,note` — one line per mapped rubric (`item` as printed, `item_label` the Spanish header text, short; `group` 1-18).
3. A short `notes_<YEAR>.md`: pages of the table, anything odd (rubrics split across pages, unreadable headers, renumbered list).

## Report back (under 150 words)
Pages of the table, number of mapped rubrics per group, any group with no rubric, anything uncertain.
