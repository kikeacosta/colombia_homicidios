# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 137. Mortality adjusted component by component, by unit, sex and age,
#      1965-1984: between 133 (1951-1964) and 50 (1985-2023)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# The 15 units and the method of 133. What is different:
#
#   deaths        printed tables by unit, sex and age 1965-1978, microdata
#                 1979-1984. 12 unit-years with whole departments missing are
#                 completed: the total of 67 with the ages of the nearest
#                 complete years
#   population    share of each unit by sex and age (census 1964; sample of the
#                 1973 census scaled to its adjusted totals; DANE 1985) x the
#                 national population of 42 (WPP 2024)
#   completeness  relative to the country: index of 67 moved by half its gap (log)
#                 with a growth balance, in four periods: 1951-1964 (133),
#                 1964-1973, 1973-1985 and 1985-1995 (136); straight line
#                 between them. the migration of 1964-1973 comes from DANE's
#                 bulletin 314; that of 1973-1985 has NO source and is the mean
#                 of 1964-1973 and 1985-1990. level: the corrected non-violent
#                 deaths at 5+ of 42, by year and sex
#   out of line   years in which the deaths of a unit at every age jump by over
#                 15 % (the Caribbean in 1973 and 1983) are taken as a change of
#                 registration, not of mortality
#   under five    as in 133, with an index that goes from the mean of the two
#                 sources in 1964 to DANE 1985-1990 alone in 1985
#   violent       total of the project rule by unit (67) x the national pattern
#
# joints        1964 and 1985-1986 are run too and compared with 133 and 50. they
#               are NOT forced: under 1.4 years in 1964 and under 1.9 in 1985, with
#               no common sign. before 50 was corrected (2026-12-30: population
#               scaled to WPP, completeness averaged with the balance of 136) the
#               jump of 1985 was of 0.6 to 10 years, always upwards. what is left
#               comes from the first measure of completeness, the index of 67
#               here and Adair-Lopez in 50, and from the old ages
#
# intervals     90 %, 300 draws, five years; as in 133 they leave out the
#               national level, the population and the violent deaths
#
# needs    data_inter/deaths_munic_age_1979-2023.rds (02), data_input/migration/
#          dane_internal/ (not in git). run after 42, 50, 67, 133 and 136
# outputs  output/tables/dept_mortality_adjusted_components_1965-1984.csv
#          output/tables/dept_mortality_adjusted_summary_1965-1984.csv
#          output/tables/dept_completeness_1965-1984.csv
#          output/tables/dept_completeness_evidence_1951-1995.csv
#          output/tables/dept_adjusted_checks_1965-1984.csv
#          output/tables/dept_adjusted_joints_1964_1985.csv
#          figures/07_departments/dept_1951-2000_e0.png
# time     about two minutes
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls())
suppressPackageStartupMessages({library(tidyverse); library(mgcv); library(arrow)})
options(width = 170)
set.seed(134)
hist_dir <- "data_input/historical/"
mig_dir <- "data_input/migration/dane_internal/"
if (!dir.exists(mig_dir)) mig_dir <- paste0("C:/Users/kikep/gits/colombia_homicidios/", mig_dir) # not in git: main folder
rd <- function(f) read_csv(f, show_col_types = FALSE)
tab <- function(f) rd(paste0("output/tables/", f))
show <- function(x, d = 2) print(as.data.frame(mutate(x, across(where(is.double) & !any_of("year"), ~ round(.x, d)))), row.names = FALSE)

years <- 1964:1986                             # written: 1965-1984; the rest is overlap with 133 and 50
ages <- c(0, 1, seq(5, 80, 5))
a5 <- seq(0, 80, 5)
base_units <- c("antioquia", "atlantico", "bolivar", "boyaca", "caldas", "cauca", "cundinamarca", "huila", "magdalena", "narino",
                "norte_de_santander", "santander", "tolima", "valle_del_cauca")
units <- sort(c(base_units, "territorios"))
key <- function(x) sub("_$", "", gsub("[^a-z]+", "_", tolower(iconv(x, "UTF-8", "ASCII//TRANSLIT"))))
unit_of <- function(x) {
  k <- key(x)
  case_when(k %in% base_units ~ k, k == "valle" ~ "valle_del_cauca", grepl("^(bolivar|cordoba|sucre)", k) ~ "bolivar", grepl("^bogota", k) ~ "cundinamarca",
            grepl("^(magdalena|cesar)", k) ~ "magdalena", grepl("^(caldas|quindio|risaralda)", k) ~ "caldas", TRUE ~ "territorios")
}
unit_of_cod <- function(cod) {
  cu <- c("5" = "antioquia", "8" = "atlantico", "13" = "bolivar", "23" = "bolivar", "70" = "bolivar", "15" = "boyaca", "17" = "caldas", "63" = "caldas",
          "66" = "caldas", "19" = "cauca", "11" = "cundinamarca", "25" = "cundinamarca", "41" = "huila", "47" = "magdalena", "20" = "magdalena",
          "52" = "narino", "54" = "norte_de_santander", "68" = "santander", "73" = "tolima", "76" = "valle_del_cauca")
  coalesce(unname(cu[as.character(suppressWarnings(as.integer(cod)))]), "territorios")
}
to_sex <- function(d) mutate(d, sex = c(male = "m", female = "f")[sex])

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 1. deaths and population by unit ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
spread_unknown <- function(d) d |>
  mutate(d = d * (1 + sum(d[is.na(age)]) / sum(d[!is.na(age)])), .by = c(year, sex, unit)) |> filter(!is.na(age))
infant <- c("under 1 year", "under 1 day", "1-6 days", "7-29 days", "1-5 months", "6-11 months")
printed <- map_dfr(paste0("dane_defunciones_", c("1958_1964_secciones_sexo_edad", "1965_1967_secciones_sexo_edad", "1968_1969_secciones_sexo_edad", "1970_1978_cuadro11_secciones_edad"), ".csv"),
                   \(f) rd(paste0(hist_dir, f)) |> select(year, unit, age, male, female) |> mutate(across(c(male, female), as.numeric))) |>
  filter(age != "all", year >= 1964) |>
  mutate(nat = unit == "Total nacional", unit = unit_of(unit),
         age = case_when(age %in% infant ~ 0, age %in% c("1-4", "12-23 months", "2-4") ~ 1, age == "not stated" ~ NA,
                         TRUE ~ pmin(suppressWarnings(as.numeric(sub("[-+].*", "", age))), 80))) |>
  pivot_longer(c(male, female), names_to = "sex", values_to = "d") |> to_sex()
chk <- printed |> summarise(d = sum(d, na.rm = TRUE), .by = c(year, nat)) |> pivot_wider(names_from = nat, values_from = d, names_prefix = "nat_")
cat("\nprinted deaths, sum of the units over the national row:\n"); show(chk |> transmute(year, units = nat_FALSE, country = nat_TRUE, ratio = units / country), 4)
stopifnot(max(abs(chk$nat_FALSE / chk$nat_TRUE - 1), na.rm = TRUE) < 0.002)
micro <- read_rds("data_inter/deaths_munic_age_1979-2023.rds") |> filter(year <= 1986, sex %in% c("m", "f")) |>
  mutate(unit = unit_of_cod(cod_dpto), age = pmin(age, 80)) |>
  summarise(d = sum(dx_tot), ext = sum(dx_e), .by = c(year, unit, sex, age))
deaths <- bind_rows(printed |> filter(!nat) |> summarise(d = sum(d, na.rm = TRUE), .by = c(year, unit, sex, age)), micro |> select(-ext)) |> spread_unknown()
deaths <- deaths |> complete(year, unit, sex, age, fill = list(d = 0))
stopifnot(nrow(deaths) == length(years) * 15 * 2 * 18, !anyNA(deaths$d))
# holes: whole departments are missing in some years of the sources (Caldas, Santander
# and Norte de Santander in the microdata of 1979; Cauca, Narino and Valle in the
# tables of 1970...). 65 and 67 complete the totals; where the ages fall short of
# them by over 5 %, the total is spread with the sexes and ages of the two nearest
# complete years, one on each side
full <- tab("homicide_underreg_completeness_index.csv") |> transmute(unit, year, R = registered_nonviolent) |> filter(year %in% years) |>
  left_join(tab("homicide_total_dept_1950-2019.csv") |> select(unit, year, hom_reg), by = c("unit", "year")) |>
  left_join(deaths |> summarise(d = sum(d), .by = c(unit, year)), by = c("unit", "year")) |> mutate(full = R + hom_reg, hole = d < 0.95 * full)
stopifnot(nrow(full) == length(years) * 15, !anyNA(full))
holes <- filter(full, hole)
cat("\nunit-years completed (share found in the tables by age):\n"); show(holes |> transmute(unit, year, found = d / full, total = round(full)))
good <- filter(full, !hole)
filled <- pmap_dfr(holes |> select(unit, year, full), function(unit, year, full) {
  y <- good$year[good$unit == unit]; near <- c(max(y[y < year]), min(y[y > year]))
  deaths |> filter(.data$unit == .env$unit, .data$year %in% near) |> mutate(s = d / sum(d), .by = year) |>
    summarise(d = mean(s) * full, .by = c(sex, age)) |> mutate(unit = unit, year = year)
})
deaths <- deaths |> anti_join(holes, by = c("unit", "year")) |> bind_rows(filled)
stopifnot(nrow(deaths) == length(years) * 15 * 2 * 18)

c64 <- rd(paste0(hist_dir, "census_tables/census1964_dept_age5_sex_zone.csv")) |> filter(zone == "total", unit_type != "total", !is.na(age_start)) |>
  mutate(unit = unit_of(unit), age = pmin(age_start, 80)) |>
  pivot_longer(c(male, female), names_to = "sex", values_to = "p") |> to_sex() |> summarise(p = sum(p, na.rm = TRUE), .by = c(unit, sex, age)) |> mutate(cen = 1964)
# 1973: ages of the sample, scaled to the adjusted population of each unit. the
# sample leaves out the intendencias and comisarias: Territorios takes the ages of
# Choco, La Guajira and Meta
adj73 <- rd(paste0(hist_dir, "census_tables/census1973_adjusted_population_units.csv")) |> filter(zone == "total") |>
  mutate(unit = unit_of(unit)) |> summarise(tot = sum(total), .by = unit)
c73 <- rd(paste0(hist_dir, "census_tables/census_1973_muestra_age5_sex_dept.csv")) |> filter(zone == "total", unit_type != "total", age != "total") |>
  mutate(unit = unit_of(unit), age = pmin(age_start, 80)) |> pivot_longer(c(male, female), names_to = "sex", values_to = "p") |> to_sex() |>
  summarise(p = sum(p, na.rm = TRUE), .by = c(unit, sex, age)) |> left_join(adj73, by = "unit") |> mutate(p = p / sum(p) * tot, .by = unit) |> select(-tot) |> mutate(cen = 1973)
c85 <- read_parquet("output/deaths_pop_munic_age_1985_2023.parquet", col_select = c("year", "sex", "cod_dpto", "age", "pop")) |>
  filter(year %in% 1985:1986, !is.na(age)) |> mutate(unit = unit_of_cod(cod_dpto), age = pmin(age, 80)) |>
  summarise(p = sum(pop, na.rm = TRUE), .by = c(year, unit, sex, age)) |> rename(cen = year)
census <- bind_rows(c64, c73, c85)
stopifnot(nrow(census) == 4 * 15 * 2 * 18, all(census$p > 0))
cat("\npopulation of the four dates (thousands):\n"); show(census |> summarise(p = sum(p) / 1000, .by = c(cen)), 0)
when <- c(`1964` = 1964.54, `1973` = 1973.81, `1985` = 1985.5, `1986` = 1986.5)
m42 <- tab("mortality_adjusted_components_1950-2023.csv") |> filter(year %in% years)
pop <- census |> mutate(ls = log(p / sum(p)), .by = c(cen, sex, age)) |>
  reframe(year = years, share = exp(approx(when[as.character(cen)], ls, years + 0.5, rule = 2)$y), .by = c(unit, sex, age)) |>
  mutate(share = share / sum(share), .by = c(year, sex, age)) |>
  inner_join(m42 |> select(year, sex, age, pop_nat = pop), by = c("year", "sex", "age")) |> transmute(unit, year, sex, age, pop = share * pop_nat)

# net migration a year. 1964-1973: change of the lifetime balance (DANE bulletin 314,
# table 12), the stock of 1964 reduced by the deaths of 9 years (10 %).
# 1973-1985: NO source; mean of 1964-1973 and of the balances DANE adopted for
# 1985-1990 net of the national one
b12 <- rd(paste0(mig_dir, "bol314_cuadro12_saldo_indice_dept.csv")) |> filter(unit != "TOTAL") |> mutate(unit = unit_of(unit)) |>
  summarise(net = 1000 * sum(saldo_1973 - 0.9 * saldo_1964) / sqrt(0.9) / 9.27, .by = unit)
e07 <- rd(paste0(mig_dir, "epc07_snm_department_1985-2005.csv"))
e07 <- e07 |> filter(quinquenio == "1985-1990", unit != "Nacional") |> mutate(unit = unit_of(unit)) |> summarise(snm = sum(snm) / 5, .by = unit) |>
  left_join(c85 |> filter(cen == 1985) |> summarise(p = sum(p), .by = unit), by = "unit") |> mutate(net = snm - sum(snm) * p / sum(p))
stopifnot(nrow(b12) == 15, nrow(e07) == 15)
net_y <- b12 |> rename(n6473 = net) |> left_join(e07 |> select(unit, n8590 = net), by = "unit") |> mutate(n7385 = (n6473 + n8590) / 2)
cat("\nnet migration a year (thousands):\n"); show(net_y |> mutate(across(-unit, ~ .x / 1000)), 1)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 2. growth balance 1964-1973 and 1973-1985 ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
wide <- function(d, v) { m <- xtabs(as.formula(paste(v, "~ id + age5")), mutate(d, id = paste(unit, sex), age5 = age %/% 5 * 5)); class(m) <- "matrix"; m }
# 1985 is scaled to WPP by sex and age, and so is 1973 in the second balance: the DANE
# back-projection of 1985 has more people at 85+ (236 thousand) than at 80-84 (164), a
# group that then falls until 1995. WPP has 158 thousand at 80+ and DANE 400
to_wpp <- function(y) filter(census, cen == y) |> mutate(share = p / sum(p), .by = c(sex, age)) |>
  left_join(m42 |> filter(year == y) |> select(sex, age, pop), by = c("sex", "age")) |> mutate(p = share * pop)
P <- lapply(list(`1964` = filter(census, cen == 1964), `1973` = filter(census, cen == 1973), `1973w` = to_wpp(1973), `1985w` = to_wpp(1985)), wide, "p")
when <- c(when, `1973w` = 1973.5, `1985w` = 1985.5)
ids <- rownames(P[[1]]); id_unit <- sub(" .$", "", ids); id_sex <- sub("^.* ", "", ids)
over <- function(v) rev(cumsum(rev(v)))
windows <- list("5-70" = c(5, 70), "15-65" = c(15, 65), "30-65" = c(30, 65), "30-75" = c(30, 75))
ggb <- function(p1, p2, d, nm, span) { # as in 133
  n <- length(a5); py <- over(sqrt(p1 * p2))
  y <- c(NA, sqrt(p1[-n] * p2[-1]) / 5) / py - log(over(p2) / over(p1)) / span + over(nm) / py
  x <- over(d) / py
  sapply(windows, \(w) { i <- a5 >= w[1] & a5 <= w[2]; sd(x[i]) / sd(y[i]) })
}
single <- function(n) pmax(diff(splinefun(c(a5, 100), c(0, cumsum(n)), method = "hyman")(0:100)), 0)
balance <- function(y1, y2, weights, net) {
  span <- when[[as.character(y2)]] - when[[as.character(y1)]]; L <- round(span)
  P1 <- P[[as.character(y1)]]; P2 <- P[[as.character(y2)]]
  D <- wide(deaths |> filter(year %in% as.integer(names(weights))) |> mutate(d = d * weights[as.character(year)] / span), "d")
  stopifnot(identical(rownames(D), ids), abs(sum(weights) - span) < 0.05)
  profile <- sapply(c("m", "f"), function(s) { # ages of the migrants: residuals of the national survival ratios
    i <- which(id_sex == s & id_unit != "territorios"); a <- sapply(i, \(k) single(P1[k, ])); b <- sapply(i, \(k) single(P2[k, ]))
    res <- abs(b[(L + 1):100, ] - rowSums(b)[(L + 1):100] / rowSums(a)[1:(100 - L)] * a[1:(100 - L), ])
    x <- rowSums(apply(res, 2, \(r) tapply(r, factor(pmin((0:(99 - L) + L / 2) %/% 5 * 5, 80), a5), sum)), na.rm = TRUE)
    x[a5 >= 60] <- 0; x / sum(x) })
  # half to each sex: the sources do not split it
  NM <- t(sapply(seq_along(ids), \(k) profile[, id_sex[k]] * net[[id_unit[k]]] / 2))
  country <- sapply(c("m", "f"), \(s) { i <- id_sex == s; ggb(colSums(P1[i, ]), colSums(P2[i, ]), colSums(D[i, ]), 0 * a5, span) })
  list(country = country, rel = map_dfr(seq_along(ids), \(k) tibble(unit = id_unit[k], sex = id_sex[k], !!!(ggb(P1[k, ], P2[k, ], D[k, ], NM[k, ], span) / country[, id_sex[k]]))))
}
w1 <- setNames(c(0.46, rep(1, 8), 0.81), 1964:1973); w2 <- setNames(c(0.5, rep(1, 11), 0.5), 1973:1985)
n1 <- setNames(net_y$n6473, net_y$unit); n2 <- setNames(net_y$n7385, net_y$unit)
g1 <- balance(1964, 1973, w1, n1); g2 <- balance("1973w", "1985w", w2, n2)
cat("\ngrowth balance of the country (not used as a level):\n"); print(round(cbind(g1$country, g2$country), 2))
flat <- function(g) g$rel |> mutate(g = exp((log(`5-70`) + log(`15-65`) + log(`30-65`) + log(`30-75`)) / 4)) |>
  summarise(ggb = exp(mean(log(g))), gap_sex = abs(diff(log(g))), .by = unit)
idx <- tab("homicide_underreg_completeness_index.csv") |> transmute(unit, unit_label, year, rel = relative_smooth, R = registered_nonviolent)
idx_mean <- function(y) idx |> filter(year %in% y) |> summarise(index = exp(mean(log(rel))), R = sum(R), .by = unit)
centre <- function(v, R) v * sum(R / v) / sum(R) # the registered deaths keep the national level
g85 <- tab("dept_growth_balance_open_1985-2015.csv") |> filter(period == "1985-1995") |> mutate(unit = unit_of_cod(cod)) |>   # 136, 29 units
  summarise(ggb = sum(registered_5plus) / sum(registered_5plus / rel_ggb), .by = c(unit, sex)) |> summarise(gap_sex = abs(diff(log(ggb))), ggb = exp(mean(log(ggb))), .by = unit)
stopifnot(nrow(g85) == 15)
ev <- bind_rows(`1964-1973` = flat(g1) |> left_join(idx_mean(1964:1973), by = "unit"), `1973-1985` = flat(g2) |> left_join(idx_mean(1974:1985), by = "unit"),
                `1985-1995` = g85 |> left_join(idx_mean(1985:1995), by = "unit"), .id = "period") |> filter(!is.na(ggb)) |>
  mutate(ggb = centre(ggb, R), index = centre(index, R), .by = period) |> mutate(gap = log(ggb / index))
e133 <- tab("dept_completeness_1951-1964.csv") |> distinct(unit, index = rel_index_period, ggb = rel_ggb_period) |> mutate(period = "1951-1964", gap = log(ggb / index))
ev <- bind_rows(ev, e133)
cat("\nrelative completeness, index of 67 and growth balance of each period:\n")
show(ev |> select(period, unit, index, ggb) |> pivot_wider(names_from = period, values_from = c(index, ggb)) |> select(unit, sort(tidyselect::peek_vars())))
cat("\nagreement by period:\n"); show(ev |> summarise(cor = cor(log(ggb), log(index)), sd_gap = sd(gap), gap_sex = mean(gap_sex), .by = period))
cat("\ncorrelation of the gap between periods:\n"); print(round(cor(ev |> select(period, unit, gap) |> pivot_wider(names_from = period, values_from = gap) |> select(-unit), use = "pairwise"), 2))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 3. completeness by unit, year and sex ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# shift: what is added to the log of the index. half the gap with the growth
# balance, by period; straight line between 1964 (as in 133), 1969, 1979 and 1990
gap_w <- ev |> select(period, unit, gap) |> pivot_wider(names_from = period, values_from = gap) |> arrange(unit)
stopifnot(identical(gap_w$unit, units))
s64 <- gap_w$`1951-1964` / 2; s69 <- gap_w$`1964-1973` / 2; s79 <- gap_w$`1973-1985` / 2; s90 <- gap_w$`1985-1995` / 2
line <- function(x, m) map_dfr(seq_along(units), \(k) tibble(unit = units[k], year = years, shift = approx(x, m[k, ], years, rule = 2)$y))
shift_main <- line(c(1964, 1969, 1979, 1990), cbind(s64, s69, s79, s90))
rel50 <- { d <- tab("dept_mortality_adjusted_components_1985-2023.csv") |> filter(year %in% 1985:1989, age >= 5) |> mutate(unit = unit_of_cod(cod)) |>
  summarise(R = sum(registered), A = sum(registered / completeness_natural), .by = unit) |> arrange(unit); setNames(d$R / d$A / (sum(d$R) / sum(d$A)), d$unit) }
i85 <- idx_mean(1985:1989) |> arrange(unit)
shift_alt <- list(
  "only the index of 67" = line(c(1964, 1986), 0 * cbind(s64, s64)),
  "only the growth balance" = line(c(1964, 1969, 1979, 1990), 2 * cbind(s64, s69, s79, s90)),
  "without the balance of 1973-1985" = line(c(1964, 1969, 1990), cbind(s64, s69, gap_w$`1985-1995` / 2)),
  "forced to 50 in 1985" = line(c(1964, 1969, 1985), cbind(s64, s69, log(rel50[units] / centre(i85$index, i85$R)))))
se_comb <- sd(unlist(gap_w[-1]), na.rm = TRUE) / 2
cat(sprintf("\nerror of the relative completeness (half the disagreement, log): %.3f\n", se_comb))

# years out of line: registered deaths of a unit at 5+ far from the median of the
# five years around it. a jump of one year at every age is taken as late or missing
# registration, not mortality: it multiplies the completeness of that year
R_all <- deaths |> filter(age >= 5) |> summarise(R = sum(d), .by = c(unit, year)) |> arrange(unit, year)
spikes <- R_all |> mutate(med = as.numeric(runmed(R, 5, endrule = "median")), r = R / med, .by = unit) |>
  mutate(f = if_else(abs(log(r)) > log(1.15), r, 1))
cat("\nyears out of line (registered over the median of five years):\n"); show(spikes |> filter(f != 1) |> select(unit, year, R, r))

reg <- tab("deaths_components_registered_1950-2023.csv") |> filter(year %in% years)
hom <- tab("homicide_total_dept_1950-2019.csv") |> filter(year %in% years) |> select(unit, year, hom_reg, hom_total = hom_total_combined)
# share of the other external deaths: accidents and suicides of 1951-1957 (as in
# 133) and the microdata of 1979-1984, straight line between them
e51 <- rd(paste0(hist_dir, "dane_causas_violentas_dept_1951_1964.csv")) |>
  filter(cause_group %in% c("accident", "suicide"), !grepl("TOTAL", unit), year %in% c(1951:1955, 1957), num_causa != "") |>
  mutate(unit = unit_of(unit)) |> summarise(n = sum(deaths, na.rm = TRUE), .by = c(unit, year)) |> mutate(s = n / sum(n), .by = year) |> summarise(s1 = mean(s), .by = unit)
e79 <- micro |> filter(year %in% 1979:1984) |> summarise(n = sum(ext), .by = unit) |> mutate(s2 = n / sum(n))
ext_share <- left_join(e51, e79, by = "unit") |> reframe(year = years, ext_share = approx(c(1954, 1981.5), c(s1, s2), years, rule = 2)$y, .by = unit)
stopifnot(max(abs(tapply(ext_share$ext_share, ext_share$year, sum) - 1)) < 1e-8)
comp <- deaths |> rename(registered = d) |> left_join(pop, by = c("unit", "year", "sex", "age")) |>
  left_join(reg |> transmute(year, sex, age, pattern = violent / ave(violent, year, FUN = sum), ext_nat = other_external), by = c("year", "sex", "age")) |>
  left_join(hom, by = c("unit", "year")) |> left_join(ext_share, by = c("unit", "year")) |>
  left_join(spikes |> select(unit, year, spike = f), by = c("unit", "year")) |>
  mutate(violent = pattern * hom_reg, other_external = ext_share * ext_nat, natural = pmax(registered - violent - other_external, 0))
stopifnot(!anyNA(comp))
# national level: the corrected non-violent deaths of 42 at 5+, not its completeness:
# 42 interpolates the bad years (1969-1971, 1978-1979), so the two differ there
nat_c <- m42 |> filter(age >= 5) |> summarise(A = sum((mx_natural + mx_other_external) * pop), .by = c(year, sex))
R5 <- comp |> filter(age >= 5) |> summarise(R = sum(natural + other_external), spike = first(spike), .by = c(unit, year, sex)) |> left_join(nat_c, by = c("year", "sex")) |>
  mutate(c_nat = pmin(sum(R) / first(A), 0.99), .by = c(year, sex))
calibrate <- function(eps, shift = shift_main) R5 |> left_join(idx |> select(unit, year, rel), by = c("unit", "year")) |> left_join(shift, by = c("unit", "year")) |>
  mutate(c_model = pmin(c_nat * rel * exp(shift + eps[unit]), 0.995)) |> mutate(c_model = pmin(c_model * spike, 0.995)) |>
  mutate(k = (sum(R) / c_nat - sum(R)) / sum(R * (1 / c_model - 1)), c = 1 / (1 + k * (1 / c_model - 1)), .by = c(year, sex))
zero <- setNames(numeric(15), units)
cc <- calibrate(zero)
stopifnot(all(is.finite(cc$c)), all(cc$k > 0))
cat("\ncalibration factor k of the omissions by year:\n"); show(cc |> distinct(year, sex, k) |> pivot_wider(names_from = sex, values_from = k))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 4. rates by component ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
child <- m42 |> filter(age < 5) |> mutate(m = mx_total - mx_crisis, age = if_else(age == 0, "m0", "m1_4")) |> select(year, sex, age, m) |> pivot_wider(names_from = age, values_from = m)   # national rates under five of 42
level <- tab("child_mortality_census1973_departments.csv") |> filter(zone == "total") |> mutate(unit = unit_of(unit)) |>
  summarise(dane = weighted.mean(q5_dane_1985_1990, women * !is.na(q5_dane_1985_1990), na.rm = TRUE), census1973 = weighted.mean(q5_index, women), .by = unit)
stopifnot(nrow(level) == 15, !anyNA(level))
se_child <- sd(log(level$dane / level$census1973)) / 2 # half the disagreement of the two sources
child_base <- comp |> filter(age < 5) |> left_join(child, by = c("year", "sex")) |>
  transmute(unit, year, sex, age, pop, floor_reg = registered / pmax(spike, 1) / pop, nat = if_else(age == 0, m0, m1_4))
under5 <- function(r, force = FALSE) {
  d <- child_base |> mutate(i = r[cbind(unit, as.character(year))]) |> mutate(m_u5 = pmax(nat * i * sum(pop) / sum(pop * i), floor_reg), .by = c(year, sex, age))
  if (force) for (j in 1:50) d <- d |> mutate(m_u5 = pmax(m_u5 * sum(nat * pop) / sum(m_u5 * pop), floor_reg), .by = c(year, sex, age))
  select(d, unit, year, sex, age, m_u5)
}
nat_parts <- m42 |> transmute(year, sex, age, ext_adj = mx_other_external * pop, std = qlogis(mx_natural))

# smooth surfaces of the natural deaths at 5-64, registered: the correction by year
# comes after, so that the draws do not fit them again
x_mid <- function(a) a + 2.5
surface <- comp |> filter(age >= 5, age < 80) |> group_by(unit, sex) |> group_modify(function(d, grp) {
  d <- d |> left_join(cc |> filter(unit == grp$unit, sex == grp$sex) |> select(year, c), by = "year") |> mutate(x = x_mid(age))
  m <- gam(natural / c ~ te(x, year, k = c(8, 7), bs = "ps") + offset(log(pop)), family = quasipoisson(), data = d, method = "REML")
  d |> transmute(year, age, nat_smooth = as.numeric(predict(m, type = "response")) * c / pop) # times c: on the registered scale
}) |> ungroup()

lifetable <- function(mx, sex) {   # abridged, as in 42 and 50; mx in the order of ages
  mx <- unname(mx); n <- c(diff(ages), Inf); m0 <- mx[1]
  a0 <- if (sex == "m") { if (m0 < 0.023) 0.14929 - 1.99545 * m0 else if (m0 < 0.08307) 0.02832 + 3.26201 * m0 else 0.29915 } else
                        { if (m0 < 0.01724) 0.14903 - 2.05527 * m0 else if (m0 < 0.06891) 0.04667 + 3.88089 * m0 else 0.31411 }
  a1 <- if (sex == "m") { if (m0 < 0.023) 1.6534 else if (m0 < 0.08307) 1.5806 else 1.3607 } else
                        { if (m0 < 0.01724) 1.6338 else if (m0 < 0.06891) 1.5265 else 1.3062 }
  k <- length(ages); ax <- c(a0, a1, rep(2.5, k - 3), 1 / mx[k])
  qx <- pmin(n * mx / (1 + (n - ax) * mx), 1); qx[k] <- 1
  lx <- c(1, cumprod(1 - qx))[1:k]; dx <- lx * qx
  Lx <- n * (lx - dx) + ax * dx; Lx[k] <- lx[k] / mx[k]
  c(e0 = sum(Lx), q5 = 1 - lx[3], q45_15 = 1 - lx[ages == 60] / lx[ages == 15], e60 = sum(Lx[ages >= 60]) / lx[ages == 60])
}
base <- comp |> left_join(surface, by = c("unit", "year", "sex", "age")) |> left_join(nat_parts, by = c("year", "sex", "age"))
# level of the relational model: a with sum(plogis(a + std) * pop) = target, by bisection in all the groups at once
solve_alpha <- function(g, std, pop, target) {
  lo <- rep(-8, length(target)); hi <- -lo
  for (i in 1:45) {
    a <- (lo + hi) / 2; low <- as.numeric(rowsum(plogis(a[g] + std) * pop, g)) < target
    lo[low] <- a[low]; hi[!low] <- a[!low]
  }
  (lo + hi) / 2
}
adjust <- function(cc, r_child, force = FALSE, base = get("base", globalenv())) {
  d <- base |> left_join(cc |> select(unit, year, sex, c), by = c("unit", "year", "sex")) |>
    left_join(under5(r_child, force), by = c("unit", "year", "sex", "age")) |>
    mutate(viol_adj = pattern * hom_total, ext_adj = ext_adj * (ext_share / c) / sum(ext_share / c), .by = c(year, sex, age))
  # 65+: level of each unit on the national schedule of the year, median of three years
  o <- d |> filter(age >= 65) |> mutate(g = match(paste(unit, sex, year), unique(paste(unit, sex, year))))
  old <- o |> distinct(unit, year, sex) |> mutate(alpha = solve_alpha(o$g, o$std, o$pop, as.numeric(rowsum(o$natural / o$c, o$g)))) |>
    arrange(unit, sex, year) |> mutate(alpha = as.numeric(runmed(alpha, 3, endrule = "median")), .by = c(unit, sex))
  d |> left_join(old, by = c("unit", "year", "sex")) |>
    mutate(mx_other_external = ext_adj / pop, mx_violent = viol_adj / pop,
           mx_natural = case_when(age < 5 ~ pmax(m_u5 - mx_other_external - mx_violent, 0), age >= 65 ~ plogis(alpha + std), TRUE ~ nat_smooth / c),
           mx_total = mx_natural + mx_other_external + mx_violent)
}
summary_of <- function(d, v = "mx_total") d |> arrange(unit, year, sex, age) |> group_by(unit, year, sex) |>
  reframe(as_tibble_row(lifetable(.data[[v]], sex[1])))
r_dane <- setNames(level$dane, level$unit); r_73 <- setNames(level$census1973, level$unit)
# under five: mean of the two indices in 1964, as in 133, and DANE 1985-1990 alone from 1985, as in 50
r_mat <- function(w_dane) { m <- sapply(years, \(y) exp(w_dane(y) * log(r_dane / mean(r_dane)) + (1 - w_dane(y)) * log(r_73 / mean(r_73)))); dimnames(m) <- list(names(r_dane), years); m }
r_both <- r_mat(\(y) 0.5 + 0.5 * pmin((y - 1964) / 21, 1))
adj <- adjust(cc, r_both)
stopifnot(nrow(adj) == nrow(comp), !anyNA(adj$mx_total), all(adj$mx_total > 0))


# draws, for a few years with the years next to them ====
draw_years <- c(1966, 1970, 1975, 1980, 1984)
base_draws <- base |> filter(year %in% unlist(lapply(draw_years, \(y) (y - 1):(y + 1))))
draws <- map_dfr(1:300, function(i) {
  e <- setNames(rnorm(15, 0, se_comb), units); r <- r_both * exp(rnorm(15, 0, se_child))
  k <- calibrate(e)
  adjust(k, r, base = base_draws) |> filter(year %in% draw_years) |> summary_of() |>
    left_join(k |> select(unit, year, sex, c), by = c("unit", "year", "sex")) |> mutate(i = i)
})
q <- function(x, p) unname(quantile(x, p))
bands <- draws |> summarise(e0_lo90 = q(e0, 0.05), e0_hi90 = q(e0, 0.95), c_lo90 = q(c, 0.05), c_hi90 = q(c, 0.95), .by = c(unit, year, sex))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 5. outputs and checks ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
out_years <- 1965:1984
labels <- distinct(idx, unit, unit_label)
adj <- adj |> left_join(labels, by = "unit") |> mutate(mx_registered = registered / pop)
adj |> filter(year %in% out_years) |>
  transmute(unit, unit_label, year, sex, age, pop, registered, mx_natural, mx_other_external, mx_violent, mx_total, mx_registered, completeness_natural = c, year_out_of_line = spike != 1) |>
  arrange(unit, year, sex, age) |> mutate(across(c(pop, registered), ~ round(.x, 2)), across(c(starts_with("mx_"), completeness_natural), ~ signif(.x, 6))) |>
  write_csv("output/tables/dept_mortality_adjusted_components_1965-1984.csv")
cc_alt <- lapply(shift_alt, \(s) calibrate(zero, s))
alt <- function(k, r, name, force = FALSE) adjust(k, r, force) |> summary_of() |> mutate(series = name)
summ <- bind_rows(summary_of(adj) |> mutate(series = "adjusted"), summary_of(adj, "mx_registered") |> mutate(series = "registered"),
                  imap_dfr(cc_alt, \(k, n) alt(k, r_both, n)),
                  alt(cc, r_mat(\(y) 1), "child mortality of DANE 1985-1990"), alt(cc, r_mat(\(y) 0), "child mortality of the 1973 census"),
                  alt(cc, r_both, "under five forced to the national sum", TRUE)) |>
  left_join(labels, by = "unit") |> left_join(bands |> select(unit, year, sex, e0_lo90, e0_hi90) |> mutate(series = "adjusted"), by = c("unit", "year", "sex", "series")) |>
  relocate(series, unit, unit_label)
write_csv(summ |> filter(year %in% out_years) |> mutate(across(where(is.double) & !year, ~ signif(.x, 6))), "output/tables/dept_mortality_adjusted_summary_1965-1984.csv")
cc |> filter(year %in% out_years) |> left_join(labels, by = "unit") |> left_join(bands |> select(unit, year, sex, c_lo90, c_hi90), by = c("unit", "year", "sex")) |>
  transmute(unit, unit_label, year, sex, registered_nonviolent_5plus = R, completeness_national = c_nat, completeness = c, c_lo90, c_hi90, k, shift, spike) |>
  mutate(across(where(is.double) & !year, ~ signif(.x, 6))) |> write_csv("output/tables/dept_completeness_1965-1984.csv")
write_csv(ev |> transmute(period, unit, rel_index = index, rel_ggb = ggb, gap, gap_sex) |> mutate(across(where(is.double), ~ signif(.x, 5))), "output/tables/dept_completeness_evidence_1951-1995.csv")

nat <- m42 |> summarise(nat_total = sum(mx_total * pop) - sum(mx_crisis * pop), nat_u5 = sum((mx_total * pop)[age < 5]), nat_natural5 = sum((mx_natural * pop)[age >= 5]),
                        nat_violent = sum(mx_violent * pop), nat_crisis = sum(mx_crisis * pop), .by = c(year, sex))
sums <- adj |> summarise(total = sum(mx_total * pop), u5 = sum((mx_total * pop)[age < 5]), natural5 = sum((mx_natural * pop)[age >= 5]), violent = sum(mx_violent * pop), .by = c(year, sex)) |>
  left_join(nat, by = c("year", "sex")) |>
  mutate(crisis = if_else(year == 1985, 0, nat_crisis)) |> # Armero is in 50, not here
  transmute(year, sex, ratio_total = total / (nat_total + crisis), ratio_under5 = u5 / nat_u5, ratio_natural_5plus = natural5 / nat_natural5, ratio_violent = violent / (nat_violent + crisis))
write_csv(sums |> filter(year %in% out_years) |> mutate(across(starts_with("ratio"), ~ round(.x, 4))), "output/tables/dept_adjusted_checks_1965-1984.csv")
cat("\nsum of the units over the national series of 42:\n"); show(sums, 3)

# joints: 1964 against 133, 1985-1986 against 50
s133 <- tab("dept_mortality_adjusted_summary_1951-1964.csv") |> filter(series == "adjusted", year == 1964) |> select(unit, sex, e0_133 = e0)
d50 <- tab("dept_mortality_adjusted_components_1985-2023.csv") |> filter(year %in% 1985:1986) |> mutate(unit = unit_of_cod(cod)) |>
  summarise(mx_total = sum((mx_total - mx_crisis) * pop) / sum(pop), .by = c(unit, year, sex, age)) |> summary_of() |> select(unit, year, sex, e0_50 = e0)
c50 <- cc |> filter(year == 1985) |> summarise(c = sum(R) / sum(R / c), .by = unit) |>
  left_join(tab("dept_mortality_adjusted_components_1985-2023.csv") |> filter(year == 1985, age >= 5) |> mutate(unit = unit_of_cod(cod)) |> summarise(c50 = sum(registered) / sum(registered / completeness_natural), .by = unit), by = "unit")
joint <- summ |> filter(series == "adjusted") |> select(unit, year, sex, e0)
# the same with the rates of this script at 65+ in both, to see how much of the
# difference comes from the old ages
d50y <- tab("dept_mortality_adjusted_components_1985-2023.csv") |> filter(year == 1985) |> mutate(unit = unit_of_cod(cod)) |>
  summarise(mx_total = sum((mx_total - mx_crisis) * pop) / sum(pop), .by = c(unit, year, sex, age)) |>
  left_join(adj |> select(unit, year, sex, age, mine = mx_total), by = c("unit", "year", "sex", "age")) |> mutate(mx_total = if_else(age >= 65, mine, mx_total)) |>
  summary_of() |> select(unit, sex, e0_50_young = e0)
j <- joint |> filter(year == 1964) |> left_join(s133, by = c("unit", "sex")) |> transmute(unit, sex, d1964 = e0 - e0_133) |>
  left_join(joint |> inner_join(d50, by = c("unit", "year", "sex")) |> filter(year == 1985) |> transmute(unit, sex, e0_1985 = e0, e0_50, d1985 = e0_50 - e0), by = c("unit", "sex")) |>
  left_join(summ |> filter(series == "forced to 50 in 1985", year == 1985) |> left_join(d50, by = c("unit", "year", "sex")) |> transmute(unit, sex, d1985_forced = e0_50 - e0), by = c("unit", "sex")) |>
  left_join(d50y, by = c("unit", "sex")) |> mutate(d1985_under65 = e0_50_young - e0_1985) |> select(-e0_50_young) |> left_join(c50, by = "unit")
write_csv(j |> mutate(across(where(is.double), ~ signif(.x, 5))), "output/tables/dept_adjusted_joints_1964_1985.csv")
cat("\njoints of e0: 1964, this script less 133; 1985, 50 less this script; completeness at 5+ in 1985 here and in 50:\n"); show(j)

cat("\ne0 by decade point (90 % interval in 1970 and 1980):\n")
show(summ |> filter(series == "adjusted", year %in% c(1966, 1975, 1984)) |> select(unit, sex, year, e0) |> pivot_wider(names_from = year, values_from = e0) |>
       left_join(summ |> filter(series == "adjusted", year == 1975) |> select(unit, sex, e0_lo90, e0_hi90), by = c("unit", "sex")) |>
       left_join(cc |> filter(year %in% out_years) |> mutate(p = if_else(year <= 1974, "c6574", "c7584")) |> summarise(c = sum(R) / sum(R / c), .by = c(unit, p)) |> pivot_wider(names_from = p, values_from = c), by = "unit"), 2)
cat("\nchange of e0 with each alternative, 1965-1984 (years):\n")
show(summ |> filter(series != "adjusted", year %in% out_years) |> left_join(joint |> rename(main = e0), by = c("unit", "year", "sex")) |> mutate(d = e0 - main) |>
       summarise(median_abs = median(abs(d)), max_abs = max(abs(d)), where = paste(unit, year)[which.max(abs(d))], .by = series))
jump <- joint |> filter(year %in% 1964:1985) |> arrange(unit, sex, year) |> mutate(change = e0 - lag(e0), .by = c(unit, sex)) |> slice_max(abs(change), n = 8)
cat("\nlargest changes of e0 from one year to the next:\n"); show(jump)
cat("\nregistered under five over adjusted, 1965-1984, and completeness at 5+:\n")
show(adj |> filter(age < 5, year %in% out_years) |> summarise(c_u5 = sum(registered) / sum(mx_total * pop), at_floor = mean(mx_total <= mx_registered * 1.0001), .by = unit) |>
       left_join(cc |> filter(year %in% out_years) |> summarise(c5 = sum(R) / sum(R / c), .by = unit), by = "unit") |> arrange(c5))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 6. figure ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
all133 <- tab("dept_mortality_adjusted_summary_1951-1964.csv") |> filter(series == "adjusted") |> transmute(unit, year, sex, e0, src = "1951-1964 (script 133)")
all50 <- tab("dept_mortality_adjusted_components_1985-2023.csv") |> filter(year %in% 1985:2000) |> mutate(unit = unit_of_cod(cod)) |>
  summarise(mx_total = sum((mx_total - mx_crisis) * pop) / sum(pop), .by = c(unit, year, sex, age)) |> summary_of() |> transmute(unit, year, sex, e0, src = "1985-2000 (script 50)")
p1 <- bind_rows(all133, joint |> filter(year %in% out_years) |> mutate(src = "1965-1984 (script 137)"), all50) |> left_join(labels, by = "unit") |>
  mutate(src = factor(src, c("1951-1964 (script 133)", "1965-1984 (script 137)", "1985-2000 (script 50)"))) |>
  ggplot(aes(year, e0, colour = src, group = interaction(sex, src), linetype = sex)) + geom_line(linewidth = 0.6) + facet_wrap(~unit_label, ncol = 5) +
  scale_colour_manual(values = c("#7a7a7a", "#1f5fa6", "#d6641a"), name = NULL) + scale_linetype_manual(values = c(f = "solid", m = "22"), labels = c("Mujeres", "Hombres"), name = NULL) +
  scale_x_continuous(breaks = c(1955, 1975, 1995)) +
  labs(x = NULL, y = "esperanza de vida al nacer (años)", title = "Esperanza de vida ajustada por unidad, 1951-2000", subtitle = "Las tres series no están forzadas a coincidir: en 1985 quedan diferencias de método de hasta 1,9 años. Sin Armero") +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title.position = "plot")
ggsave("figures/07_departments/dept_1951-2000_e0.png", p1, width = 12, height = 7.5, bg = "white", dpi = 150)
cat("\ndone\n")
