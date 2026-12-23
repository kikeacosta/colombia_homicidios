#!/bin/bash
# merge_causes_groups.sh <year>...: copies the agents' manual_<year>.csv (spain_causes2/agents/y<year>)
# to spain_causes2/run/y<year>, assembles, and looks for columns one row off (align_causes.R)
SRC="$(cd "$(dirname "$0")" && pwd)"
B="${SPAIN_DATA:-C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality}/work/spain_causes2"
R="/c/Program Files/R/R-4.5.2/bin/Rscript.exe"; export CAUSES=1
for y in "$@"; do
  cd "$B/run/y$y" || exit 1
  cp "$SRC/assemble_ages.R" .
  # manual2_<year>.csv (columns read again after align_causes.R) replaces the same columns of manual_<year>.csv
  AG="$B/agents/y$y" Y=$y "$R" -e 'library(data.table); y<-Sys.getenv("Y"); f<-file.path(Sys.getenv("AG"),sprintf(c("manual_%s.csv","manual2_%s.csv"),y)); k<-c("pdf_page","side","col"); m<-fread(f[1],encoding="UTF-8",colClasses=list(character=c("age","note"))); if(file.exists(f[2])){b<-fread(f[2],encoding="UTF-8",colClasses=list(character=c("age","note"))); m<-rbind(m[!b,on=k],b[,names(m),with=FALSE])}; stopifnot(!anyDuplicated(m,by=c(k,"row"))); fwrite(m,sprintf("manual_%s.csv",y))' 2>&1 | grep -i error
  echo "== $y"; "$R" assemble_ages.R "$y" 2>&1 | grep -E "columns adding|Error"
  (cd "$SRC/../.." && "$R" code/spain_ocr/align_causes.R "$y" 2>/dev/null)
done
