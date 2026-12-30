# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 129. Can the method of Romero-Prieto and Meisel-Roca (2019) be extended to
#      other years? Test in 1950-2017 and in 1927-1928
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# TEST ONLY: nothing here enters the series of the project. 127 replicates
# their violent deaths of 1945-1969. Here the core of the method is run on
# other years, to see whether it could replace or extend our estimates:
#   1. growth rates by age between censuses + registered deaths by age ->
#      life table deaths (Preston-Bennett)
#   2. only the probabilities of dying before 10 and before 50 are kept; the
#      rest is a log-cubic model life table fitted to HMD tables
#   3. violent deaths = m(x) of the model x share of violent deaths among the
#      registered deaths of that age x population
# The result is read as a ratio: estimated / registered violent deaths, at
# ages 15-64 and both sexes.
#
# Differences with 127:
#   - violent deaths are those of 40 (no suicides)
#   - the population is not projected from 1938 without migration; it is
#     interpolated between censuses, or taken from WPP 2024. three versions:
#       census_raw        growth from the censuses as enumerated
#       census_corrected  growth from the censuses raised to corrected totals
#                         (those of 127 to 1973, WPP 2024 from 1985)
#       wpp               growth and level from WPP 2024 (from 1951)
#     the level of the population in census_raw is the corrected one, so that
#     the two census versions differ only in the growth rates
#   - 80+ is split by single age as in WPP
# The functions of the life table are copies of those of 127.
#
# 1931-1944 is not run: there are no homicides by age. 1927 and 1928 use the
# censuses of 1918, 1928 and 1938 as enumerated, with and without that of 1928.
#
# input:  output/tables/deaths_components_registered_1950-2023.csv        (40)
#         output/tables/homicide_backcast_national.csv                    (65)
#         output/tables/replication_romero_meisel_2019.csv               (127)
#         data_input/historical/ (lambda_Col_*, census1973_adjusted_*,
#           dane_muertes_violentas_1915_1930_nacional_sexo_edad.csv)
#         data_input/reference/ (undata_census_colombia.csv, WPP 2024)
# output: output/tables/romero_meisel_extension.csv         year, population, sex
#         output/tables/romero_meisel_extension_ages.csv    modelled / registered
#           deaths of all causes by age (below 1 = fewer than registered)
#         output/tables/romero_meisel_extension_1927_1928.csv
#         figures/05_reconstruction/romero_meisel_extension.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
suppressMessages({library(dplyr); library(tidyr); library(readr); library(ggplot2); library(MortalityEstimate)})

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
# log population of the 17 age groups at time t
log_pop <- function(l, time) function(s, t) sapply(seq_along(a5), function(i) approx(time, log(sapply(l, function(x) x[i, s])), t, rule = 2)$y)
growth <- list(census_raw = log_pop(cen_raw, cen_t), census_corrected = log_pop(cen_adj, cen_t), wpp = log_pop(wpp5, wpp_y + 0.5))
level <- list(census_raw = growth$census_corrected, census_corrected = growth$census_corrected, wpp = growth$wpp)

# ---- life table of a year (steps 1 and 2) --------------------------------------
life_table <- function(s, D, r) {
  dx <- cumprod(c(1, D[-1] / D[-length(D)] * exp(2.5 * (r[-1] + r[-length(r)]))))
  dx <- dx / sum(dx); match_table(model[[s]], sum(dx[1:2]), sum(dx[1:10]))
}

# ---- 1950-2017 -----------------------------------------------------------------
comp <- read_csv("output/tables/deaths_components_registered_1950-2023.csv", show_col_types = FALSE)
bands <- c("0-4", "5-14", "15-29", "30-44", "45-64"); cut_age <- function(x) cut(x, c(-1, 4, 14, 29, 44, 64), labels = bands)
one <- function(y, s, p) {
  d <- comp |> filter(year == y, sex == s) |> arrange(age)
  tab <- life_table(s, to5(d$age, d$registered), growth[[p]](s, y + 1) - growth[[p]](s, y))
  N5 <- exp(level[[p]](s, y + 0.5)); N <- single(a5, N5)
  old <- wpp[wpp$year == y & wpp$age >= 80, ]; N[81:101] <- N5[17] * old[[s]] / sum(old[[s]])
  R <- single(d$age, d$violent) / single(d$age, d$registered); R[!is.finite(R)] <- 0
  dth <- tab$m * N; a <- 16:65; reg <- d$age >= 15 & d$age < 65
  list(tot = data.frame(year = y, population = p, sex = s, registered = sum(d$violent), registered_15_64 = sum(d$violent[reg]),
                        estimated_15_64 = sum((dth * pmin(R, 1))[a]), e0 = tab$e0),
       age = data.frame(year = y, population = p, sex = s, age = bands,
                        ratio_all_causes = as.numeric(tapply(dth, cut_age(0:100), sum) / tapply(d$registered, cut_age(d$age), sum))))
}
grid <- expand.grid(s = sexes, y = 1950:2017, p = names(growth), stringsAsFactors = FALSE) |> filter(!(p == "wpp" & y == 1950))
runs <- Map(one, grid$y, grid$s, grid$p)
res <- bind_rows(lapply(runs, `[[`, "tot")); ages <- bind_rows(lapply(runs, `[[`, "age"))
stopifnot(!anyNA(res), !anyNA(ages))

# ---- comparison ------------------------------------------------------------------
paper <- read_csv("output/tables/replication_romero_meisel_2019.csv", show_col_types = FALSE) |>
  filter(interp == "exp") |> summarise(paper = sum(paper) / sum(registered), .by = year)
police <- read_csv("output/tables/homicide_backcast_national.csv", show_col_types = FALSE) |> select(year, police = hom_policia)
yr <- res |> summarise(registered = sum(registered), ratio = sum(estimated_15_64) / sum(registered_15_64), .by = c(year, population)) |>
  pivot_wider(names_from = population, values_from = ratio) |>
  left_join(paper, by = "year") |> left_join(police, by = "year") |> mutate(police = police / registered)
period <- function(y) cut(y, c(1949, 1961, 1969, 1978, 1984, 1997, 2002, 2017),
                          labels = c("1950-1961", "1962-1969", "1970-1978", "1979-1984", "1985-1997", "1998-2002", "2003-2017"))
wmean <- function(x, w) { ok <- !is.na(x); if (any(ok)) round(weighted.mean(x[ok], w[ok]), 2) else NA }
cat("\nestimated / registered violent deaths (paper and police: over the registered of each):\n")
print(yr |> mutate(per = period(year)) |>
        summarise(lowest_year = round(min(census_raw, census_corrected, wpp, na.rm = TRUE), 2), highest_year = round(max(census_raw, census_corrected, wpp, na.rm = TRUE), 2),
                  across(c(census_raw, census_corrected, wpp, paper, police), \(x) wmean(x, registered)), .by = per) |> as.data.frame())
cat("\nby year, 1970-1984:\n"); print(yr |> filter(year %in% 1970:1984) |> mutate(across(-c(year, registered), \(x) round(x, 2)), registered = round(registered)) |> as.data.frame())
cat("\nmodelled / registered deaths of all causes, men, WPP population:\n")
print(ages |> filter(sex == "m", population == "wpp", year %in% c(1953, 1958, 1967, 1975, 1983, 1991, 2000, 2010, 2017)) |>
        mutate(ratio_all_causes = round(ratio_all_causes, 2)) |> pivot_wider(names_from = age, values_from = ratio_all_causes) |> as.data.frame())
m1529 <- ages |> filter(sex == "m", age == "15-29")
cat("\nyears with fewer modelled than registered deaths, men 15-29:\n")
print(m1529 |> filter(ratio_all_causes < 1) |> summarise(first = min(year), years = n(), .by = population) |> as.data.frame())
# the test must stay close to the paper where both exist
chk <- yr |> filter(year %in% 1950:1968) |> summarise(r = weighted.mean(census_corrected, registered) / weighted.mean(paper, registered)) |> pull(r)
cat(sprintf("\n1950-1968, corrected censuses against the paper: %.3f\n", chk)); stopifnot(abs(chk - 1) < 0.08)

# ---- 1927 and 1928 ----------------------------------------------------------------
old_t <- c(1918.79, 1928.88, 1938.5)
old_c <- lapply(c(1918, 1928, 1938), function(y) sapply(sexes, function(s) {
  z <- pop_lambda |> filter(year == y, sex == s); k <- z$age != 999
  to5(0:100, single(z$age[k], z$n[k])) * sum(z$n) / sum(z$n[k]) }))      # age not stated: in proportion
dth_old <- read_lambda("Deaths")
v_old <- read_csv(paste0(hist, "dane_muertes_violentas_1915_1930_nacional_sexo_edad.csv"), show_col_types = FALSE, col_types = cols(code = col_character())) |>
  filter(year %in% 1927:1928, group == "homicide", !age %in% c("all", "not stated")) |>
  mutate(age = as.numeric(sub("[-+].*", "", ifelse(age == "<1", "0", age)))) |>
  summarise(m = sum(male), f = sum(female), .by = c(year, age)) |> arrange(year, age)
stopifnot(!anyNA(v_old))
early <- bind_rows(lapply(1927:1928, function(y) bind_rows(lapply(c(FALSE, TRUE), function(with28) bind_rows(lapply(sexes, function(s) {
  k <- if (with28) 1:3 else c(1, 3); lp <- log_pop(old_c[k], old_t[k])
  z <- dth_old |> filter(year == y, sex == s); n <- z$n[z$age != 999] * sum(z$n) / sum(z$n[z$age != 999]); D1 <- single(z$age[z$age != 999], n)
  tab <- life_table(s, to5(0:100, D1), lp(s, y + 1) - lp(s, y))
  v <- v_old |> filter(year == y); V <- single(v$age, v[[s]]); R <- pmin(V / D1, 1); R[!is.finite(R)] <- 0
  a <- 16:65; data.frame(year = y, census_1928 = with28, sex = s, registered_15_64 = sum(V[a]),
                         estimated_15_64 = sum((tab$m * R * single(a5, exp(lp(s, y + 0.5))))[a]), e0 = tab$e0)
}))))))
cat("\n1927 and 1928, homicides, estimated / registered:\n")
print(early |> summarise(registered = round(sum(registered_15_64)), ratio = round(sum(estimated_15_64) / sum(registered_15_64), 2), .by = c(year, census_1928)) |> as.data.frame())

# ---- tables and figure --------------------------------------------------------------
write_csv(res |> mutate(across(where(is.double) & !year, \(x) round(x, 2))), "output/tables/romero_meisel_extension.csv")
write_csv(ages |> mutate(ratio_all_causes = round(ratio_all_causes, 3)), "output/tables/romero_meisel_extension_ages.csv")
write_csv(early |> mutate(across(where(is.double) & !year, \(x) round(x, 2))), "output/tables/romero_meisel_extension_1927_1928.csv")

lab <- c(census_raw = "Censos sin corregir", census_corrected = "Censos corregidos", wpp = "WPP 2024",
         paper = "Romero-Prieto y Meisel-Roca (con suicidios)", police = "Policía Nacional")
pan <- c("Violentas estimadas / registradas", "Todas las causas, hombres de 15 a 29 años:\nmodelo / registradas")
g <- bind_rows(yr |> pivot_longer(-c(year, registered), names_to = "k", values_to = "ratio") |> mutate(panel = pan[1]),
               m1529 |> transmute(year, k = population, ratio = ratio_all_causes, panel = pan[2])) |>
  filter(!is.na(ratio)) |> mutate(k = factor(lab[k], lab), panel = factor(panel, pan))
p <- ggplot(g, aes(year, ratio, colour = k)) + geom_hline(yintercept = 1, colour = "grey50") + geom_line(linewidth = 0.7) +
  facet_wrap(~panel) + scale_colour_manual(values = c("#9ab8d8", "#1f5fa6", "#1b7f5c", "#d6641a", "#7a7a7a"), name = NULL) +
  labs(x = NULL, y = "Razón", title = "El método de Romero-Prieto y Meisel-Roca aplicado a 1950-2017",
       subtitle = "Por debajo de 1 en el panel derecho, el modelo da menos muertes que las ya registradas") +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.margin = margin(6, 18, 6, 6)) + guides(colour = guide_legend(nrow = 2))
ggsave("figures/05_reconstruction/romero_meisel_extension.png", p, width = 10, height = 5.5, bg = "white", dpi = 150)
cat("\nwritten: output/tables/romero_meisel_extension*.csv, figures/05_reconstruction/romero_meisel_extension.png\n")
