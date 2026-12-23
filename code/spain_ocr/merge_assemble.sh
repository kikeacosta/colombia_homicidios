#!/bin/bash
# merge_assemble.sh <year>: copies run/y<year> to run_all/y<year>, adds the agent's
# manual_<year>.csv (agents/y<year>_all) to the earlier manual cells, and assembles
W=/c/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality/work/spain_ages; y=$1; N=$W/run_all/y$y
R="/c/Program Files/R/R-4.5.2/bin/Rscript.exe"
rm -rf $N; mkdir -p $N; cp $W/run/y$y/* $N/ 2>/dev/null; cd $N
AG=$W/agents/y${y}_all Y=$y "$R" -e 'library(data.table); y<-Sys.getenv("Y"); a<-fread(sprintf("manual_%s.csv",y)); b<-fread(file.path(Sys.getenv("AG"),sprintf("manual_%s.csv",y))); k<-c("pdf_page","side","col","row"); cat("previous",nrow(a),"new",nrow(b),"overlap",nrow(merge(a,b,by=k)),"\n"); d<-merge(a,b,by=k); if(nrow(d)) cat("overlap differing:",sum(d$deaths.x!=d$deaths.y),"(earlier, double-read cells kept)\n"); fwrite(rbind(a,b[!a,on=k][,names(a),with=FALSE]),sprintf("manual_%s.csv",y))'
"$R" assemble_ages.R $y 2>&1 | grep -E "columns adding|rows adding|printed row|suspect|cross"
