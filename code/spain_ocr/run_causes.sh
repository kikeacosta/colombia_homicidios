#!/bin/bash
# Reads the cause-of-death table (province x sex x rubric) of the given years
# with the digit reader, from the maps the agents made
# ($SPAIN_DATA/work/spain_causes2/y<year>/causes_layout_<year>.csv):
#   bash run_causes.sh 1933 1940 ...
# Each year runs in $SPAIN_DATA/work/spain_causes2/run/y<year>. The reader is
# the one of the age table; its layout file is the causes map, with the rubric
# numbers in place of the ages. Every column is checked against its printed
# total for Spain; the row check by province does not apply (CAUSES=1).
SRC="$(cd "$(dirname "$0")" && pwd)"
BASE="${SPAIN_DATA:-C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality}/work/spain_causes2"
R="/c/Program Files/R/R-4.5.2/bin/Rscript.exe"
export CAUSES=1
for y in "$@"; do
  d="$BASE/run/y$y"; mkdir -p "$d"; cp "$SRC"/{ocr2.R,glyphs.R,step1.R,step2.R,step4.R,strip.R,assemble_ages.R,normalize_layout.R} "$d"/; cd "$d" || exit 1
  # the maps may have Windows line ends or quoted fields: written again plain
  "$R" normalize_layout.R "$BASE/y$y/causes_layout_$y.csv" "$d/age_layout.csv" 2>/dev/null
  cd "$d" || exit 1
  # old-style figures in 1933 and 1938-1946 (figure_style.R)
  case "$y" in 1934|1935|1936|1937) export OLDSTYLE=0 ;; *) export OLDSTYLE=1 ;; esac
  n_auto=$(awk -F, -v y="$y" '$1 == y && $6 == "auto"' age_layout.csv | wc -l)
  n_have=$(ls cells_${y}_*.rds 2>/dev/null | wc -l)
  if [ "$n_have" -lt "$n_auto" ]; then
    "$R" step1.R $y tess 2>&1 | grep -v "built under\|^Warn\|diacritics" > step1_$y.log
  fi
  "$R" step2.R $y 2>&1 | grep -E "LOO|cells|Error|glyphs" > step2_$y.log
  "$R" step4.R $y 2>&1 | grep -v "built under\|^Warn" > step4_$y.log
  "$R" assemble_ages.R $y 2>&1 | grep -v "built under\|^Warn" > assemble_$y.log
  echo "$y: $(grep 'columns adding' assemble_$y.log)"
done
echo ALL DONE
