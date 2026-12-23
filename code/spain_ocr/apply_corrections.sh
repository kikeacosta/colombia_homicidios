#!/bin/bash
# apply_corrections.sh <year>: adds agents/y<year>_rows/corrections_<year>.csv (and run_all/extra_<year>.csv
# if present) to run_all/y<year>/manual_<year>.csv as manual cells, and assembles again
W=/c/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/work/spain_ages; y=$1; cd $W/run_all/y$y
R="/c/Program Files/R/R-4.5.2/bin/Rscript.exe"
"$R" ../apply_corrections.R $y $W/agents/y${y}_rows/corrections_$y.csv $W/run_all/extra_$y.csv
"$R" assemble_ages.R $y 2>&1 | grep -E "columns adding|rows adding|printed row|suspect|cross"
