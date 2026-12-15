# Writes a layout map again as a plain CSV (no quotes, Unix line ends), so the
# shell scripts can read it: Rscript normalize_layout.R <in.csv> <out.csv>
a <- commandArgs(TRUE)
data.table::fwrite(data.table::fread(a[1]), a[2], quote = FALSE)
