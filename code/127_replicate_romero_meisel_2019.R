# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 127. Replication of Romero-Prieto and Meisel-Roca (2019), Análisis
#      demográfico de la Violencia en Colombia (Cuadernos de Historia
#      Económica 50, Banco de la República): violent deaths 1945-1969, Cuadro 1
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# Their violent deaths are homicides PLUS SUICIDES (section 2.3). Steps, with
# the numbers of their equations:
#   1. censuses 1938, 1951, 1964 and 1973 by sex and 5-year age, raised to the
#      totals corrected for coverage, interpolated by year -> growth rates r(x,t)
#      (0-4 of 1973 replaced by the value that best fits the projection)
#   2. registered deaths by age and r(x,t) -> life table deaths d(x) of each
#      year (eq. 4, Preston-Bennett as in Merli 1998)
#   3. only the probabilities of dying before 10 and before 50 are kept; the
#      rest comes from a log-cubic model life table fitted to HMD tables
#      (after Wilmoth et al. 2012)
#   4. birth rate (eq. 5.1) and projection by single ages from 1938.5, closed
#      population, 1.05 boys per girl (eq. 6)
#   5. violent deaths = sum over ages of m(x) * share of violent deaths among
#      the registered deaths of that age * projected population (eqs. 7 and 8);
#      net version: the share minus that of 1945-47, never below zero (eq. 9)
#
# What the paper leaves open, and the choice made here:
#   - interpolation of the censuses: exponential between censuses ("exp") or a
#     natural spline of the log population ("spline"); both are run
#   - the HMD tables: they use 24 countries to 2016; here the 719 tables of
#     the package MortalityEstimate (HMD719)
#   - the totals of Flórez (2000): not at hand; the totals the paper quotes
#     (8.7, 11.5, 17.5 and 22.9 million) match the ones used here
#   - ages of LAMBdA 1938-1949 are 10-year groups from 40 and 70+: split with
#     a monotone spline and, over 70, with the distribution of 1950
#
#   - the share of violent deaths of 1945-47 (eq. 9): the three years pooled,
#     by sex and single age
# In 1950 the national total is observed and the ages are those of 1951.
#
# input:  data_input/historical/ (lambda_*, census_tables/, dane_defunciones_*)
#         data_input/reference/who_causes_age_colombia_1953-1977.csv
#         data_input/reference/romero_meisel_2019_violent_deaths_1945_1969.csv
# output: output/tables/replication_romero_meisel_2019.csv
#         output/tables/replication_romero_meisel_2019_checks.csv
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
suppressMessages({library(dplyr); library(tidyr); library(readr); library(MortalityEstimate)})

hist <- "data_input/historical/"
sexes <- c("m", "f")
a5 <- seq(0, 80, 5)                       # 5-year groups, 80+ open
census_t <- c(1938.5, 1951.35, 1964.54, 1973.81)
adj73 <- read_csv(paste0(hist, "census_tables/census1973_adjusted_population_units.csv"), show_col_types = FALSE) |> filter(zone == "total")
census_total <- c(8701816, 11548172, 17484508, sum(adj73$total))   # 1973: adjusted for coverage, all units

# ---- 1. censuses by sex and 5-year age --------------------------------------
to5 <- function(age, n) as.numeric(tapply(n, factor(pmin(age %/% 5 * 5, 80), a5), sum))
ct <- paste0(hist, "census_tables/")
c38 <- read_csv(paste0(ct, "census1938_single_age_sex.csv"), show_col_types = FALSE)
c51 <- read_csv(paste0(ct, "census1951_dept_age5_sex_1938_1951.csv"), show_col_types = FALSE) |>
  filter(census_year == 1951, unit == "Total nacional")
c64 <- read_csv(paste0(ct, "census1964_single_age_sex_zone.csv"), show_col_types = FALSE) |> filter(zone == "total")
c73 <- read_csv(paste0(ct, "census1973_single_age_sex.csv"), show_col_types = FALSE)
census <- lapply(list(c38, c51, c64, c73), function(d) {
  d <- d |> filter(!is.na(age_start), !grepl("total", age, ignore.case = TRUE))
  sapply(c(m = "male", f = "female"), function(s) to5(d$age_start, d[[s]]))
})
cat("census totals read:", sapply(census, sum), "\ntotals used:       ", census_total, "\n")
stopifnot(!anyNA(unlist(census)), abs(sapply(census, sum) / census_total - 1) < 0.12)
census <- Map(function(x, tot) x / sum(x) * tot, census, census_total)

# ---- registered deaths, all causes, by sex and age --------------------------
read_deaths <- function(s) {
  d <- read.table(paste0(hist, "lambda_Col_Deaths", s, ".txt"), header = TRUE) |> filter(Year >= 1938, Year <= 1973)
  spread70 <- d |> filter(Year == 1950, Age %in% c(70, 75, 80, 85))
  lapply(split(d, d$Year), function(z) {
    unk <- sum(z$Deaths[z$Age == 999]); z <- z[z$Age != 999, ]
    if (max(z$Age) == 70) {
      z <- rbind(z[z$Age < 70, ], data.frame(Year = z$Year[1], Age = spread70$Age,
                 Deaths = z$Deaths[z$Age == 70] * spread70$Deaths / sum(spread70$Deaths)))
    }
    z$Deaths <- z$Deaths * (1 + unk / sum(z$Deaths)); z
  })
}
deaths <- sapply(sexes, read_deaths, simplify = FALSE)
# 1972 is missing: mean of 1971 and 1973 (only used to project up to the census of 1973)
for (s in sexes) { z <- deaths[[s]][["1971"]]; z$Deaths <- (z$Deaths + deaths[[s]][["1973"]]$Deaths) / 2; deaths[[s]][["1972"]] <- z }
# single ages 0-100 from grouped deaths: monotone spline of the cumulative (p. 12)
single <- function(age, n) {
  f <- splinefun(c(age, 101), c(0, cumsum(n)), method = "hyman")
  pmax(diff(f(0:101)), 0)
}

# ---- violent deaths (homicide + suicide) by sex and age ---------------------
who <- read_csv("data_input/reference/who_causes_age_colombia_1953-1977.csv", show_col_types = FALSE) |>
  filter(Year <= 1969, (List == "07A" & Cause %in% c("A148", "A149")) | (List == "08A" & Cause %in% c("A147", "A148")))
stopifnot(nrow(who) == 17 * 4)
who_age <- c(0, 1, 5 * (1:17))            # 85+ closes the list
v_who <- who |> rowwise() |>
  mutate(v = list({
    x <- c_across(Deaths2:Deaths26); x[is.na(x)] <- 0
    g <- c(x[1], sum(x[2:5]), x[6:21], sum(x[22:24]))
    stopifnot(abs(sum(g) + x[25] - Deaths1) < 0.5)
    if (sum(g) > 0) g * (1 + x[25] / sum(g)) else g
  })) |> ungroup() |>
  select(year = Year, sex = Sex, v) |> mutate(age = list(who_age)) |> unnest(c(v, age)) |>
  summarise(v = sum(v), .by = c(year, sex, age)) |> mutate(sex = sexes[sex])
v_dane <- read_csv(paste0(hist, "dane_defunciones_causas_edad_1951_1952.csv"), show_col_types = FALSE) |>
  filter(num_causa %in% c("40", "41")) |>
  mutate(year = anio, sex = ifelse(sexo == "hombres", "m", "f"),
         age = suppressWarnings(as.numeric(sub("[-+].*", "", edad))), age = ifelse(age == 2, 1, age)) |>
  summarise(v = sum(defunciones), .by = c(year, sex, age)) |>
  mutate(v = v * (1 + sum(v[is.na(age)]) / sum(v[!is.na(age)])), .by = c(year, sex)) |> filter(!is.na(age))
# 1945-1949: script 128. 1950: national total (yearbook 1951-1952, table 45)
# with the sex and ages of 1951
v_1945 <- read_csv(paste0(hist, "dane_homicidios_suicidios_edad_1945_1949.csv"), show_col_types = FALSE) |>
  mutate(year = anio, sex = ifelse(sexo == "hombres", "m", "f"),
         age = case_when(edad %in% c("<1 mes", "1-11 meses") ~ 0, edad == "no especificada" ~ NA, edad == "2-4" ~ 1,
                         TRUE ~ suppressWarnings(as.numeric(sub("[-+].*", "", edad))))) |>
  summarise(v = sum(defunciones), .by = c(year, sex, age)) |>
  mutate(v = v * (1 + sum(v[is.na(age)]) / sum(v[!is.na(age)])), .by = c(year, sex)) |> filter(!is.na(age)) |> arrange(year, sex, age)
nat <- read_csv(paste0(hist, "dane_defunciones_causas_1949_1952_nacional.csv"), show_col_types = FALSE) |>
  filter(num_causa %in% c("40", "41"))
stopifnot(abs(sum(v_1945$v[v_1945$year == 1949]) - sum(nat$d1949)) < 0.5)
v_1950 <- v_dane |> filter(year == 1951) |> mutate(year = 1950, v = v / sum(v) * sum(nat$d1950))
violent <- bind_rows(v_1945, v_1950, v_dane, v_who) |> arrange(year, sex, age)
# share of violent deaths of 1945-47 by single age
share0 <- lapply(setNames(sexes, sexes), function(s) {
  one <- function(y) { v <- violent |> filter(year == y, sex == s); d <- deaths[[s]][[as.character(y)]]
    cbind(single(v$age, v$v), single(d$Age, d$Deaths)) }
  z <- Reduce(`+`, lapply(1945:1947, one)); r <- z[, 1] / z[, 2]; r[!is.finite(r)] <- 0; pmin(r, 1)
})

# ---- 3. log-cubic model life table from HMD ---------------------------------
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

# ---- 1-5. the whole chain for one way of interpolating the censuses ----------
run <- function(interp, k73) {
  cen <- census; cen[[4]][1, ] <- cen[[4]][1, ] * k73      # more children, same total
  cen[[4]] <- cen[[4]] / sum(cen[[4]]) * census_total[4]
  logN <- function(s, i, t) {
    y <- log(sapply(cen, function(x) x[i, s]))
    if (interp == "exp") approx(census_t, y, t, rule = 2)$y else splinefun(census_t, y, method = "natural")(t)
  }
  start <- lapply(setNames(sexes, sexes), function(s) {
    n <- cen[[1]][, s]; f <- splinefun(c(a5, 101), c(0, cumsum(n)), method = "hyman"); pmax(diff(f(0:101)), 0)
  })
  Z <- start; out <- list(); chk <- list()
  for (y in 1938:1973) {
    tab <- list(); r1 <- list()
    for (s in sexes) {
      tt <- if (y == 1938) c(1938.5, 1939.5) else c(y, y + 1)
      r <- sapply(seq_along(a5), function(i) diff(logN(s, i, tt)))
      d <- deaths[[s]][[as.character(y)]]
      D <- as.numeric(tapply(d$Deaths, factor(pmin(d$Age %/% 5 * 5, 80), a5), sum))
      if (nrow(d) < 19) { d1 <- single(d$Age, d$Deaths); D <- to5(0:100, d1) }
      dx <- cumprod(c(1, D[-1] / D[-length(D)] * exp(2.5 * (r[-1] + r[-length(r)]))))          # eq. 4
      dx <- dx / sum(dx)
      tab[[s]] <- match_table(model[[s]], sum(dx[1:2]), sum(dx[1:10]))
      r1[[s]] <- approx(a5 + 2.5, r, 0:100 + 0.5, rule = 2)$y
    }
    N <- sapply(Z, sum)
    if (y == 1973) child73 <- sum(sapply(Z, function(z) sum(z[1:5]))) / sum(cen[[4]][1, ])   # projected / census
    v <- violent |> filter(year == y)
    if (nrow(v)) for (s in sexes) {
      d <- deaths[[s]][[as.character(y)]]
      R <- single(v$age[v$sex == s], v$v[v$sex == s]) / single(d$Age, d$Deaths)                # eq. 8
      R[!is.finite(R)] <- 0
      out[[length(out) + 1]] <- data.frame(year = y, sex = s, registered = sum(v$v[v$sex == s]),
        replicated = sum(tab[[s]]$m * pmin(R, 1) * Z[[s]]),
        replicated_net = sum(tab[[s]]$m * pmax(pmin(R, 1) - share0[[s]], 0) * Z[[s]]), pop = N[[s]])                       # eqs. 7 and 9
    }
    b <- 1 / sapply(sexes, function(s) sum(tab[[s]]$Lx * exp(-(cumsum(r1[[s]]) - r1[[s]] / 2))))  # eq. 5.1
    chk[[length(chk) + 1]] <- data.frame(year = y, sex = sexes, e0 = sapply(tab, `[[`, "e0"), birth_rate = b, pop = N,
      deaths = sapply(sexes, function(s) sum(tab[[s]]$m * Z[[s]])),
      reg = sapply(sexes, function(s) sum(deaths[[s]][[as.character(y)]]$Deaths)))
    B <- sum(b * N) * (1 + mean(sapply(sexes, function(s) diff(logN(s, 1, c(y, y + 1))))) / 2) * c(m = 1.05, f = 1) / 2.05
    Z <- lapply(setNames(sexes, sexes), function(s) {
      Lx <- tab[[s]]$Lx; surv <- Lx[-1] / Lx[-101]; z <- Z[[s]]
      n <- c(B[[s]] * Lx[1], z[-101] * surv); n[101] <- n[101] + z[101] * surv[100]; n
    })
  }
  out <- bind_rows(out); chk <- bind_rows(chk)
  stopifnot(!anyNA(out), !anyNA(chk))
  list(out = out, chk = chk, child73 = child73)
}
# 0-4 of 1973: under-enumerated; the share that equals the projected one (p. 6)
fit73 <- function(interp) {
  k <- c(1, 1.2); g <- sapply(k, function(x) run(interp, x)$child73 - 1)
  for (j in 1:6) {
    new <- k[2] - g[2] * (k[2] - k[1]) / (g[2] - g[1])            # secant
    k <- c(k[2], new); g <- c(g[2], run(interp, new)$child73 - 1)
    if (abs(g[2]) < 0.001) return(new)
  }
  stop("0-4 of 1973 did not converge")
}

rpm <- read_csv("data_input/reference/romero_meisel_2019_violent_deaths_1945_1969.csv", show_col_types = FALSE)
paper <- rpm |> transmute(year, m = male_all, f = female_all) |> pivot_longer(-year, names_to = "sex", values_to = "paper") |>
  left_join(rpm |> transmute(year, m = male_net, f = female_net) |> pivot_longer(-year, names_to = "sex", values_to = "paper_net"), by = c("year", "sex"))
paper_pop <- rpm |> transmute(year, paper_pop = total_all / rate_all_per_100k * 1e5)

res <- list(); chk <- list()
for (i in c("exp", "spline")) {
  k <- fit73(i); z <- run(i, k)
  cat(sprintf("\n%s: 0-4 of 1973 multiplied by %.3f\n", i, k))
  res[[i]] <- z$out |> mutate(interp = i, .before = 1); chk[[i]] <- z$chk |> mutate(interp = i, .before = 1)
}
res <- bind_rows(res) |> left_join(paper, by = c("year", "sex")) |> mutate(ratio = replicated / paper)
chk <- bind_rows(chk)

# ---- comparison --------------------------------------------------------------
tot <- res |> summarise(across(c(registered, replicated, paper, replicated_net, paper_net, pop), sum), .by = c(interp, year)) |>
  left_join(paper_pop, by = "year") |> mutate(ratio = replicated / paper, pop_ratio = pop / paper_pop)
cat("\nby year, both sexes:\n")
print(tot |> transmute(interp, year, registered = round(registered), replicated = round(replicated), paper, ratio = round(ratio, 3), net = round(replicated_net), paper_net, pop_ratio = round(pop_ratio, 3)) |> as.data.frame())
cat("\nreplicated / paper by year and sex:\n")
print(res |> transmute(year, k = paste(interp, sex), ratio = round(ratio, 3)) |> pivot_wider(names_from = k, values_from = ratio) |> as.data.frame())
per <- list("1949-58" = 1949:1958, "1949-66" = 1949:1966, "1945-48" = 1945:1948, "1945-69" = 1945:1969)
cat("\nperiods:\n")
print(bind_rows(lapply(names(per), function(p) tot |> filter(year %in% per[[p]]) |>
  mutate(tot_r = replicated, tot_p = paper) |> summarise(period = p, registered = round(sum(registered)), replicated = round(sum(replicated)), paper = sum(paper),
            mean_abs_error_pct = round(100 * mean(abs(ratio - 1)), 1), ratio = round(sum(tot_r) / sum(tot_p), 3),
            net = round(sum(replicated_net)), paper_net = sum(paper_net), .by = interp))) |> as.data.frame())
cat("\nchecks (Gráfico 2: about 110 thousand male and 100 thousand female deaths a year):\n")
print(chk |> filter(year %in% c(1938, 1945, 1951, 1958, 1964, 1969, 1973)) |>
        mutate(across(c(pop, deaths, reg), round), e0 = round(e0, 1), birth_rate = round(1000 * birth_rate, 1), coverage = round(reg / deaths, 2)) |> as.data.frame())

write_csv(res |> mutate(across(c(registered, replicated, replicated_net, pop), \(x) round(x, 1)), ratio = round(ratio, 4)), "output/tables/replication_romero_meisel_2019.csv")
write_csv(chk |> mutate(across(c(pop, deaths, reg), \(x) round(x)), e0 = round(e0, 2), birth_rate = round(birth_rate, 5)), "output/tables/replication_romero_meisel_2019_checks.csv")
