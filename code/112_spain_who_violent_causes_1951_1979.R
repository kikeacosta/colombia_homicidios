# Spain 1951-1979 (WHO Mortality Database): all deaths and violent and accidental deaths by
# cause (abbreviated list A), sex and age, whole country, by year of registration
#
# Input: the raw files of the WHO already used by 21 for Colombia, morticd07.zip (ICD-7, Spain
# 1951-1967) and morticd08.zip (ICD-8, Spain 1968-1979), in data_input/who_mdb/ (not versioned).
# Spain is country 4280. Codes and ages from the WHO documentation in the same folder.
# The script stops if the ages do not add up to the total, if the 150 causes do not add up to
# all deaths, or if 1951-1953 differ from the INE volume transcribed in 111.
# Output, in data_input/reference/, with its _notes.md:
#   spain_who_deaths_violent_causes_sex_age_national_1951-1979.csv
suppressMessages(library(data.table))
ref <- "data_input/reference/"
# the second path is the main folder seen from a git worktree (.claude/worktrees/<name>)
who <- Filter(dir.exists, c("data_input/who_mdb", "../../../data_input/who_mdb"))
if (!length(who)) stop("data_input/who_mdb not found: download morticd07.zip and morticd08.zip from the WHO Mortality Database")
who <- who[1]

ages <- c("0", "1", "2", "3", "4", "5-9", "10-14", "15-19", "20-24", "25-29", "30-34", "35-39", "40-44", "45-49",
          "50-54", "55-59", "60-64", "65-69", "70-74", "75-79", "80-84", "85+", "unknown")
rd <- function(z, member, icd) {
  tmp <- tempfile("who"); on.exit(unlink(tmp, recursive = TRUE))
  x <- fread(unzip(file.path(who, z), member, exdir = tmp), colClasses = "character")
  x <- x[Country == "4280" & Sex %in% c("1", "2")]
  # age format 01, open interval 85+ for Spain: columns 24 and 25 (90 and over) stay empty
  n <- paste0("Deaths", 1:26)
  x[, (n) := lapply(.SD, function(v) fcoalesce(as.integer(v), 0L)), .SDcols = n]
  stopifnot(x$Frmat == "01", x$Deaths24 == 0, x$Deaths25 == 0, !duplicated(x[, .(Year, Cause, Sex)]))
  x <- x[grepl("^A[0-9]{3}$", Cause), c("Year", "Cause", "Sex", n[c(1:23, 26)]), with = FALSE]
  setnames(x, c("year", "cause_no", "sex", "total", ages))
  x[, `:=`(icd = icd, year = as.integer(year), sex = c("male", "female")[as.integer(sex)])]
}
d <- rbind(rd("morticd07.zip", "MortIcd7", 7L), rd("morticd08.zip", "Morticd8", 8L))

# ---- checks inside the WHO files ----
stopifnot(identical(sort(unique(d$year)), 1951:1979), d$total == rowSums(d[, ..ages]))
k <- merge(d[cause_no == "A000", .(year, sex, total)], d[cause_no != "A000", .(sum = sum(total)), by = .(year, sex)])
stopifnot(nrow(k) == 58, k$total == k$sum)

lab <- fread(text = "icd|cause_no|icd_codes|cause_label|group
7|A138|E810-E835|Motor vehicle accidents|accident
7|A139|E800-E802, E840-E866|Other transport accidents|accident
7|A140|E870-E895|Accidental poisoning|accident
7|A141|E900-E904|Accidental falls|accident
7|A142|E912|Accident caused by machinery|accident
7|A143|E916|Accident caused by fire and explosion of combustible material|accident
7|A144|E917, E918|Accident caused by hot substance, corrosive liquid, steam, and radiation|accident
7|A145|E919|Accident caused by firearm|accident
7|A146|E929|Accidental drowning and submersion|accident
7|A147|E910, E911, E913-E915, E920-E928, E930-E962|All other accidental causes|accident
7|A148|E963, E970-E979|Suicide and self-inflicted injury|suicide
7|A149|E964, E980-E985|Homicide and injury purposely inflicted by other persons (not in war)|homicide and execution
7|A150|E965, E990-E999|Injury resulting from operations of war|war
8|A138|E810-E823|Motor vehicle accidents|accident
8|A139|E800-E807, E825-E845|Other transport accidents|accident
8|A140|E850-E877|Accidental poisoning|accident
8|A141|E880-E887|Accidental falls|accident
8|A142|E890-E899|Accidents caused by fires|accident
8|A143|E910|Accidental drowning and submersion|accident
8|A144|E922|Accident caused by firearm missiles|accident
8|A145|E916-E921, E923-E928|Accidents mainly of industrial type|accident
8|A146|E900-E909, E911-E915, E929-E949|All other accidents|accident
8|A147|E950-E959|Suicide and self inflicted injury|suicide
8|A148|E960-E978|Homicide and injury purposely inflicted by other persons; legal intervention|homicide and execution
8|A149|E980-E989|Injury undetermined whether accidentally or purposely inflicted|undetermined intent
8|A150|E990-E999|Injury resulting from operations of war|war", sep = "|")
lab <- rbind(lab, data.table(icd = 7:8, cause_no = "A000", icd_codes = "all", cause_label = "All causes", group = "all causes"))
o <- melt(merge(d, lab, by = c("icd", "cause_no")), measure.vars = c(ages, "total"), variable.name = "age_group", value.name = "deaths")
stopifnot(nrow(o) == 29 * 14 * 2 * 24)

# ---- check against the INE volume 1951-1953 (111): every cause, sex and age ----
i <- fread(paste0(ref, "spain_ine_deaths_violent_causes_detailed_sex_age_national_1951-1953.csv"), encoding = "UTF-8")[level == "rubric"]
i[, n := as.integer(substr(cause_no, 2, 4))]
i[, a := fcase(n %between% c(810, 835), "A138", n <= 866, "A139", n <= 895, "A140", n <= 904, "A141", n == 912, "A142",
  n == 916, "A143", n %in% 917:918, "A144", n == 919, "A145", n == 929, "A146", n <= 962, "A147", n <= 979, "A148",
  n <= 985, "A149", default = "A150")]
j <- merge(i[, .(ine = sum(deaths)), by = .(year, cause_no = a, sex, age_group)],
           o[year <= 1953 & cause_no != "A000", .(year, cause_no, sex, age_group = as.character(age_group), deaths)], all = TRUE)
j[is.na(ine), ine := 0L]
cat("cells compared with the INE:", nrow(j), " different:", j[ine != deaths, .N], "\n")
print(j[ine != deaths])
stopifnot(nrow(j) == 3 * 13 * 2 * 24, j$ine == j$deaths)

setorder(o, year, cause_no, age_group, -sex)
fwrite(o[, .(year, icd, cause_no, cause_label, icd_codes, group, age_group, sex, deaths)],
       paste0(ref, "spain_who_deaths_violent_causes_sex_age_national_1951-1979.csv"))
print(dcast(o[age_group == "total"], year ~ group, value.var = "deaths", fun.aggregate = sum))
w <- o[group == "war" & sex == "male" & year %in% 1953:1959 & !age_group %in% c("total", "unknown")]
print(w[, .(war_men = sum(deaths), share_20_34 = round(100 * sum(deaths[age_group %in% c("20-24", "25-29", "30-34")]) / sum(deaths))), by = year])
