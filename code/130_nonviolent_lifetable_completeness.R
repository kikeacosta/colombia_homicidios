# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 130. Non-violent life table and completeness by age, 1950-2017
#      (control before touching the homicides)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# TEST: nothing here enters the series of the project. 129 shows that the
# method of Romero-Prieto and Meisel-Roca (2019) breaks from the 1980s because
# a model life table cannot hold the violence of young men. Here the model
# life table is fitted to the NON-VIOLENT deaths only, and the violent deaths
# (homicide, undetermined intent, legal intervention; 40) enter as a second
# way out of the population:
#   1. deaths of the non-violent life table (Preston-Bennett with several
#      exits), D = registered non-violent deaths:
#        d(a) ~ D(a) exp( integral 0..a of r(x) + e(x) + v(x) )
#      r growth between censuses, e net emigration, v violent death rate =
#      registered violent deaths / C^theta / population. C, the completeness
#      of the non-violent deaths, is the result, so it is iterated. theta =
#      that of 67, two decimals (0.47); 0 and 1 as sensitivity
#   2. a log-cubic model life table (HMD) gives the rest of the ages, from the
#      probabilities of dying before 10 and before 50:
#        child_igme   5q0 from UN IGME (41); 45q5 from the deaths over 5. the
#                     registration of children then does not matter (central)
#        child_reg    both from the registered deaths, as in the paper
#   3. completeness by age = registered non-violent deaths / (m(x) of the
#      model x population). The reference is 10-49, the ages between the two
#      probabilities that are matched: over 50 the level depends on the shape
#      of the model table and is off by up to a quarter (step 0)
# Populations: census_raw, census_corrected and wpp, as in 129, but the growth
# is the mean of each period between censuses, also in WPP, to match the
# migration, which is only known by period (22: UN DESA stocks, rough before
# 1990). e is run with and without.
#
# Step 0 tests the method on simulated populations with known completeness.
# The control asks four things, by sex and period: do the three populations
# agree (within 0.10), does the mean agree with the completeness used in 42
# (within 0.05), are there years with C over 1, and is there an age group over
# 15 with more registered than modelled deaths (over 1.05)? NRC 1982, WPP 2024
# and the census method of 22 are printed next to it. The limits are a choice;
# the error of the method on simulated populations is about 0.03.
#
# input:  output/tables/deaths_components_registered_1950-2023.csv        (40)
#         output/tables/igme_child_mortality_1950-2023.csv                (41)
#         output/tables/completeness_compared_annual.csv                  (36)
#         output/tables/mortality_adjusted_completeness_variants.csv      (42)
#         data_inter/ddm_census_inputs.rds                                (22)
#         data_input/historical/, data_input/reference/ (as 129)
# output: output/tables/nonviolent_lifetable_completeness.csv
#         output/tables/nonviolent_lifetable_completeness_age.csv
#         output/tables/nonviolent_lifetable_simulation.csv
#         output/tables/nonviolent_lifetable_control.csv
#         figures/04_completeness/nonviolent_lifetable_completeness.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
suppressMessages({library(dplyr); library(tidyr); library(readr); library(ggplot2); library(MortalityEstimate); library(parallel)})

hist <- "data_input/historical/"; ref <- "data_input/reference/"
sexes <- c("m", "f"); a5 <- seq(0, 80, 5)
to5 <- function(age, n) as.numeric(tapply(n, factor(pmin(age %/% 5 * 5, 80), a5), sum))

# ---- functions of 127 --------------------------------------------------------
single <- function(age, n) {
  f <- splinefun(c(age, 101), c(0, cumsum(n)), method = "hyman")
  pmax(diff(f(0:101)), 0)
}
data(HMD719)
hmd <- HMD719 |> mutate(s = c(female = "f", male = "m")[as.character(sex)],
                        x = as.numeric(sub("[-+].*", "", as.character(age))), id = paste(country, year)) |> filter(!is.na(s))
fit_model <- function(s) {
  M <- hmd |> filter(.data$s == .env$s) |> select(id, x, mx) |> pivot_wider(names_from = x, values_from = mx) |> select(-id) |> as.matrix()
  M <- M[apply(M, 1, function(r) all(is.finite(r) & r > 0)), ]
  x <- as.numeric(colnames(M)); M <- M[, order(x)]; x <- sort(x)
  h <- log(1 - lx_from_m(t(M), x)[3, ])
  X <- cbind(1, h, h^2, h^3); B <- qr.solve(X, log(M))
  v <- svd(log(M) - X %*% B)$v[, 1]; v <- v * sign(sum(v[x >= 15 & x <= 50]))
  list(x = x, B = B, v = v)
}
# survivors at the ages x, one column per life table
lx_from_m <- function(m, x) {
  n <- c(diff(x), Inf); a <- ifelse(x == 0, 0.3, ifelse(x == 1, 1.5, n / 2))
  q <- pmin(n * m / (1 + (n - a) * m), 1); q <- q[-length(x), , drop = FALSE]
  rbind(1, apply(1 - q, 2, cumprod))
}
model <- sapply(sexes, fit_model, simplify = FALSE)
# life table that has the given probabilities of dying before 10 and before 50
match_table <- function(mod, q10, q50) {
  mx <- function(p) exp(drop(c(1, p[1], p[1]^2, p[1]^3) %*% mod$B) + p[2] * mod$v)
  i <- match(c(10, 50), mod$x)
  g <- function(p) sum((log(1 - lx_from_m(cbind(mx(p)), mod$x)[i, 1]) - log(c(q10, q50)))^2)
  o <- optim(c(log(q10 * 0.93), 0), g, control = list(reltol = 1e-14, maxit = 500))
  if (o$value > 1e-6) warning("model life table not matched: ", signif(o$value, 3))
  m <- mx(o$par); l <- lx_from_m(cbind(m), mod$x)[, 1]
  k <- length(l); top <- l[k] * exp(-m[k] * (1:4) * 5)            # beyond the open age
  L <- splinefun(c(mod$x, mod$x[k] + (1:4) * 5), c(l, top), method = "hyman")(0:101)
  L <- pmax(cummin(L), 1e-12)                                      # no survivors left: keep the ratios defined
  Lx <- (L[-102] + L[-1]) / 2; Lx[1] <- 0.3 * L[1] + 0.7 * L[2]
  out <- list(Lx = Lx, m = -diff(L) / Lx, e0 = sum(Lx))
  stopifnot(all(is.finite(unlist(out)))); out
}

# ---- populations -------------------------------------------------------------
read_lambda <- function(what) bind_rows(lapply(sexes, function(s)
  read.table(paste0(hist, "lambda_Col_", what, s, ".txt"), header = TRUE) |> setNames(c("year", "age", "n")) |> mutate(sex = s)))
pop_lambda <- read_lambda("Pop")
c18 <- read_csv(paste0(ref, "undata_census_colombia.csv"), show_col_types = FALSE) |>
  filter(year == 2018, area == "Total", sex != "Both Sexes", grepl("^[0-9]+( ?\\+)?$", age)) |>
  transmute(year = 2018, age = as.numeric(gsub("[^0-9]", "", age)), n = value, sex = ifelse(sex == "Male", "m", "f")) |>
  distinct(sex, age, .keep_all = TRUE)
wpp <- read_csv(paste0(ref, "wpp2024_colombia_pop_single_age_1950-2023.csv"), show_col_types = FALSE) |>
  transmute(year = Time, age = AgeGrpStart, m = PopMale * 1000, f = PopFemale * 1000)
cen_y <- c(1938, 1951, 1964, 1973, 1985, 1993, 2005, 2018)
cen_t <- c(1938.5, 1951.35, 1964.54, 1973.81, 1985.79, 1993.81, 2005.5, 2018.5)
cen_raw <- lapply(cen_y, function(y) sapply(sexes, function(s) {
  z <- (if (y == 2018) c18 else pop_lambda) |> filter(year == y, sex == s, age != 999); to5(z$age, z$n) }))
adj73 <- read_csv(paste0(hist, "census_tables/census1973_adjusted_population_units.csv"), show_col_types = FALSE) |> filter(zone == "total")
wpp_tot <- wpp |> summarise(n = sum(m + f), .by = year)
total <- c(8701816, 11548172, 17484508, sum(adj73$total), wpp_tot$n[match(cen_y[-(1:4)], wpp_tot$year)])
cat("census totals (millions):\n"); print(data.frame(census = cen_y, enumerated = round(sapply(cen_raw, sum) / 1e6, 2), corrected = round(total / 1e6, 2)))
stopifnot(!anyNA(unlist(cen_raw)), !anyNA(total), abs(sapply(cen_raw, sum) / total - 1) < 0.12)
cen_adj <- Map(function(x, t) x / sum(x) * t, cen_raw, total)
wpp_y <- sort(unique(wpp$year)); wpp5 <- lapply(wpp_y, function(y) { z <- wpp[wpp$year == y, ]; sapply(sexes, function(s) to5(z$age, z[[s]])) })

# ---- growth + net emigration by period between censuses ------------------------
win <- data.frame(k = 1:7, t1 = cen_t[-8], t2 = cen_t[-1], cod = paste(cen_y[-8], cen_y[-1], sep = "-"))
migr <- read_rds("data_inter/ddm_census_inputs.rds")$migr
mig5 <- lapply(win$cod, function(w) sapply(sexes, function(s) { z <- migr |> filter(cod == w, sex == s); to5(z$age, z$emig - z$immig) }))
at_t <- function(l, time, t) sapply(sexes, function(s) sapply(seq_along(a5), function(i) exp(approx(time, log(sapply(l, function(x) x[i, s])), t, rule = 2)$y)))
wpp_t <- wpp_y + 0.5
cen_wpp <- lapply(cen_t, function(t) at_t(wpp5, wpp_t, t))
pops <- list(census_raw = cen_raw, census_corrected = cen_adj, wpp = cen_wpp)
rate <- function(p, k, mig) (log(pops[[p]][[k + 1]] + mig * mig5[[k]]) - log(pops[[p]][[k]])) / (win$t2[k] - win$t1[k])
level <- function(p, t) if (p == "wpp") at_t(wpp5, wpp_t, t) else at_t(cen_adj, cen_t, t)

# ---- steps 1 to 3 for one sex and year --------------------------------------------
bands <- c("0-4", "5-14", "15-29", "30-44", "45-64", "65+")
cut_age <- function(x) cut(x, c(-1, 4, 14, 29, 44, 64, Inf), labels = bands)
# D, V: registered deaths by age (ages age); N1: population by single age 0-100;
# g: growth + net emigration by 5-year age; q5: 5q0 or NA to take it from D
estimate <- function(s, age, D, V, N1, g, q5, theta) {
  D5 <- to5(age, D); V5 <- to5(age, V); N5 <- to5(0:100, N1); D1 <- to5(pmin(0:100, 80), single(age, D))
  C <- 0.85
  for (it in 1:30) {
    v <- V5 / C^theta / N5; h <- g + v
    dx <- cumprod(c(1, D5[-1] / D5[-17] * exp(2.5 * (h[-1] + h[-17]))))
    if (is.na(q5)) { q10 <- sum(dx[1:2]) / sum(dx); q50 <- sum(dx[1:10]) / sum(dx)
    } else { u <- dx[-1] / sum(dx[-1]); q10 <- 1 - (1 - q5) * (1 - u[1]); q50 <- 1 - (1 - q5) * (1 - sum(u[1:9])) }
    tab <- match_table(model[[s]], q10, q50); M <- tab$m * N1
    new <- sum(D[age >= 10 & age < 50]) / sum(M[11:50])
    if (abs(new - C) < 5e-4) break
    C <- min(max(new, 0.3), 1.5)
  }
  stopifnot(it < 30)
  by <- as.numeric(tapply(D, cut_age(age), sum) / tapply(M, cut_age(0:100), sum))
  list(C = new, C15 = sum(D[age >= 15]) / sum(M[16:101]), C1564 = sum(D[age >= 15 & age < 65]) / sum(M[16:65]), e0 = tab$e0, q45 = 1 - (1 - q50) / (1 - q10), age = setNames(by, bands))
}

# ---- step 0: simulated populations ---------------------------------------------------
# 24 real HMD tables of men with e0 from 52 to 75, stable growth of 2 %,
# violence of Colombian men (rates of 1991 by age, times 0 and 1);
# non-violent deaths registered at 80 %, violent at 80 %^theta
source("code/48_violent_rule.R"); theta_67 <- round(violent_theta(), 2)
comp <- read_csv("output/tables/deaths_components_registered_1950-2023.csv", show_col_types = FALSE)
groups <- sort(unique(comp$age))
v91 <- comp |> filter(year == 1991, sex == "m") |> arrange(age); v91 <- approx(c(0, 3, seq(7.5, 82.5, 5)), v91$violent / v91$pop, 0:100 + 0.5, rule = 2)$y
hm <- hmd |> filter(s == "m") |> arrange(id, x)
e0_hmd <- hm |> summarise(e0 = { n <- c(diff(x), 5); l <- lx_from_m(cbind(mx), x)[, 1]; sum((l + c(l[-1], 0)) / 2 * n) }, .by = id)
pick <- sapply(seq(52, 75), function(z) e0_hmd$id[which.min(abs(e0_hmd$e0 - z))])
grp_sum <- function(z) as.numeric(tapply(z, findInterval(0:100, groups), sum))
sim_one <- function(id0, k, g = 0.02) {
  t0 <- hm |> filter(id == id0); m <- exp(approx(t0$x + c(diff(t0$x), 5) / 2, log(t0$mx), 0:100 + 0.5, rule = 2)$y); m[1] <- t0$mx[1]
  l <- exp(-cumsum(c(0, m + k * v91)))[1:101]; N <- l * exp(-(m + k * v91) / 2) * exp(-g * (0:100 + 0.5)) * 1e6
  q5 <- 1 - exp(-sum(m[1:5])); D <- grp_sum(0.8 * m * N); V <- grp_sum(0.8^theta_67 * k * v91 * N)
  a <- estimate("m", groups, D, V, N, rep(g, 17), q5, theta_67); b <- estimate("m", groups, D + V, 0 * V, N, rep(g, 17), q5, 0)
  data.frame(table = id0, violence = k, true = 0.8, separate_10_49 = a$C, separate_15_64 = a$C1564, together_10_49 = b$C, together_15_64 = b$C1564)
}
cl <- makePSOCKcluster(max(1, min(6, detectCores() - 2)))
clusterEvalQ(cl, suppressMessages({library(dplyr); library(tidyr)})) |> invisible()
clusterExport(cl, setdiff(ls(globalenv()), "cl"))
sg <- expand.grid(id = pick, k = c(0, 1), stringsAsFactors = FALSE)
sim <- bind_rows(clusterMap(cl, sim_one, sg$id, sg$k, .scheduling = "dynamic"))
cat("\nsimulated men, true completeness 0.80; 'together' = model table fitted to all deaths:\n")
print(sim |> pivot_longer(separate_10_49:together_15_64, names_to = "method", values_to = "C") |>
        summarise(mean = round(mean(C), 3), lowest = round(min(C), 3), highest = round(max(C), 3), rmse = round(sqrt(mean((C - 0.8)^2)), 3), .by = c(violence, method)) |> as.data.frame())

# ---- 1950-2017 -------------------------------------------------------------------------
igme <- read_csv("output/tables/igme_child_mortality_1950-2023.csv", show_col_types = FALSE) |> select(year, sex, q5 = q5_igme)
grid <- bind_rows(
  expand.grid(p = names(pops), mig = c(TRUE, FALSE), child = "child_igme", theta = theta_67, stringsAsFactors = FALSE),
  expand.grid(p = names(pops), mig = TRUE, child = "child_reg", theta = theta_67, stringsAsFactors = FALSE),
  data.frame(p = "census_corrected", mig = TRUE, child = "child_igme", theta = c(0, 1)))
one <- function(y, s, p, mig, child, theta) {
  d <- comp |> filter(year == y, sex == s) |> arrange(age); t <- y + 0.5
  k <- max(findInterval(t, win$t1), if (p == "wpp") 2 else 1)              # WPP starts in 1950
  N5 <- level(p, t)[, s]; N <- single(a5, N5); o <- wpp[wpp$year == y & wpp$age >= 80, ]; N[81:101] <- N5[17] * o[[s]] / sum(o[[s]])
  z <- estimate(s, d$age, d$registered - d$violent, d$violent, N, rate(p, k, mig)[, s], if (child == "child_igme") igme$q5[igme$year == y & igme$sex == s] else NA, theta)
  data.frame(year = y, sex = s, population = p, migration = mig, child = child, theta = theta, completeness_10_49 = z$C, completeness_15_64 = z$C1564, completeness_15 = z$C15, e0_nonviolent = z$e0, q45_5 = z$q45, t(z$age), check.names = FALSE)
}
all <- merge(expand.grid(y = 1950:2017, s = sexes, stringsAsFactors = FALSE), grid)
clusterExport(cl, c("igme", "one"))
res <- bind_rows(clusterMap(cl, one, all$y, all$s, all$p, all$mig, all$child, all$theta, .scheduling = "dynamic")) |> arrange(population, desc(migration), child, theta, sex, year)
stopCluster(cl)
stopifnot(!anyNA(res), nrow(res) == 68 * 2 * nrow(grid))

# ---- control -----------------------------------------------------------------------------
lab_per <- c("1950-1957", "1958-1968", "1969-1977", "1978-1985", "1986-1997", "1998-2005", "2006-2017")
period <- function(y) cut(y, c(1949, 1957, 1968, 1977, 1985, 1997, 2005, 2017), labels = lab_per)
main <- res |> filter(child == "child_igme", migration, theta == theta_67)
wide <- main |> mutate(per = period(year)) |>
  summarise(C = mean(completeness_10_49), .by = c(sex, per, population)) |> pivot_wider(names_from = population, values_from = C)
other <- bind_rows(
  read_csv("output/tables/mortality_adjusted_completeness_variants.csv", show_col_types = FALSE) |> filter(variant == "central") |> transmute(year, sex, k = "used_in_42", completeness),
  read_csv("output/tables/completeness_compared_annual.csv", show_col_types = FALSE) |>
    filter(scope == "15+", method %in% c("Implícita en WPP 2024", "DDM, censo sin corregir")) |>
    transmute(year, sex, k = ifelse(grepl("WPP", method), "implied_wpp_15", "ddm_22_15"), completeness)) |>
  filter(year %in% 1950:2017) |> mutate(per = period(year)) |>
  summarise(C = mean(completeness), .by = c(sex, k, per)) |> pivot_wider(names_from = k, values_from = C)
flags <- main |> mutate(per = period(year), over = pmax(`15-29`, `30-44`, `45-64`) > 1.05) |>
  summarise(share_years_C_over_1 = mean(completeness_10_49 > 1), share_years_age_over_1 = mean(over), .by = c(sex, per))
control <- wide |> mutate(mean = (census_raw + census_corrected + wpp) / 3, spread = pmax(census_raw, census_corrected, wpp) - pmin(census_raw, census_corrected, wpp)) |>
  left_join(other, by = c("sex", "per")) |> left_join(flags, by = c("sex", "per")) |>
  mutate(populations_agree = spread <= 0.10, agrees_with_42 = abs(mean - used_in_42) <= 0.05,
         ages_possible = share_years_C_over_1 == 0 & share_years_age_over_1 == 0,
         passes = populations_agree & agrees_with_42 & ages_possible)
cat("\ncontrol by sex and period, completeness at 10-49:\n")
print(control |> mutate(across(where(is.double), \(x) round(x, 2))) |> arrange(sex, per) |> as.data.frame())
cat("\nNRC 1982 (men 0.77 and 0.82, women 0.73 and 0.80, in 1951 and 1964) against:\n")
print(main |> filter(year %in% c(1951, 1964)) |> transmute(year, sex, population, C = round(completeness_10_49, 2)) |> pivot_wider(names_from = population, values_from = C) |> as.data.frame())
cat("\neffect of the other choices on C (mean absolute difference, corrected censuses):\n")
base <- main |> filter(population == "census_corrected") |> select(year, sex, C0 = completeness_10_49)
print(res |> filter(population == "census_corrected") |> left_join(base, by = c("year", "sex")) |>
        summarise(mean_abs_dif = round(mean(abs(completeness_10_49 - C0)), 3), .by = c(migration, child, theta)) |> as.data.frame())
# only a reading for 1950-1961: what the factor of the violent deaths would be
# with this C, for theta = 1 (the assumption of the paper) and that of 67
viol <- comp |> summarise(V = sum(violent), .by = c(year, sex))
cat("\n1950-1961, factor of the registered violent deaths:\n")
print(main |> filter(year <= 1961) |> left_join(viol, by = c("year", "sex")) |>
        summarise(theta_1 = round(sum(V / completeness_10_49) / sum(V), 2), theta_of_67 = round(sum(V / completeness_10_49^theta_67) / sum(V), 2), .by = population) |> as.data.frame())
cat("\nmodelled / registered non-violent deaths, men 15-29 (129, all causes: 0.72 in 1991 and 0.61 in 2010 with WPP):\n")
print(main |> filter(sex == "m", year %in% c(1958, 1991, 2000, 2010)) |> transmute(year, population, r = round(1 / `15-29`, 2)) |> pivot_wider(names_from = year, values_from = r) |> as.data.frame())

# ---- tables and figure ---------------------------------------------------------------------
rd <- function(d) d |> mutate(across(where(is.double) & !any_of(c("year", "theta", "violence", "true")), \(x) round(x, 4)))
write_csv(rd(res |> select(year:q45_5)), "output/tables/nonviolent_lifetable_completeness.csv")
write_csv(rd(main |> select(year, sex, population, `0-4`:`65+`) |> pivot_longer(-c(year, sex, population), names_to = "age", values_to = "completeness")), "output/tables/nonviolent_lifetable_completeness_age.csv")
write_csv(rd(sim), "output/tables/nonviolent_lifetable_simulation.csv")
write_csv(rd(control), "output/tables/nonviolent_lifetable_control.csv")

lab <- c(census_raw = "Censos sin corregir", census_corrected = "Censos corregidos", wpp = "WPP 2024", used_in_42 = "La que usa hoy el proyecto (script 42)")
u42 <- read_csv("output/tables/mortality_adjusted_completeness_variants.csv", show_col_types = FALSE) |>
  filter(variant == "central", year %in% 1950:2017) |> transmute(year, sex, k = "used_in_42", C = completeness)
nrc <- data.frame(year = c(1951, 1964, 1951, 1964), sex = c("m", "m", "f", "f"), C = c(0.774, 0.817, 0.727, 0.800))
sx <- function(s) factor(s, c("m", "f"), c("Hombres", "Mujeres"))
p <- bind_rows(main |> transmute(year, sex, k = population, C = completeness_10_49), u42) |> mutate(k = factor(lab[k], lab), sex = sx(sex)) |>
  ggplot(aes(year, C, colour = k)) + geom_hline(yintercept = 1, colour = "grey50") + geom_line(linewidth = 0.7) +
  geom_point(data = nrc |> mutate(sex = sx(sex)), aes(year, C, shape = "National Research Council (1982)"), inherit.aes = FALSE, size = 2.6) +
  facet_wrap(~sex) + scale_colour_manual(values = c("#9ab8d8", "#1f5fa6", "#1b7f5c", "#d6641a"), name = NULL) + scale_shape_manual(values = 17, name = NULL) +
  labs(x = NULL, y = "Completitud, 10 a 49 años", title = "Completitud de las muertes no violentas según la tabla de vida no violenta",
       subtitle = "El resultado depende de la población que se use. Por encima de 1 no es posible") +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", legend.box = "vertical", panel.grid.minor = element_blank(), plot.margin = margin(6, 18, 6, 6)) +
  guides(colour = guide_legend(nrow = 2))
ggsave("figures/04_completeness/nonviolent_lifetable_completeness.png", p, width = 10, height = 6, bg = "white", dpi = 150)
cat("\nwritten: output/tables/nonviolent_lifetable_*.csv, figures/04_completeness/nonviolent_lifetable_completeness.png\n")
