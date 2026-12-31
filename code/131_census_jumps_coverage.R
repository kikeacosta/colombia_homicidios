# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 131. Can the jumps of the completeness at each census give the coverage of
#      the censuses? Follow-up of 130, 1951-2017
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# TEST: nothing here enters the series of the project. In 130 the completeness
# of the non-violent deaths (ages 10-49) jumps at each census. A change of
# coverage between two censuses shifts the growth rates of the whole period,
# so the jumps carry information on the coverage. Here:
#   log C(y) = g_y(shift of the growth rates) + log coverage interpolated to y
#   log C(y) = smooth series (random walk, sd 0.015 a year) + noise (sd 0.04;
#              0.25 in 1969-1971 and 1978-1979, when registration broke down)
#   unknown: the coverage of the 7 censuses 1951-2018, by sex, the same at all
#   ages. The jumps give only changes: the level comes from NRC 1982 in 1951
#   and 1964 (sd 0.05 in logs) and a loose prior (0.93, sd 0.07 in logs)
# g_y is the method of 130 run on a grid of shifts and interpolated.
#
# Step 0 simulates populations with known coverage and completeness: clean;
# with 5 % on average more omission at 15-34, different in each census; with
# emigration at 15-34 that the method does not know (0.3 % a year from 1965).
#
# What can be checked: the 1973 coverage of the post-census survey (censused
# 20,666,920, adjusted 22,915,229: 0.90), which is NOT used in the fit; the
# coverages against DANE (the priors of 38); men against women; other level
# anchors; and the same treatment of the WPP population. The two census
# populations of 130 differ only in totals, so here they are the same thing:
# their agreement is no longer evidence.
#
# input:  as 130, with the 1973 census as enumerated (census1973_single_age_sex)
# output: output/tables/census_jumps_simulation.csv
#         output/tables/census_jumps_coverage.csv
#         output/tables/census_jumps_completeness.csv
#         figures/04_completeness/census_jumps.png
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
  o <- optim(c(log(q10 * 0.93), 0), g, control = list(reltol = 1e-10, maxit = 500))
  if (o$value > 1e-5) warning("model life table not matched: ", signif(o$value, 3))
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
set.seed(2026)
cen_y <- c(1951, 1964, 1973, 1985, 1993, 2005, 2018)
cen_t <- c(1951.35, 1964.54, 1973.81, 1985.79, 1993.81, 2005.5, 2018.5); len <- diff(cen_t); years <- 1951:2017
c73 <- read_csv(paste0(hist, "census_tables/census1973_single_age_sex.csv"), show_col_types = FALSE) |> filter(!is.na(age_start), !grepl("total", age, ignore.case = TRUE)) |>
  distinct(age_start, .keep_all = TRUE) |> select(age = age_start, m = male, f = female) |> pivot_longer(c(m, f), names_to = "sex", values_to = "n")
stopifnot(abs(sum(c73$n) / 20666920 - 1) < 0.002)
cen <- lapply(cen_y, function(y) sapply(sexes, function(s) {
  z <- (if (y == 2018) c18 else if (y == 1973) c73 |> mutate(year = 1973) else pop_lambda) |> filter(year == y, sex == s, age != 999); to5(z$age, z$n) }))
wpp_y <- sort(unique(wpp$year)); wpp5 <- lapply(wpp_y, function(y) { z <- wpp[wpp$year == y, ]; sapply(sexes, function(s) to5(z$age, z[[s]])) })
cen_wpp <- lapply(cen_t, function(t) sapply(sexes, function(s) sapply(1:17, function(i) exp(approx(wpp_y + 0.5, log(sapply(wpp5, function(x) x[i, s])), t)$y))))
migr <- read_rds("data_inter/ddm_census_inputs.rds")$migr
mig5 <- lapply(paste(cen_y[-7], cen_y[-1], sep = "-"), function(w) sapply(sexes, function(s) { z <- migr |> filter(cod == w, sex == s); to5(z$age, z$emig - z$immig) }))
source("code/48_violent_rule.R"); theta_67 <- round(violent_theta(), 2)
comp <- read_csv("output/tables/deaths_components_registered_1950-2023.csv", show_col_types = FALSE)
igme <- read_csv("output/tables/igme_child_mortality_1950-2023.csv", show_col_types = FALSE) |> select(year, sex, q5 = q5_igme)
groups <- sort(unique(comp$age)); win_of <- function(y) findInterval(y + 0.5, cen_t)

# ---- completeness at 10-49 of one year, as in 130 (theta of 67, 5q0 given) ----------
# two rounds are enough: the violent rate hardly depends on the completeness
estimate <- function(s, D, V, N1, g, q5) {
  D5 <- to5(groups, D); V5 <- to5(groups, V); N5 <- to5(0:100, N1); C <- 0.85; a <- groups >= 10 & groups < 50
  for (it in 1:2) {
    h <- g + V5 / C^theta_67 / N5; dx <- cumprod(c(1, D5[-1] / D5[-17] * exp(2.5 * (h[-1] + h[-17])))); u <- dx[-1] / sum(dx[-1])
    tab <- match_table(model[[s]], 1 - (1 - q5) * (1 - u[1]), 1 - (1 - q5) * (1 - sum(u[1:9])))
    C <- sum(D[a]) / sum((tab$m * N1)[11:50])
  }
  C
}
shifts <- c(-0.03, -0.015, 0, 0.015, 0.03)      # added to the growth rates of a period
old_age <- lapply(setNames(sexes, sexes), function(s) sapply(years, function(y) { o <- wpp[wpp$year == y & wpp$age >= 80, ]; o[[s]] / sum(o[[s]]) }))
# log C of a year on the grid of shifts, for a list of 7 census populations
one <- function(y, s, P, M, D, V, q5) {
  k <- win_of(y); w <- (y + 0.5 - cen_t[k]) / len[k]
  N5 <- exp((1 - w) * log(P[[k]][, s]) + w * log(P[[k + 1]][, s])); N <- single(a5, N5); N[81:101] <- N5[17] * old_age[[s]][, y - 1950]
  g <- (log(P[[k + 1]][, s] + M[[k]][, s]) - log(P[[k]][, s])) / len[k]
  sapply(shifts, function(d) log(estimate(s, D, V, N, g + d, q5)))
}
# ---- coverage from the continuity of C ---------------------------------------------
bad <- years %in% c(1969:1971, 1978:1979); nk <- length(cen_t)
smooth_cov <- function(noise = 0.04, walk = 0.015) { K <- 0.25 + walk^2 * outer(years - 1950, years - 1950, pmin); list(K = K, S = K + diag(ifelse(bad, 0.25, noise)^2)) }
fk <- win_of(years); fw <- (years + 0.5 - cen_t[fk]) / len[fk]
# log C of the 67 years for a vector of log coverages
logC <- function(G, lk) { d <- -diff(lk) / len; sapply(seq_along(years), function(i) G[[i]](d[fk[i]])) + (1 - fw) * lk[fk] + fw * lk[fk + 1] }
fit <- function(Gm, anchor, prior = rep(log(0.93), nk), prior_sd = 0.07, sm = smooth_cov(), draws = 200) {
  G <- lapply(seq_along(years), function(i) splinefun(shifts, Gm[, i], method = "natural")); Si <- solve(sm$S); mu <- log(0.85)
  obj <- function(lk) { r <- logC(G, lk) - mu; f <- mu + drop(sm$K %*% (Si %*% r))
    0.5 * drop(r %*% Si %*% r) + 0.5 * sum(((lk - prior) / prior_sd)^2) + 0.5 * sum(((approx(years, f, anchor$year)$y - log(anchor$C)) / 0.05)^2) }
  o <- optim(prior, obj, method = "BFGS", hessian = TRUE, control = list(maxit = 300)); stopifnot(o$convergence == 0)
  sm_C <- function(lk) mu + drop(sm$K %*% (Si %*% (logC(G, lk) - mu)))
  R <- chol(solve(o$hessian)); Z <- replicate(draws, o$par + drop(rnorm(nk) %*% R)); CC <- apply(Z, 2, sm_C)
  list(k = exp(o$par), k_sd = apply(Z, 1, sd), raw = exp(logC(G, o$par)), C = exp(sm_C(o$par)), lo = exp(apply(CC, 1, quantile, 0.025)), hi = exp(apply(CC, 1, quantile, 0.975)))
}
anchor_nrc <- list(m = data.frame(year = c(1951, 1964), C = c(0.774, 0.817)), f = data.frame(year = c(1951, 1964), C = c(0.727, 0.800)))

# ---- step 0: simulated men, 1951-2018 --------------------------------------------------
hm <- hmd |> filter(s == "m") |> arrange(id, x)
e0_hmd <- hm |> summarise(e0 = { n <- c(diff(x), 5); l <- lx_from_m(cbind(mx), x)[, 1]; sum((l + c(l[-1], 0)) / 2 * n) }, .by = id)
m1 <- function(e) { t0 <- hm |> filter(id == e0_hmd$id[which.min(abs(e0_hmd$e0 - e))]); m <- exp(approx(t0$x + c(diff(t0$x), 5) / 2, log(t0$mx), 0:100 + 0.5, rule = 2)$y); m[1] <- t0$mx[1]; log(m) }
mA <- m1(52); mB <- m1(74); m_t <- function(t) { w <- min(max((t - 1951) / 67, 0), 1); exp((1 - w) * mA + w * mB) }
v_t <- lapply(setNames(1951:2018, 1951:2018), function(y) { d <- comp |> filter(year == y, sex == "m") |> arrange(age); approx(c(0, 3, seq(7.5, 82.5, 5)), d$violent / d$pop, 0:100 + 0.5, rule = 2)$y })
grp_sum <- function(z) as.numeric(tapply(z, findInterval(0:100, groups), sum))
simulate <- function(emig) {
  t <- 1850; N <- 1000 * exp(-cumsum(m_t(0)) - 0.02 * 0:100); B <- 1000; pop <- list(); dth <- list()
  gb <- function(t) approx(c(1850, 1940, 1965, 1990, 2018), c(0.018, 0.03, 0.012, 0.002, -0.008), t)$y
  for (t in 1850:2018) {
    v <- if (t >= 1951) v_t[[as.character(t)]] else 0 * N; e <- if (t >= 1965) ifelse(0:100 %in% 15:34, emig, 0) else 0; m <- m_t(t); h <- m + v + e
    L <- N * (1 - exp(-h)) / h
    if (t >= 1951) { pop[[as.character(t)]] <- N; dth[[as.character(t)]] <- list(D = m * L, V = v * L) }
    B <- B * exp(gb(t)); S <- N * exp(-h); N <- c(B, S[-101]); N[101] <- N[101] + S[101]
  }
  yy <- as.numeric(names(pop)); at <- function(t) exp(sapply(1:101, function(i) approx(yy, log(sapply(pop, `[`, i)), t, rule = 2)$y))
  list(cen = lapply(cen_t, function(t) cbind(m = to5(0:100, at(t)))), dth = dth)
}
zero <- lapply(1:6, function(k) matrix(0, 17, 1, dimnames = list(NULL, "m")))
extra <- c(0.02, 0.08, 0.03, 0.09, 0.05, 0.01, 0.07)         # more omission at 15-34, by census (mean 5 %)
base <- simulate(0); emi <- simulate(0.003)
scen <- list(clean = base, young_omission = list(cen = Map(function(P, u) { P[4:7, ] <- P[4:7, ] * (1 - u); P }, base$cen, extra), dth = base$dth), hidden_emigration = emi)

cl <- makePSOCKcluster(max(1, min(6, detectCores() - 2)))
clusterEvalQ(cl, suppressMessages({library(dplyr); library(tidyr)})) |> invisible()
clusterExport(cl, setdiff(ls(globalenv()), "cl"))
sgrid <- function(sc) parSapply(cl, years, function(y, sc) { S <- scen[[sc]]; d <- S$dth[[as.character(y)]]; one(y, "m", S$cen, zero, grp_sum(d$D), grp_sum(d$V), 1 - exp(-sum(m_t(y)[1:5]))) }, sc)
Gs <- sapply(names(scen), sgrid, simplify = FALSE)
true_C <- 0.76 + 0.15 * plogis((years - 1985) / 8)
sim <- bind_rows(lapply(names(scen), function(sc) bind_rows(lapply(1:25, function(r) {
  k0 <- log(runif(nk, 0.85, 1)); noise <- rnorm(length(years), 0, 0.03); lev <- (1 - fw) * k0[fk] + fw * k0[fk + 1]
  G0 <- lapply(seq_along(years), function(i) splinefun(shifts, Gs[[sc]][, i], method = "natural")); dk <- diff(k0) / len
  # what the method sees with the enumerated counts
  Go <- sapply(seq_along(years), function(i) G0[[i]](shifts + dk[fk[i]]) - lev[i] + log(true_C[i]) + noise[i])
  an <- data.frame(year = c(1951, 1964), C = true_C[c(1, 14)] * exp(rnorm(2, 0, 0.05)))
  raw <- exp(Go[3, ]); raw <- raw * mean(an$C) / mean(raw[c(1, 14)])                        # no correction, level of the anchors
  z <- fit(Go, an, draws = 100)
  data.frame(scenario = sc, run = r, rmse_uncorrected = sqrt(mean((raw - true_C)^2)), rmse_corrected = sqrt(mean((z$C - true_C)^2)),
             rmse_after_1985 = sqrt(mean((z$C - true_C)[years > 1985]^2)), rmse_coverage = sqrt(mean((z$k - exp(k0))^2)), inside_95 = mean(true_C >= z$lo & true_C <= z$hi))
}))))
cat("\nsimulated men, error of the completeness (25 draws of coverage by scenario):\n")
print(sim |> summarise(across(-run, \(x) round(mean(x), 3)), .by = scenario) |> as.data.frame())

# ---- real data ------------------------------------------------------------------------------
Pops <- list(census = cen, wpp = cen_wpp); clusterExport(cl, "Pops")
rg <- expand.grid(y = years, s = sexes, p = names(Pops), stringsAsFactors = FALSE)
G <- clusterMap(cl, function(y, s, p) { d <- comp[comp$year == y & comp$sex == s, ]; d <- d[order(d$age), ]
  one(y, s, Pops[[p]], mig5, d$registered - d$violent, d$violent, igme$q5[igme$year == y & igme$sex == s]) }, rg$y, rg$s, rg$p, .scheduling = "dynamic")
stopCluster(cl)
grid_of <- function(s, p) do.call(cbind, G[rg$s == s & rg$p == p]); stopifnot(!anyNA(unlist(G)))

set.seed(2026)

anchor_wpp <- list(m = data.frame(year = c(1951, 1964), C = c(0.76, 0.95)), f = data.frame(year = c(1951, 1964), C = c(0.82, 0.95)))
dane <- c(0.95, 0.97, 20666920 / 22915229, 0.91, 0.94, 0.985, 0.915)      # 38; 1973 post-census survey
specs <- list(
  main = list(p = "census"), wpp_population = list(p = "wpp", prior = rep(0, nk)),
  no_anchor = list(p = "census", keep = 0), only_1951 = list(p = "census", keep = 1), anchor_wpp_2024 = list(p = "census", an = anchor_wpp),
  loose_prior = list(p = "census", sd = 0.15), walk_0.03 = list(p = "census", walk = 0.03), walk_0.0075 = list(p = "census", walk = 0.0075))
fits <- list()
for (n in names(specs)) for (s in sexes) { q <- specs[[n]]; an <- (if (is.null(q$an)) anchor_nrc else q$an)[[s]]; if (!is.null(q$keep)) an <- an[q$keep, ]
  fits[[paste(n, s)]] <- fit(grid_of(s, q$p), an, prior = if (is.null(q$prior)) rep(log(0.93), nk) else q$prior, prior_sd = if (is.null(q$sd)) 0.07 else q$sd,
                             sm = smooth_cov(walk = if (is.null(q$walk)) 0.015 else q$walk)) }
cover <- bind_rows(lapply(names(fits), function(n) data.frame(spec = sub(" .$", "", n), sex = sub(".* ", "", n), census = cen_y, coverage = fits[[n]]$k, sd = fits[[n]]$k_sd, dane = dane)))
ser <- bind_rows(lapply(names(fits), function(n) data.frame(spec = sub(" .$", "", n), sex = sub(".* ", "", n), year = years, C_raw = fits[[n]]$raw, C = fits[[n]]$C, lo = fits[[n]]$lo, hi = fits[[n]]$hi)))
cat("\ncoverage of the censuses (dane: 38 and, in 1973, the post-census survey; none is used):\n")
print(cover |> mutate(coverage = round(coverage, 2)) |> select(-sd) |> pivot_wider(names_from = census, values_from = coverage, id_cols = c(spec, sex)) |> as.data.frame()); print(round(dane, 2))
cat("sd, main:\n"); print(round(sapply(sexes, function(s) fits[[paste("main", s)]]$k_sd), 3))
lab_per <- c("1951-1957", "1958-1968", "1969-1977", "1978-1985", "1986-1997", "1998-2005", "2006-2017")
period <- function(y) cut(y, c(1950, 1957, 1968, 1977, 1985, 1997, 2005, 2017), labels = lab_per)
u42 <- read_csv("output/tables/mortality_adjusted_completeness_variants.csv", show_col_types = FALSE) |> filter(variant == "central", year %in% years) |> transmute(spec = "used_in_42", sex, year, C = completeness)
per <- bind_rows(ser, u42) |> mutate(per = period(year)) |> summarise(C = mean(C), .by = c(spec, sex, per))
cat("\ncompleteness at 10-49 by period:\n"); print(per |> mutate(C = round(C, 2)) |> pivot_wider(names_from = per, values_from = C) |> arrange(sex) |> as.data.frame())
cat("\nwidth of the 95 % interval, main:\n"); print(ser |> filter(spec == "main") |> mutate(per = period(year)) |> summarise(w = round(mean(hi - lo), 2), .by = c(sex, per)) |> pivot_wider(names_from = per, values_from = w) |> as.data.frame())
cat("\nmean absolute difference with DANE and correlation over the 7 censuses; a constant coverage of 0.93 gives", round(mean(abs(0.93 - dane)), 3), ":\n")
print(cover |> summarise(mad = round(mean(abs(coverage - dane)), 3), r = round(cor(coverage, dane), 2), dif_1973 = round((coverage - dane)[census == 1973], 3), .by = c(spec, sex)) |> as.data.frame())
gap <- per |> filter(spec %in% c("main", "wpp_population")) |> pivot_wider(names_from = spec, values_from = C)
cat("\nlargest difference between the two populations by period:", round(max(abs(gap$main - gap$wpp_population)), 3), "\n"); print(table(raw_over_1 = ser$C_raw[ser$spec == "main"] > 1))
v <- ser |> filter(spec == "main") |> left_join(u42 |> select(sex, year, C42 = C), by = c("sex", "year")) |> mutate(per = period(year))
cat("\nmain against 42, and what it would mean for the deaths corrected with theta", theta_67, "and 1:\n")
print(v |> summarise(ours = mean(C), used_42 = mean(C42), years_42_inside_95 = mean(C42 >= lo & C42 <= hi), nonviolent = mean(C42 / C), violent_theta_67 = mean((C42 / C)^theta_67), .by = c(sex, per)) |> mutate(across(where(is.double), \(x) round(x, 2))) |> as.data.frame())

# ---- tables and figure -------------------------------------------------------------------------
rd <- function(d) d |> mutate(across(where(is.double) & !any_of("year"), \(x) round(x, 4)))
write_csv(rd(sim), "output/tables/census_jumps_simulation.csv"); write_csv(rd(cover), "output/tables/census_jumps_coverage.csv"); write_csv(rd(ser), "output/tables/census_jumps_completeness.csv")
sx <- function(s) factor(s, c("m", "f"), c("Hombres", "Mujeres"))
lab <- c("Sin corregir la cobertura (0,93 en todos los censos)", "Cobertura estimada, con intervalo del 95 %", "La que usa hoy el proyecto (script 42)")
flat <- bind_rows(lapply(sexes, function(s) { Gm <- grid_of(s, "census"); data.frame(sex = s, year = years, C = 0.93 * exp(Gm[3, ]), k = lab[1]) }))
g <- bind_rows(flat, v |> transmute(sex, year, C, k = lab[2]), u42 |> transmute(sex, year, C, k = lab[3])) |> mutate(sex = sx(sex), k = factor(k, lab))
nrc <- bind_rows(lapply(sexes, function(s) data.frame(sex = s, anchor_nrc[[s]]))) |> mutate(sex = sx(sex))
p <- ggplot(g, aes(year, C)) + geom_vline(xintercept = cen_t, colour = "grey85", linetype = 2) + geom_hline(yintercept = 1, colour = "grey50") +
  geom_ribbon(data = v |> mutate(sex = sx(sex)), aes(ymin = lo, ymax = hi), fill = "#1f5fa6", alpha = 0.15) + geom_line(aes(colour = k), linewidth = 0.7) +
  geom_point(data = nrc, aes(shape = "National Research Council (1982), usado como nivel"), size = 2.6) + facet_wrap(~sex) +
  scale_colour_manual(values = c("grey60", "#1f5fa6", "#d6641a"), name = NULL) + scale_shape_manual(values = 17, name = NULL) +
  labs(x = NULL, y = "Completitud, 10 a 49 años", title = "Completitud de las muertes no violentas al estimar la cobertura de los censos",
       subtitle = "Líneas verticales: censos. Los saltos en cada censo se leen como cambios de cobertura") +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", legend.box = "vertical", legend.direction = "vertical", panel.grid.minor = element_blank(), plot.margin = margin(6, 18, 6, 6))
ggsave("figures/04_completeness/census_jumps.png", p, width = 10, height = 6.5, bg = "white", dpi = 150)
cat("\nwritten: output/tables/census_jumps_*.csv, figures/04_completeness/census_jumps.png\n")
