# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 133. Mortality adjusted component by component, by unit, sex and age,
#      1951-1964: the adjustment of 50 (1985-2023) between the censuses of
#      1951 and 1964
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 15 units, those of 65 and 67: 14 departments with their old limits (Bogota in
# Cundinamarca, Cordoba in Bolivar, Quindio and Risaralda in Caldas, Cesar in
# Magdalena) and "territorios" (Choco, Meta, La Guajira, intendencias and
# comisarias).
#
#   deaths        registered deaths by unit, sex and age: printed 1958-1964,
#                 1957 partly estimated. 1951-1956 have only the total by sex
#                 of each unit: the ages are ESTIMATED by raking the ages of the
#                 unit in 1957-1959 to that total and to the national deaths by
#                 age of the year (LAMBdA). unknown ages spread
#   population    share of each unit in the country by sex and age (censuses of
#                 1951 and 1964, interpolated on the log scale) x the national
#                 population of 42 (WPP 2024). coverage that differs between
#                 units is not corrected
#   completeness  relative to the country, two sources that share little:
#                   index  of 67: registered over expected non-violent deaths,
#                          with the child mortality of the unit in 1985-1990
#                   ggb    generalized growth balance 1951-1964 by sex, open to
#                          migration, over the same estimate for the country.
#                          the net migration comes from the change of the
#                          lifetime migrants of the two birthplace tables, with
#                          the age profile of the residuals of the national
#                          census survival ratios. not the residuals of each
#                          unit: they take a change of coverage for migration
#                 the two are averaged on the log scale with EQUAL weights: they
#                 disagree by much more than the errors known for each (distance
#                 of the index to the GGB of 1985-1995; simulation of section 3),
#                 so those errors cannot weight them. the error of the average
#                 is half the disagreement, and each source alone is given as
#                 sensitivity. the LEVEL is the national one of 42 by year and
#                 sex, as in 50: the omissions are scaled so that the corrected
#                 non-violent deaths at 5+ add up to the national ones. the ggb
#                 of the country is over 1 and is not used as a level
#   under five    national rate of 42 x index of the unit (geometric mean of
#                 DANE 1985-1990 and the 1973 census), never under the
#                 registered rate. it is NOT forced to add up to the country:
#                 forcing the sum pushes the units with good registration under
#                 their own registered deaths. the national rate at 1-4 is the
#                 registered one corrected by the completeness at 5+ since
#                 2026-12-31 (before, the registered one itself). the excess is in the checks; the forced version is a
#                 sensitivity
#   natural 5-64  registered / completeness, smoothed over age and year
#   natural 65+   relational model on the national rates of 42, smoothed
#   other ext.    national corrected deaths, split with the registered
#                 accidents and suicides of the units in 1951-1957
#   violent       total of the rule of the project by unit (67, option C) x the
#                 national violent sex and age pattern of the year: the unit has
#                 no violent deaths by age
#
# intervals     90 %, 300 draws of the relative completeness and of the
#               under-five index. NOT included: the national level, the census
#               coverage, the violent deaths and the raked ages
#
# outputs  output/tables/dept_mortality_adjusted_components_1951-1964.csv
#          output/tables/dept_mortality_adjusted_summary_1951-1964.csv
#          output/tables/dept_completeness_1951-1964.csv
#          output/tables/dept_ggb_simulation_1951-1964.csv
#          output/tables/dept_adjusted_checks_1951-1964.csv
#          figures/07_departments/dept_1951-1964_completeness.png
#          figures/07_departments/dept_1951-1964_e0.png
# time     about a minute. run after 42 and 67
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls())
suppressPackageStartupMessages({library(tidyverse); library(mgcv)})
options(width = 170)
set.seed(132)
hist_dir <- "data_input/historical/"
rd <- function(f) read_csv(f, show_col_types = FALSE)
tab <- function(f) rd(paste0("output/tables/", f))
show <- function(x, d = 2) print(as.data.frame(mutate(x, across(where(is.double) & !any_of("year"), ~ round(.x, d)))), row.names = FALSE)

years <- 1951:1964
ages <- c(0, 1, seq(5, 80, 5))
a5 <- seq(0, 80, 5)
span <- 1964.54 - 1951.35                      # 9 May 1951 to 15 July 1964
base_units <- c("antioquia", "atlantico", "bolivar", "boyaca", "caldas", "cauca", "cundinamarca", "huila", "magdalena", "narino",
                "norte_de_santander", "santander", "tolima", "valle_del_cauca")
key <- function(x) sub("_$", "", gsub("[^a-z]+", "_", tolower(iconv(x, "UTF-8", "ASCII//TRANSLIT"))))
unit_of <- function(x) {
  k <- key(x)
  case_when(k %in% base_units ~ k, k == "valle" ~ "valle_del_cauca", grepl("^(cordoba|sucre)", k) ~ "bolivar", grepl("^bogota", k) ~ "cundinamarca",
            k == "cesar" ~ "magdalena", k %in% c("quindio", "risaralda") ~ "caldas", TRUE ~ "territorios")
}
to_sex <- function(d) mutate(d, sex = c(male = "m", female = "f")[sex])

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 1. deaths, population and migration by unit ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
spread_unknown <- function(d, ...) d |>
  mutate(d = d * (1 + sum(d[is.na(age)]) / sum(d[!is.na(age)])), .by = c(year, sex, ...)) |> filter(!is.na(age))
printed <- map_dfr(c("dane_defunciones_1957_estimacion_secciones_sexo_edad.csv", "dane_defunciones_1958_1964_secciones_sexo_edad.csv"),
                   \(f) rd(paste0(hist_dir, f)) |> select(year, unit, age, male, female)) |>
  filter(age != "all", unit != "Total nacional") |>
  mutate(unit = unit_of(unit), age = case_when(age == "under 1 year" ~ 0, age == "1-4" ~ 1, age == "not stated" ~ NA,
                                              TRUE ~ pmin(suppressWarnings(as.numeric(sub("[-+].*", "", age))), 80))) |>
  pivot_longer(c(male, female), names_to = "sex", values_to = "d") |> to_sex() |>
  summarise(d = sum(d, na.rm = TRUE), .by = c(year, unit, sex, age)) |> spread_unknown(unit)
nat_d <- map_dfr(c("m", "f"), \(s) read.table(paste0(hist_dir, "lambda_Col_Deaths", s, ".txt"), header = TRUE) |> mutate(sex = s)) |>
  filter(Year %in% years) |> transmute(year = Year, sex, age = ifelse(Age == 999, NA, pmin(Age, 80)), d = Deaths) |>
  summarise(d = sum(d), .by = c(year, sex, age)) |> spread_unknown()
totals <- read_delim(paste0(hist_dir, "col_gap_analysis_1920_1985_department_deaths_clean_v06.csv"), ";", show_col_types = FALSE) |>
  filter(year %in% 1951:1956, !is.na(total), department != "bogota") |> # Bogota is inside Cundinamarca
  mutate(unit = unit_of(department)) |> summarise(m = sum(male), f = sum(female), .by = c(year, unit)) |>
  pivot_longer(c(m, f), names_to = "sex", values_to = "total")
rake <- function(seed, rows, columns) {
  for (i in 1:500) {
    seed <- seed * rows / rowSums(seed)
    seed <- sweep(seed, 2, columns / colSums(seed), "*")
    if (max(abs(rowSums(seed) / rows - 1)) < 1e-9) break
  }
  seed
}
seed <- printed |> filter(year <= 1959) |> summarise(d = sum(d) + 0.5, .by = c(unit, sex, age))
raked <- expand_grid(year = 1951:1956, sex = c("m", "f")) |> pmap_dfr(function(year, sex) {
  m <- xtabs(d ~ unit + age, seed[seed$sex == sex, ]); class(m) <- "matrix"
  rows <- totals$total[totals$year == year & totals$sex == sex][match(rownames(m), totals$unit[totals$year == year & totals$sex == sex])]
  col <- nat_d |> filter(.data$year == .env$year, .data$sex == .env$sex) |> arrange(age) |> pull(d)
  m <- rake(m, rows, col * sum(rows) / sum(col))
  tibble(year = year, sex = sex, unit = rownames(m)[row(m)], age = as.numeric(colnames(m))[col(m)], d = c(m))
})
deaths <- bind_rows(raked, printed)
stopifnot(nrow(deaths) == 14 * 15 * 2 * 18, !anyNA(deaths$d), all(deaths$d >= 0))
chk <- deaths |> summarise(units = sum(d), .by = year) |> left_join(nat_d |> summarise(country = sum(d), .by = year), by = "year")
cat("\nregistered deaths, sum of the units and country:\n"); show(chk, 0)
stopifnot(max(abs(chk$units / chk$country - 1)) < 0.001)

census <- bind_rows(rd(paste0(hist_dir, "census_tables/census1951_dept_age5_sex_1938_1951.csv")) |> filter(census_year == 1951),
                    rd(paste0(hist_dir, "census_tables/census1964_dept_age5_sex_zone.csv")) |> filter(zone == "total")) |>
  filter(unit_type != "total", !is.na(age_start)) |>
  mutate(unit = unit_of(unit), age = pmin(age_start, 80)) |>
  pivot_longer(c(male, female), names_to = "sex", values_to = "p") |> to_sex() |>
  summarise(p = sum(p, na.rm = TRUE), .by = c(census_year, unit, sex, age))
stopifnot(nrow(census) == 2 * 15 * 2 * 18, all(census$p > 0))

m42 <- tab("mortality_adjusted_components_1950-2023.csv") |> filter(year %in% years)
pop <- census |> mutate(share = p / sum(p), .by = c(census_year, sex, age)) |> select(-p) |>
  pivot_wider(names_from = census_year, values_from = share) |>
  expand_grid(year = years) |>
  mutate(w = pmin(pmax((year + 0.5 - 1951.35) / span, 0), 1), share = exp((1 - w) * log(`1951`) + w * log(`1964`))) |>
  mutate(share = share / sum(share), .by = c(year, sex, age)) |>
  inner_join(m42 |> select(year, sex, age, pop_nat = pop), by = c("year", "sex", "age")) |>
  transmute(unit, year, sex, age, pop = share * pop_nat)

# net migration 1951-1964 of each unit: change of the lifetime net migrants. the
# migrants of 1951 are reduced by the deaths of 13 years (15 %), those who came
# in between by half of that
moved <- bind_rows(
  rd(paste0(hist_dir, "census_tables/census1951_birthplace_by_residence.csv")) |>
    filter(sex != "total", !grepl("^Total", unit), !grepl("^Sin", birth_place)) |>
    transmute(year = 1951, sex = c(hombres = "m", mujeres = "f")[sex], to = unit_of(unit), from = unit_of(birth_place), n = population),
  rd(paste0(hist_dir, "census_tables/census1964_birthplace_by_residence.csv")) |>
    filter(!grepl("^Total", residence), !birthplace %in% c("Totales", "Exterior"), age == "total") |>
    pivot_longer(c(male, female), names_to = "sex", values_to = "n") |> to_sex() |>
    transmute(year = 1964, sex, to = unit_of(residence), from = unit_of(birthplace), n)) |>
  filter(to != from, !is.na(n))
net <- bind_rows(moved |> transmute(year, sex, unit = to, n), moved |> transmute(year, sex, unit = from, n = -n)) |>
  summarise(n = sum(n), .by = c(year, sex, unit)) |> pivot_wider(names_from = year, values_from = n) |>
  transmute(unit, sex, net = (`1964` - 0.85 * `1951`) / sqrt(0.85))
stopifnot(nrow(net) == 30)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 2. growth balance 1951-1964 ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
wide <- function(d, v) { m <- xtabs(as.formula(paste(v, "~ id + age5")), mutate(d, id = paste(unit, sex), age5 = age %/% 5 * 5)); class(m) <- "matrix"; m }
P1 <- wide(filter(census, census_year == 1951), "p"); P2 <- wide(filter(census, census_year == 1964), "p")
weight <- setNames(c(0.65, rep(1, 12), 0.54), years) # parts of 1951 and 1964 between the censuses
DD <- wide(deaths |> mutate(d = d * weight[as.character(year)] / span), "d")
ids <- rownames(P1); id_unit <- sub(" .$", "", ids); id_sex <- sub("^.* ", "", ids)
stopifnot(identical(ids, rownames(DD)), identical(ids, rownames(P2)))
single <- function(n) pmax(diff(splinefun(c(a5, 100), c(0, cumsum(n)), method = "hyman")(0:100)), 0) # ages 0 to 99

# age profile of the migrants
profile <- sapply(c("m", "f"), function(s) {
  i <- which(id_sex == s); a <- sapply(i, \(k) single(P1[k, ])); b <- sapply(i, \(k) single(P2[k, ]))
  ratio <- rowSums(b)[14:100] / rowSums(a)[1:87]
  res <- abs(b[14:100, ] - ratio * a[1:87, ])
  g <- pmin((0:86 + 6.5) %/% 5 * 5, 80)
  x <- rowSums(sapply(which(id_unit[i] != "territorios"), \(k) tapply(res[, k], factor(g, a5), sum)), na.rm = TRUE)
  x[a5 >= 60] <- 0
  x / sum(x)
})
NM <- t(sapply(seq_along(ids), \(k) profile[, id_sex[k]] * net$net[net$unit == id_unit[k] & net$sex == id_sex[k]] / span))
dimnames(NM) <- dimnames(P1)

windows <- list("5-70" = c(5, 70), "15-65" = c(15, 65), "30-65" = c(30, 65), "30-75" = c(30, 75))
over <- function(v) rev(cumsum(rev(v)))
ggb <- function(p1, p2, d, nm) { # completeness by age window: sd ratio of the two sides of the balance
  n <- length(a5); py <- over(sqrt(p1 * p2))
  y <- c(NA, sqrt(p1[-n] * p2[-1]) / 5) / py - log(over(p2) / over(p1)) / span + over(nm) / py
  x <- over(d) / py
  sapply(windows, \(w) { i <- a5 >= w[1] & a5 <= w[2]; sd(x[i]) / sd(y[i]) })
}
country <- sapply(c("m", "f"), \(s) { i <- id_sex == s; ggb(colSums(P1[i, ]), colSums(P2[i, ]), colSums(DD[i, ]), 0 * a5) })
cat("\ngrowth balance of the country, by age window (not used as a level):\n"); print(round(country, 2))
rel_ggb <- t(sapply(seq_along(ids), \(k) ggb(P1[k, ], P2[k, ], DD[k, ], NM[k, ]) / country[, id_sex[k]]))
stopifnot(all(is.finite(rel_ggb)))
ggb_tab <- tibble(unit = id_unit, sex = id_sex, as_tibble(rel_ggb), ggb = exp(rowMeans(log(rel_ggb))))
cat("\ncompleteness of each unit over that of the country, growth balance:\n"); show(ggb_tab)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 3. how wrong is the growth balance? simulated units ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# each unit starts from its population of 1951 and goes through 13 years of deaths,
# births and the migration of section 2, with a known completeness. what is not
# known is drawn (sd): level of mortality 12 %, slope with age 10 % per 40 years,
# coverage of 1964 over 1951 4 %, age groups of the censuses 2 %, migration 30 %.
# these sizes are ASSUMED
sim_one <- function(k) {
  s <- id_sex[k]; i <- id_sex == s
  m5 <- colSums(DD[i, ]) / colSums(sqrt(P1[i, ] * P2[i, ]))
  m1 <- exp(approx(a5 + 2.5, log(m5), 0:99 + 0.5, rule = 2)$y) * exp(rnorm(1, 0, 0.12) + rnorm(1, 0, 0.10) * (0:99 - 40) / 40)
  a <- single(P1[k, ]); mig1 <- c(rep(NM[k, ] / 5, each = 5), rep(0, 15)); dead <- numeric(100)
  births <- seq(a[1], single(P2[k, ])[1], length.out = 14)[-1]
  g <- factor(pmin(0:99 %/% 5 * 5, 80), a5)
  for (y in 1:13) {
    dd <- a * (1 - exp(-m1)); dead <- dead + dd
    a <- pmax(a - dd + mig1, 0); a <- c(births[y], a[1:98], a[99] + a[100])
  }
  noise <- function() exp(rnorm(17, 0, 0.02))
  true <- runif(1, 0.4, 1)
  est <- ggb(P1[k, ] * noise(), as.numeric(tapply(a, g, sum)) * exp(rnorm(1, 0, 0.04)) * noise(),
             rpois(17, as.numeric(tapply(dead, g, sum)) * true) / 13, NM[k, ] * exp(rnorm(1, 0, 0.3)))
  c(true = true, est, ggb = exp(mean(log(est))))
}
sims <- map_dfr(1:60, \(r) map_dfr(seq_along(ids), \(k) tibble(unit = id_unit[k], sex = id_sex[k], r = r, !!!sim_one(k))))
stopifnot(!anyNA(sims))
err <- sims |> pivot_longer(c(all_of(names(windows)), ggb), names_to = "window") |> mutate(e = log(value / true))
sim_tab <- err |> summarise(bias = mean(e), sd = sd(e), rmse = sqrt(mean(e^2)), .by = c(window, sex))
# both sexes together, as used below
sim_both <- sims |> summarise(e = mean(log(ggb / true)), .by = c(unit, r)) |> summarise(bias = mean(e), sd = sd(e), rmse = sqrt(mean(e^2))) |>
  mutate(window = "ggb", sex = "b")
sim_tab <- bind_rows(sim_tab, sim_both)
write_csv(sim_tab |> mutate(across(where(is.double), ~ round(.x, 4))), "output/tables/dept_ggb_simulation_1951-1964.csv")
cat("\nsimulation: error of the growth balance (log scale), one sex and both:\n"); show(sim_tab, 3)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 4. completeness by unit, year and sex ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
idx <- tab("homicide_underreg_completeness_index.csv") |> filter(year %in% years) |>
  transmute(unit, unit_label, year, rel_index = relative_smooth, registered_nonviolent)
check85 <- tab("homicide_underreg_index_validation.csv") |> filter(!is.na(ggb))
e85 <- log(check85$index_dane / check85$ggb); e85 <- e85 - mean(e85)  # only the distribution matters: the level is national
se_index <- sqrt(mean(e85^2))
# both sexes; centred so that the registered deaths of the units keep the national level
gg <- ggb_tab |> arrange(unit, sex) |> summarise(sex_gap = diff(log(ggb)), ggb = exp(mean(log(ggb))), .by = unit) |>
  left_join(idx |> summarise(R = sum(registered_nonviolent), index = exp(mean(log(rel_index))), .by = unit), by = "unit") |>
  mutate(ggb = ggb * sum(R / ggb) / sum(R), index = index * sum(R / index) / sum(R))
gap <- log(gg$ggb / gg$index); se_gap <- sd(gap)
known <- sqrt(se_index^2 + sim_both$sd^2)      # what the gap should be if those errors were all
se_comb <- se_gap / 2; w_index <- 0.5
gg <- gg |> mutate(combined = exp(w_index * log(index) + (1 - w_index) * log(ggb)), shift = log(combined / index))
cat(sprintf("\ngap between the sources (log, sd) %.3f against %.3f from their known errors; error of the average %.3f; correlation of the two %.2f (without territorios %.2f)\n",
            se_gap, known, se_comb, cor(log(gg$index), log(gg$ggb)), with(filter(gg, unit != "territorios"), cor(log(index), log(ggb)))))
show(gg |> select(unit, index, ggb, combined) |> arrange(combined))

reg <- tab("deaths_components_registered_1950-2023.csv") |> filter(year %in% years)
violent_reg <- reg |> transmute(year, sex, age, pattern = violent / ave(violent, year, FUN = sum))
hom <- tab("homicide_total_dept_1950-2019.csv") |> filter(year %in% years) |> select(unit, year, hom_reg, hom_total = hom_total_combined)
ext_share <- rd(paste0(hist_dir, "dane_causas_violentas_dept_1951_1964.csv")) |>
  filter(cause_group %in% c("accident", "suicide"), !grepl("TOTAL", unit), year %in% c(1951, 1952, 1953, 1954, 1955, 1957), num_causa != "") |>
  mutate(unit = unit_of(unit)) |> summarise(n = sum(deaths, na.rm = TRUE), .by = c(unit, year)) |>
  mutate(s = n / sum(n), .by = year) |> summarise(ext_share = mean(s), .by = unit)
stopifnot(nrow(ext_share) == 15, abs(sum(ext_share$ext_share) - 1) < 1e-8)
comp <- deaths |> rename(registered = d) |>
  left_join(pop, by = c("unit", "year", "sex", "age")) |>
  left_join(violent_reg, by = c("year", "sex", "age")) |> left_join(hom, by = c("unit", "year")) |>
  left_join(ext_share, by = "unit") |> left_join(reg |> select(year, sex, age, ext_nat = other_external), by = c("year", "sex", "age")) |>
  mutate(violent = pattern * hom_reg, other_external = ext_share * ext_nat, natural = pmax(registered - violent - other_external, 0))
stopifnot(!anyNA(comp))
nat_c <- m42 |> distinct(year, sex, c_nat = completeness_natural)
stopifnot(nrow(nat_c) == 28)
R5 <- comp |> filter(age >= 5) |> summarise(R = sum(natural + other_external), .by = c(unit, year, sex)) |> left_join(nat_c, by = c("year", "sex"))
rel <- idx |> left_join(gg |> select(unit, shift), by = "unit") |> transmute(unit, year, log_rel = log(rel_index) + shift)
calibrate <- function(eps) R5 |> left_join(rel, by = c("unit", "year")) |> # eps: error of each unit, log scale
  mutate(c_model = pmin(c_nat * exp(log_rel + eps[unit]), 0.995)) |>
  mutate(k = (sum(R) / c_nat - sum(R)) / sum(R * (1 / c_model - 1)), c = 1 / (1 + k * (1 / c_model - 1)), .by = c(year, sex))
units <- sort(unique(comp$unit)); zero <- setNames(numeric(15), units)
cc <- calibrate(zero)
cat("\ncalibration factor k of the omissions, range:", paste(round(range(cc$k), 2), collapse = " to "), "\n")

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 5. rates by component ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
child <- m42 |> filter(age < 5) |> mutate(m = mx_total - mx_crisis, age = if_else(age == 0, "m0", "m1_4")) |> select(year, sex, age, m) |> pivot_wider(names_from = age, values_from = m)   # national rates under five of 42
level <- tab("child_mortality_census1973_departments.csv") |> filter(zone == "total") |> mutate(unit = unit_of(unit)) |>
  summarise(dane = weighted.mean(q5_dane_1985_1990, women * !is.na(q5_dane_1985_1990), na.rm = TRUE), census1973 = weighted.mean(q5_index, women), .by = unit)
stopifnot(nrow(level) == 15, !anyNA(level))
se_child <- sd(log(level$dane / level$census1973)) / 2 # half the disagreement of the two sources
child_base <- comp |> filter(age < 5) |> left_join(child, by = c("year", "sex")) |>
  transmute(unit, year, sex, age, pop, floor_reg = registered / pop, nat = if_else(age == 0, m0, m1_4))
under5 <- function(r, force = FALSE) {
  d <- child_base |> mutate(i = r[unit]) |> mutate(m_u5 = pmax(nat * i * sum(pop) / sum(pop * i), floor_reg), .by = c(year, sex, age))
  if (force) for (j in 1:50) d <- d |> mutate(m_u5 = pmax(m_u5 * sum(nat * pop) / sum(m_u5 * pop), floor_reg), .by = c(year, sex, age))
  select(d, unit, year, sex, age, m_u5)
}
nat_parts <- m42 |> transmute(year, sex, age, ext_adj = mx_other_external * pop, std = qlogis(mx_natural))

# smooth surfaces of the natural deaths at 5-64, registered: the correction by year
# comes after, so that the draws do not fit them again
x_mid <- function(a) a + 2.5
surface <- comp |> filter(age >= 5, age < 80) |> group_by(unit, sex) |> group_modify(function(d, grp) {
  d <- d |> left_join(cc |> filter(unit == grp$unit, sex == grp$sex) |> select(year, c), by = "year") |> mutate(x = x_mid(age))
  m <- gam(natural / c ~ te(x, year, k = c(8, 5), bs = "ps") + offset(log(pop)), family = quasipoisson(), data = d, method = "REML")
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
r_both <- sqrt(r_dane / mean(r_dane) * r_73 / mean(r_73))
adj <- adjust(cc, r_both)
stopifnot(nrow(adj) == nrow(comp), !anyNA(adj$mx_total), all(adj$mx_total > 0))

# draws ====
# only 1954 and 1961, to save time, with the years next to them for the median of 65+
base_draws <- base |> filter(year %in% c(1953:1955, 1960:1962))
draws <- map_dfr(1:300, function(i) {
  e <- setNames(rnorm(15, 0, se_comb), units); r <- r_both * exp(rnorm(15, 0, se_child))
  k <- calibrate(e)
  adjust(k, r, base = base_draws) |> filter(year %in% c(1954, 1961)) |> summary_of() |>
    left_join(k |> select(unit, year, sex, c), by = c("unit", "year", "sex")) |> mutate(i = i)
})
q <- function(x, p) unname(quantile(x, p))
bands <- draws |> summarise(e0_lo90 = q(e0, 0.05), e0_hi90 = q(e0, 0.95), c_lo90 = q(c, 0.05), c_hi90 = q(c, 0.95), .by = c(unit, year, sex))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 6. outputs and checks ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
labels <- distinct(idx, unit, unit_label)
adj <- adj |> left_join(labels, by = "unit") |> mutate(mx_registered = registered / pop, ages_source = if_else(year <= 1956, "raked", if_else(year == 1957, "partly estimated", "printed")))
adj |> transmute(unit, unit_label, year, sex, age, pop, registered, mx_natural, mx_other_external, mx_violent, mx_total, mx_registered, completeness_natural = c, ages_source) |>
  arrange(unit, year, sex, age) |> mutate(across(c(pop, registered), ~ round(.x, 2)), across(c(starts_with("mx_"), completeness_natural), ~ signif(.x, 6))) |>
  write_csv("output/tables/dept_mortality_adjusted_components_1951-1964.csv")
alt <- function(k, r, name, force = FALSE) adjust(k, r, force) |> summary_of() |> mutate(series = name)
summ <- bind_rows(summary_of(adj) |> mutate(series = "adjusted"), summary_of(adj, "mx_registered") |> mutate(series = "registered"),
                  alt(calibrate(setNames(-gg$shift, gg$unit)), r_both, "only the index of 67"),
                  alt(calibrate(setNames(log(gg$ggb / gg$combined), gg$unit)), r_both, "only the growth balance"),
                  alt(cc, r_73, "child mortality of the 1973 census"),
                  alt(cc, r_dane, "child mortality of DANE 1985-1990"), alt(cc, r_both, "under five forced to the national sum", TRUE)) |>
  left_join(labels, by = "unit") |> left_join(bands |> select(unit, year, sex, e0_lo90, e0_hi90) |> mutate(series = "adjusted"), by = c("unit", "year", "sex", "series")) |>
  relocate(series, unit, unit_label)
write_csv(summ |> mutate(across(where(is.double) & !year, ~ signif(.x, 6))), "output/tables/dept_mortality_adjusted_summary_1951-1964.csv")
cc |> left_join(gg |> select(unit, rel_index_period = index, rel_ggb_period = ggb, rel_combined_period = combined), by = "unit") |>
  left_join(labels, by = "unit") |> left_join(bands |> select(unit, year, sex, c_lo90, c_hi90), by = c("unit", "year", "sex")) |>
  transmute(unit, unit_label, year, sex, registered_nonviolent_5plus = R, completeness_national = c_nat, completeness = c, c_lo90, c_hi90, k,
            rel_index_period, rel_ggb_period, rel_combined_period) |>
  mutate(across(where(is.double) & !year, ~ signif(.x, 6))) |> write_csv("output/tables/dept_completeness_1951-1964.csv")

nat <- m42 |> summarise(nat_total = sum(mx_total * pop), nat_u5 = sum((mx_total * pop)[age < 5]), nat_natural5 = sum((mx_natural * pop)[age >= 5]),
                         nat_violent = sum((mx_violent + mx_crisis) * pop), .by = c(year, sex))
sums <- adj |> summarise(total = sum(mx_total * pop), u5 = sum((mx_total * pop)[age < 5]), natural5 = sum((mx_natural * pop)[age >= 5]), violent = sum(mx_violent * pop), .by = c(year, sex)) |>
  left_join(nat, by = c("year", "sex")) |> transmute(year, sex, ratio_total = total / nat_total, ratio_under5 = u5 / nat_u5, ratio_natural_5plus = natural5 / nat_natural5, ratio_violent = violent / nat_violent)
write_csv(sums |> mutate(across(starts_with("ratio"), ~ round(.x, 4))), "output/tables/dept_adjusted_checks_1951-1964.csv")
cat("\nsum of the units over the national series of 42:\n"); show(sums, 3)

cat("\ncompleteness applied (5+) and e0, 1961 (90 % interval), with the alternatives:\n")
e61 <- summ |> filter(year == 1961) |> select(unit, sex, series, e0) |> pivot_wider(names_from = series, values_from = e0)
show(bands |> filter(year == 1961) |> left_join(cc |> select(unit, year, sex, c), by = c("unit", "year", "sex")) |> left_join(e61, by = c("unit", "sex")) |>
       select(unit, sex, c, c_lo90, c_hi90, registered, adjusted, e0_lo90, e0_hi90, any_of(unique(summ$series))) |> arrange(sex, adjusted), 2)

# under five, 1951-1964: registered over adjusted deaths, against the completeness at 5+
u5 <- map_dfr(list(both = r_both, dane = r_dane, census1973 = r_73), \(r) child_base |> mutate(i = r[unit]) |>
                mutate(m = nat * i * sum(pop) / sum(pop * i), .by = c(year, sex, age)) |>
                summarise(v = sum(floor_reg * pop) / sum(m * pop), .by = unit), .id = "src") |>
  pivot_wider(names_from = src, values_from = v) |> left_join(cc |> summarise(c_5plus = weighted.mean(c, R), .by = unit), by = "unit") |> arrange(c_5plus)
cat("\nregistered under five over national x index, BEFORE the floor (over 1 = the index is too low), and completeness applied at 5+:\n"); show(u5)
floored <- adj |> filter(age < 5) |> summarise(at_floor = mean(mx_total <= mx_registered * 1.0001), .by = c(unit, age)) |> pivot_wider(names_from = age, values_from = at_floor, names_prefix = "age_")
cat("\nshare of years at the registered floor:\n"); show(floored)

# e0 of the units in 1985-1989 (50), to see if the order lasts
cod_unit <- tab("dept_mortality_adjusted_components_1985-2023.csv") |> filter(year == 1987) |> mutate(unit67 = unit_of(unit)) |>
  summarise(mx_total = sum(mx_total * pop) / sum(pop), .by = c(unit67, sex, age)) |> transmute(unit = unit67, year = 1987, sex, age, mx_total)
later <- summary_of(cod_unit) |> select(unit, sex, e0_1987 = e0)
cmp <- e61 |> left_join(later, by = c("unit", "sex"))
cat("\nrank correlation of e0 in 1961 with e0 in 1987 (50), across units:\n")
print(cmp |> summarise(across(c(registered, adjusted, `only the index of 67`, `only the growth balance`, `child mortality of the 1973 census`), ~ round(cor(.x, e0_1987, method = "spearman"), 2)), .by = sex) |> as.data.frame())

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 7. figures ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lab_sex <- function(s) factor(s, c("m", "f"), c("Hombres", "Mujeres"))
p1 <- gg |> left_join(labels, by = "unit") |> mutate(unit_label = fct_reorder(unit_label, combined)) |>
  pivot_longer(c(index, ggb, combined), names_to = "src", values_to = "v") |>
  mutate(src = factor(src, c("index", "ggb", "combined"), c("Índice (script 67)", "Balance de crecimiento 1951-1964", "Combinada, la que se usa"))) |>
  ggplot(aes(v, unit_label, colour = src, shape = src)) + geom_vline(xintercept = 1, colour = "grey60") + geom_point(size = 2.6) +
  scale_colour_manual(values = c("#7a7a7a", "#d6641a", "#1f5fa6"), name = NULL) + scale_shape_manual(values = c(16, 17, 18), name = NULL) +
  labs(x = "completitud de la unidad / completitud del país", y = NULL, title = "Completitud del registro de defunciones no violentas, 1951-1964",
       subtitle = "Respecto del país. El nivel nacional sale de la serie ajustada (script 42)") +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title.position = "plot")
ggsave("figures/07_departments/dept_1951-1964_completeness.png", p1, width = 9, height = 5.5, bg = "white", dpi = 150)
p2 <- summ |> filter(year == 1961, series %in% c("adjusted", "registered")) |> mutate(sexo = lab_sex(sex)) |>
  mutate(unit_label = fct_reorder(unit_label, ifelse(series == "adjusted" & sex == "m", e0, NA), .na_rm = TRUE)) |>
  ggplot(aes(e0, unit_label, colour = series)) + geom_errorbar(aes(xmin = e0_lo90, xmax = e0_hi90), orientation = "y", width = 0.25, na.rm = TRUE) + geom_point(size = 2.2) +
  facet_wrap(~sexo) + scale_colour_manual(values = c(adjusted = "#1f5fa6", registered = "#7a7a7a"), labels = c("Ajustada (intervalo de 90 %)", "Con lo registrado"), name = NULL) +
  labs(x = "esperanza de vida al nacer, 1961 (años)", y = NULL, title = "Esperanza de vida al nacer por unidad, 1961",
       subtitle = "El intervalo no incluye la incertidumbre del nivel nacional, de los censos ni de las muertes violentas") +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title.position = "plot")
ggsave("figures/07_departments/dept_1951-1964_e0.png", p2, width = 10, height = 5.5, bg = "white", dpi = 150)
cat("\ndone\n")
