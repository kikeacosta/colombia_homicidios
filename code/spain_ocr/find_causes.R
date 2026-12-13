# Pages of the table "Defunciones clasificadas por provincias, sexo y causas"
# in each volume, from the PDF text layer (poor, but the province names and
# the word "causas" survive): Rscript find_causes.R 1933 1934 ...
library(pdftools)
dir <- Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality")
for (y in as.integer(commandArgs(TRUE))) {
  tx <- pdf_text(file.path(dir, sprintf("ine_historia_%d.pdf", y)))
  hit <- which(grepl("(?i)alava|álava", tx, perl = TRUE) & grepl("(?i)zaragoza", tx, perl = TRUE) & grepl("(?i)causa|nomenclatura|tuberculosis|neumon|gripe", tx, perl = TRUE))
  cat(y, "| pages", length(tx), "| provinces + cause words:", paste(hit, collapse = " "), "\n")
  for (p in hit) { m <- regmatches(tx[p], gregexpr("(?i)(tuberculosis|gripe|neumon[ií]a|c[aá]ncer|senilidad|suicidio|homicidio|tifus|tifoidea|diarrea|pelagra|apoplej[ií]a|hemorragia cerebral|coraz[oó]n|accidente|repentina|mal definidas|no especificadas|total)", tx[p], perl = TRUE))[[1]]
    cat("   p", p, ":", paste(head(unique(tolower(m)), 10), collapse = ", "), "\n") }
}
