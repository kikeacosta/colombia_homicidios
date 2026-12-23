#!/bin/bash
# Reads the whole age table of the given years, as laid out in age_layout.csv:
#   bash run_ages.sh 1933 1934 ...
# Each year runs in its own folder $WORK/y<year> (default WORK =
# $SPAIN_DATA/work/spain_ages/run, SPAIN_DATA default data_input/spain_mortality), with a copy of the scripts.
# PROJ is the repository holding data_input/reference (row check).
SRC="$(cd "$(dirname "$0")" && pwd)"
WORK="${WORK:-${SPAIN_DATA:-C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality}/work/spain_ages/run}"
R="/c/Program Files/R/R-4.5.2/bin/Rscript.exe"
for y in "$@"; do
  d="$WORK/y$y"; mkdir -p "$d"; cp "$SRC"/{ocr2.R,glyphs.R,step1.R,step2.R,step4.R,review.R,strip.R,assemble_ages.R,age_layout.csv} "$d"/
  cd "$d" || exit 1
  # old-style figures (0, 1, 2 short) in these volumes, from figure_style.R:
  # 1933 and 1938-1946 (1948 mixes both); 1934-1937, 1947, 1949 and 1950 print lining figures
  case "$y" in 1934|1935|1936|1937|1947|1949|1950) export OLDSTYLE=0 ;; *) export OLDSTYLE=1 ;; esac
  # half pages already read are kept, so a stopped run can be resumed
  n_auto=$(awk -F, -v y="$y" '$1 == y && $6 == "auto"' age_layout.csv | wc -l)
  n_have=$(ls cells_${y}_*.rds 2>/dev/null | wc -l)
  if [ "$n_have" -lt "$n_auto" ]; then
    "$R" step1.R $y tess 2>&1 | grep -v "built under\|^Warn\|diacritics" > step1_$y.log
  fi
  "$R" step2.R $y 2>&1 | grep -E "LOO|cells|Error|glyphs" > step2_$y.log
  "$R" step4.R $y 2>&1 | grep -v "built under\|^Warn" > step4_$y.log
  "$R" assemble_ages.R $y 2>&1 | grep -v "built under\|^Warn" > assemble_$y.log
  echo "$y: $(grep -A3 'by status' step4_$y.log | tail -2 | tr '\n' ' ') | $(grep 'rows adding' assemble_$y.log)"
done
echo ALL DONE
