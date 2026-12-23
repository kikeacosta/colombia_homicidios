# Spain: our transcribed national deaths by sex and age (1933-1946) and census populations against the input data of
# the Human Mortality Database (HMD, www.mortality.org, country ESP, file of 20 Feb 2025; free account needed).
# Input (gitignored): SPAIN_DATA/hmd/ESP/InputDB/ESPdeath.txt and ESPpop.txt. HMD took these numbers from the same INE
# volumes, so equality checks our reading, not the registration. Output: printed only.
suppressMessages(library(data.table))
hmd <- file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "hmd/ESP/InputDB")
open100 <- function(a) { n <- suppressWarnings(as.integer(sub("-.*|>", "", a))); fifelse(is.na(n), a, fifelse(n >= 100, "100+", a)) }
d <- fread(file.path(hmd, "ESPdeath.txt"), colClasses = "character")[Year %in% 1933:1946]
# age 0: area 120 leaves out the babies who died in their first 24 hours, as the INE tables of deaths do
d <- rbind(d[Area == "10" & Age != "0" & LDB == "1"], d[Area == "120" & Age == "0"])[, .(hmd = sum(as.numeric(Deaths))), by = .(year = as.integer(Year), sex = c(f = "female", m = "male")[Sex], age = open100(fifelse(Age == "UNK", "unk", Age)))]
o <- fread("data_input/reference/spain_ine_deaths_province_sex_age_1933-1946.csv", encoding = "UTF-8", colClasses = list(character = "age"))
o <- o[, .(ours = sum(deaths)), by = .(year, sex, age = open100(age))]
m <- merge(o, d, by = c("year", "sex", "age"), all = TRUE); stopifnot(!anyNA(m))
cat("deaths 1933-1946, cells (year x sex x age) equal to HMD:", m[, sum(ours == hmd)], "of", nrow(m), "\n"); print(m[ours != hmd, .(year, sex, age, ours, hmd, gap = hmd - ours)])
p <- fread(file.path(hmd, "ESPpop.txt"), colClasses = "character")[Year == "1940" & Area == "30" & Age != "TOT", .(hmd = sum(as.numeric(Population))), by = .(sex = c(f = "female", m = "male")[Sex], age = open100(Age))]
q <- fread("data_input/reference/spain_ine_census_population_province_sex_age_1930_1940.csv", encoding = "UTF-8", colClasses = list(character = "age"))[census == 1940 & age != "total", .(ours = sum(population)), by = .(sex, age = fifelse(age == "over", "100+", open100(sub("\\+", "", age))))]
z <- merge(q, p, by = c("sex", "age"), all = TRUE); stopifnot(!anyNA(z))
cat("census of 1940 without Ceuta and Melilla, cells (sex x age) equal to HMD:", z[, sum(ours == hmd)], "of", nrow(z), "\n"); print(z[ours != hmd])
