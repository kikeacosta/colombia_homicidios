# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 132. Spain 1936-1939: hunger and disease taken out of the violence of the
#      war years, as 97 and 118 did for 1940-1942
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# The basic estimator (80) counts as violent every male death above the pre-war
# sex ratio. In 1937-1939 deaths from disease rose too, more in young men than
# in young women, so part of H 1936-1939 is not violence.
#
#   violence = registered in violent causes (H of 96) + hidden
#   hidden   = [Xm - R (Xf / Ef) Em] / s / denom      at ages 15-44
# X excess and E expected deaths in natural and ill-defined causes, without
# deaths of pregnancy and childbirth; men's suicides above peace are added to
# Xm; s share of the registered violence of known age at 15-44; denom =
# pi - rho (1 - pi). Everything as in 118, with two differences:
#   - R is measured in the SAME years, 1937-1939 (table XXIII covers 1933-1940):
#     nothing has to be carried from one period to another. The R of 1939-1940
#     used for 1940-1942 is a sensitivity.
#   - in 1936 the women of 15-44 are below the expected: there is no hunger to
#     measure, and the men are taken to be below in the same proportion (R = 1),
#     which is what 80 assumes. Sensitivity: the men exactly as expected.
# Soldiers dead of disease raise R (they are in the causes linked to hunger),
# so they are taken out with the hunger: they are not violent deaths.
#
# 90 % intervals, 2,000 draws: Poisson deaths; the baseline (residuals of
# 1926-1935 redrawn by year: trend error + a shock per year + that of the base).
#
# input  data_input/reference/: spain_ine_deaths_cause_sex_agegroup_national_1926-1932.csv, _1933-1946.csv,
#        spain_ine_deaths_province_sex_age_cause_1933-1940.csv (102), spain_ine_deaths_province_sex_1926-1946.csv
#        output/tables: intl_spain_cause_age_male_excess.csv (96), intl_spain_excess_male_1936-1946.csv (80),
#        intl_spain_hunger_violence_national.csv (97), intl_spain_hunger_ratio_causes.csv (118), intl_spain_causes_check.csv (83)
#        SPAIN_DATA/hmd/ESP/STATS/Exposures_1x1.txt (HMD, not versioned; without it the factor "rates" is skipped)
# output output/tables/intl_spain_hunger_ratio_1936_1939.csv      R by causes, years and baseline
#        output/tables/intl_spain_violence_1936_1939.csv          violence by R and baseline
#        output/tables/intl_spain_violence_1936_1939_years.csv    main estimate by year
#        output/tables/intl_spain_violence_1936_1939_provinces.csv
#        figures/09_international/spain_hunger_war_years.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse))
options(width = 220, dplyr.summarise.inform = FALSE)
set.seed(132)
nsim <- 2000; pi_m <- 0.95; base_yrs <- 1933:1935; yrs <- 1936:1939; ally <- 1936:1940; y4 <- as.character(yrs)
ref <- function(f, ...) read_csv(paste0("data_input/reference/", f), show_col_types = FALSE, progress = FALSE, ...)
tab <- function(f, ...) read_csv(paste0("output/tables/", f), show_col_types = FALSE, ...)
ci <- function(v) unname(quantile(v, c(0.05, 0.95), na.rm = TRUE))
young <- c("15-19", "20-24", "25-29", "30-34", "35-39", "40-44"); mid <- c("45-49", "50-54", "55-59")
band <- function(a) case_when(a %in% young ~ "15-44", a %in% mid ~ "45-59", a == "unknown" ~ "unknown", .default = "other")

# cause blocks, as in 118 (lists of 1933-1940 and of 1926-1930) -----------------
block33 <- function(n) case_when(n == 43 ~ "f", n %in% 41:42 ~ "violent", n %in% c(20, 29) ~ "a", n %in% c(1:3, 10, 11, 13, 14, 37) ~ "b", n %in% 26:28 ~ "c",
                                 n %in% c(22, 24, 25, 32, 33) ~ "d", n %in% 35:36 ~ "maternal", n == 40 ~ "suicide", .default = "e")
block26 <- function(n) case_when(n %in% 31:32 ~ "maternal", n == 35 ~ "violent", n == 36 ~ "suicide", n == 38 ~ "f", .default = "e")
sets <- list(A = "a", B = c("a", "b"), C = c("a", "b", "c"), D = c("a", "b", "c", "d"), E = c("a", "b", "c", "d", "e"), F = c("a", "b", "c", "d", "e", "f"))
set_lab <- c(A = "A. Carencias y diarrea", B = "B. A + infecciones y tuberculosis", C = "C. B + respiratorias (principal)", D = "D. C + corazón, nefritis, digestivas",
             E = "E. Todas las naturales", F = "F. E + mal definidas")

# data ---------------------------------------------------------------------------
pv <- as_tibble(data.table::fread("data_input/reference/spain_ine_deaths_province_sex_age_cause_1933-1940.csv", encoding = "UTF-8", colClasses = list(character = "province_code"),
                                  select = c("year", "province", "province_code", "cause", "sex", "age_group", "deaths"))) |>
  filter(sex != "both", age_group != "total") |> mutate(block = block33(cause), age = band(age_group)) |>
  summarise(d = sum(deaths), .by = c(year, province_code, province, sex, age, block))
nat0 <- bind_rows(ref("spain_ine_deaths_cause_sex_agegroup_national_1926-1932.csv", col_types = cols(cause_no = "c", printed = "c", note = "c")),
                  ref("spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv", col_types = cols(cause_no = "c", note = "c"))) |>
  filter(sex != "both", cause_no != "total", age_group != "total", year <= 1940) |> mutate(n = as.integer(cause_no), age = band(age_group), block = ifelse(year <= 1930, block26(n), block33(n))) |>
  summarise(d = sum(deaths), .by = c(year, sex, age, block))
nat <- bind_rows(nat0 |> filter(year != 1934), pv |> filter(year == 1934, province_code == "00") |> select(year, sex, age, block, d))
ck <- pv |> filter(province_code != "00") |> summarise(p = sum(d), .by = c(year, sex, age, block)) |> inner_join(nat, by = c("year", "sex", "age", "block"))
stopifnot(max(abs(ck$p - ck$d)[ck$age %in% c("15-44", "45-59")]) <= 1, all(c(1933:1940) %in% nat$year))
prov_all <- ref("spain_ine_deaths_province_sex_1926-1946.csv", col_types = cols(province_code = "c")) |>
  filter(!is.na(province_code), !grepl("+", province_code, fixed = TRUE), sex != "total")

# expected deaths = mean of 1933-1935 x factor, as in 118 --------------------------
G <- expand_grid(age = c("15-44", "45-59"), sex = c("male", "female")) |> mutate(g = paste(sex, age))
W <- nat0 |> filter(block %in% sets$F, age %in% G$age) |> bind_rows(nat |> filter(year == 1934, block %in% sets$F, age %in% G$age)) |> distinct(year, sex, age, block, .keep_all = TRUE) |>
  summarise(d = sum(d), .by = c(year, sex, age)) |> mutate(g = paste(sex, age)) |> select(year, g, d) |> pivot_wider(names_from = g, values_from = d) |> arrange(year)
Ld <- log(as.matrix(W[, G$g])); rownames(Ld) <- W$year
La <- prov_all |> summarise(d = sum(deaths), .by = c(year, sex)) |> pivot_wider(names_from = sex, values_from = d) |> arrange(year)
La <- `rownames<-`(log(as.matrix(La[, c("male", "female")])), La$year)[, G$sex]; colnames(La) <- G$g
hmd <- file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "hmd/ESP/STATS/Exposures_1x1.txt")
has_pop <- file.exists(hmd)
if (has_pop) {
  P <- as_tibble(read.table(hmd, skip = 2, header = TRUE)) |> mutate(Age = suppressWarnings(as.integer(Age))) |>
    filter(Year %in% 1926:1940, Age %in% 15:59) |> mutate(age = ifelse(Age < 45, "15-44", "45-59")) |>
    summarise(male = sum(as.numeric(Male)), female = sum(as.numeric(Female)), .by = c(Year, age)) |> pivot_longer(c(male, female), names_to = "sex") |>
    mutate(g = paste(sex, age)) |> select(Year, g, value) |> pivot_wider(names_from = g, values_from = value) |> arrange(Year)
  Lp <- `rownames<-`(log(as.matrix(P[, G$g])), P$Year)
}
pre <- as.character(1926:1935); b3 <- as.character(base_yrs); tc <- as.character(ally); xc <- 1926:1935 - 1930.5; Sxx <- sum(xc^2)
stopifnot(pre %in% rownames(Ld), pre %in% rownames(La))
slope <- function(M) colSums(xc * M) / Sxx
resid_m <- function(M) M - rep(colMeans(M), each = 10) - outer(xc, slope(M))
kinds <- c("common", "own", if (has_pop) "rates")
kind_lab <- c(common = "Tendencia común 1926-35 (principal)", own = "Tendencia propia de cada edad", rates = "Tasas y población")
src <- function(kind) switch(kind, common = La[pre, ], own = Ld[pre, ], rates = Ld[pre, ] - Lp[pre, ])
centre <- function(kind) { L <- outer(ally - 1934, slope(src(kind))); dimnames(L) <- list(tc, G$g)
  if (kind == "rates") L <- L + Lp[tc, ] - rep(log(colMeans(exp(Lp[b3, ]))), each = length(tc)); L }
F0 <- set_names(map(kinds, \(k) exp(centre(k))), kinds); nt <- length(tc)
FS <- set_names(map(kinds, \(kind) {
  E <- resid_m(src(kind)) * sqrt(10 / 8); S <- resid_m(Ld[pre, ]) * sqrt(10 / 8); C <- centre(kind)
  k <- matrix(sample(10, 10 * nsim, TRUE), 10); ky <- matrix(sample(10, nt * nsim, TRUE), nt); kb <- matrix(sample(10, 3 * nsim, TRUE), 3)
  out <- array(0, c(nt, 4, nsim), list(tc, G$g, NULL))
  for (j in 1:4) { db <- colSums(xc * matrix(E[k, j], 10)) / Sxx
    out[, j, ] <- exp(C[, j] + outer(ally - 1934, db) + matrix(S[ky, j], nt) - rep(colMeans(matrix(S[kb, j], 3)), each = nt)) }
  out }), kinds)
Nar <- xtabs(d ~ g + block + year, nat |> filter(age %in% G$age, year >= 1933) |> mutate(g = factor(paste(sex, age), G$g)))
nm <- function(yy, bl) rowSums(Nar[, bl, as.character(yy), drop = FALSE]) / length(yy)

# 1. R -----------------------------------------------------------------------------
one_R <- function(set, kind, a, yy) {
  g <- paste(c("male", "female"), a); y <- as.character(yy); ny <- length(y); B <- nm(base_yrs, sets[[set]])[g]; D <- matrix(sapply(yy, \(t) nm(t, sets[[set]])[g]), 2)
  Em <- sum(F0[[kind]][y, g[1]]) * B[[1]]; Ef <- sum(F0[[kind]][y, g[2]]) * B[[2]]
  em <- colSums(matrix(FS[[kind]][y, g[1], ], ny)) * rpois(nsim, 3 * B[[1]]) / 3; ef <- colSums(matrix(FS[[kind]][y, g[2], ], ny)) * rpois(nsim, 3 * B[[2]]) / 3
  rm <- colSums(matrix(rpois(ny * nsim, D[1, ]), ny)) / em - 1; rf <- colSums(matrix(rpois(ny * nsim, D[2, ]), ny)) / ef - 1
  s <- ifelse(rf > 0.01, rm / rf, NA)
  r1 <- sum(D[1, ]) / Em - 1; r2 <- sum(D[2, ]) / Ef - 1
  list(row = tibble(set, factor = kind, age = a, years = paste(unique(range(yy)), collapse = "-"), Xm = sum(D[1, ]) - Em, Xf = sum(D[2, ]) - Ef, rm = r1, rf = r2,
                    R = ifelse(r2 > 0.01, r1 / r2, NA), lo = ci(s)[1], hi = ci(s)[2], undefined = mean(is.na(s))), draws = s)
}
TN <- pmap(expand_grid(set = names(sets), kind = kinds, a = G$age[c(1, 3)], yy = list(1937:1939, 1936, 1937, 1938, 1939, 1939:1940)), one_R)
Rt <- map_dfr(TN, "row"); names(TN) <- with(Rt, paste(set, factor, age, years, sep = "|"))
write_csv(Rt, "output/tables/intl_spain_hunger_ratio_1936_1939.csv")
r118 <- tab("intl_spain_hunger_ratio_causes.csv") |> filter(provinces == "Todas", factor == "common", years == "1939-1940") |> select(set, age, R118 = R)
cmp <- Rt |> filter(factor == "common", years == "1939-1940") |> left_join(r118, by = c("set", "age")); stopifnot(max(abs(cmp$R - cmp$R118)) < 0.001)
cat("the R of 118 for 1939-1940 is reproduced (largest difference", signif(max(abs(cmp$R - cmp$R118)), 2), ")\n")
cat("\n== R, common trend ==\n")
print(as.data.frame(Rt |> filter(factor == "common") |> mutate(v = sprintf("%.2f (%.1f-%.1f)", R, lo, hi)) |> select(set, age, years, v) |> pivot_wider(names_from = years, values_from = v)), row.names = FALSE)
cat("set C, the other baselines:\n")
print(as.data.frame(Rt |> filter(factor != "common", set == "C") |> mutate(v = sprintf("%.2f (%.1f-%.1f)", R, lo, hi)) |> select(factor, age, years, v) |> pivot_wider(names_from = years, values_from = v)), row.names = FALSE)
cat("relative excess of men and women, common trend, 15-44:\n")
print(as.data.frame(Rt |> filter(factor == "common", age == "15-44", set %in% c("C", "F")) |> mutate(v = sprintf("%.3f / %.3f", rm, rf)) |> select(set, years, v) |> pivot_wider(names_from = years, values_from = v)), row.names = FALSE)

# 2. violence 1936-1939 ---------------------------------------------------------------
v97 <- tab("intl_spain_hunger_violence_national.csv") |> filter(grepl("joint", ages), year %in% yrs) |> arrange(year)
den <- v97$s * v97$denom; Vreg <- v97$V_reg
my <- "male 15-44"; fy <- "female 15-44"
cnt <- function(bl) `colnames<-`(sapply(yrs, \(t) nm(t, bl)), y4); Dn <- cnt(sets$F); Bn <- nm(base_yrs, sets$F)
su <- cnt("suicide")[my, ] - nm(base_yrs, "suicide")[[my]]
split1 <- function(dm, df, bm, bf, fm, ff) { Em <- fm * rep(bm, each = 4); list(xs = dm - Em + su, h = (df / (ff * rep(bf, each = 4)) - 1) * Em) }
SD <- set_names(map(kinds, \(kind) list(
  p = split1(cbind(Dn[my, ]), cbind(Dn[fy, ]), Bn[[my]], Bn[[fy]], F0[[kind]][y4, my, drop = FALSE], F0[[kind]][y4, fy, drop = FALSE]),
  s = split1(matrix(rpois(4 * nsim, Dn[my, ]), 4), matrix(rpois(4 * nsim, Dn[fy, ]), 4), rpois(nsim, 3 * Bn[[my]]) / 3, rpois(nsim, 3 * Bn[[fy]]) / 3,
             matrix(FS[[kind]][y4, my, ], 4), matrix(FS[[kind]][y4, fy, ], 4)))), kinds)
hunger <- function(h, R, neg) ifelse(h > 0, R * h, neg * h)     # neg: what the men do when the women are below the expected (1 the same, 0 nothing)
Vsd <- 1.15 * sqrt(sum(sapply(yrs, \(t) sum(nm(t, "violent")[c(my, "male 45-59")])))); dV <- rnorm(nsim, 0, Vsd)
violence <- function(kind, R, draws, neg = 1) {
  s <- SD[[kind]]; hid <- pmax(s$p$xs - hunger(s$p$h, R, neg), 0)[, 1] / den
  hd <- colSums(pmax(s$s$xs - hunger(s$s$h, rep(draws, each = 4), neg), 0) / den); tot <- sum(Vreg) + dV + hd
  tibble(violence = sum(Vreg) + sum(hid), lo = ci(tot)[1], hi = ci(tot)[2], hidden = sum(hid), hidden_lo = ci(hd)[1], hidden_hi = ci(hd)[2])
}
mk <- tab("intl_spain_cause_age_male_excess.csv") |> filter(year %in% yrs); Htot <- sum(mk$H)
H80 <- tab("intl_spain_excess_male_1936-1946.csv") |> filter(scenario == "pi = 0.95", year %in% yrs)
Vt <- pmap_dfr(bind_rows(expand_grid(set = names(sets), kind = kinds, yy = c("1937-1939", "1939-1940"), neg = 1), tibble(set = "C", kind = "common", yy = "1937-1939", neg = 0)), \(set, kind, yy, neg) {
  r <- TN[[paste(set, kind, "15-44", yy, sep = "|")]]
  bind_cols(tibble(R_from = yy, set, factor = kind, men_1936 = ifelse(neg == 1, "as the women", "as expected"), R = r$row$R), violence(kind, r$row$R, r$draws, neg)) }) |>
  bind_rows(bind_cols(tibble(R_from = "none", set = "-", factor = "common", men_1936 = "as the women", R = 1), violence("common", 1, rep(1, nsim)))) |>
  mutate(hunger_men = Htot - violence)
MAIN <- Vt |> filter(R_from == "1937-1939", set == "C", factor == "common", men_1936 == "as the women")
write_csv(Vt, "output/tables/intl_spain_violence_1936_1939.csv")
cat("\n== violence 1936-1939 | registered in violent causes (96):", round(sum(Vreg)), "| male excess, all causes (96):", round(Htot), "| estimator of 80:", round(sum(H80$H)), "==\n")
print(as.data.frame(Vt |> mutate(across(c(violence, lo, hi, hidden, hidden_lo, hidden_hi, hunger_men), round), R = round(R, 2))), row.names = FALSE)
s0 <- SD$common$p; hy <- hunger(s0$h, MAIN$R, 1)[, 1]; hid <- pmax(s0$xs[, 1] - hy, 0) / den
hall <- mk |> summarise(H = sum(H), .by = year) |> arrange(year) |> pull(H)
by <- tibble(year = yrs, H_80 = summarise(H80, H = sum(H), .by = year) |> arrange(year) |> pull(H), H_96 = hall, registered = Vreg, excess_men_1544 = s0$xs[, 1], hunger_men_1544 = hy, hidden = hid,
             violence = Vreg + hid, hunger = hall - Vreg - hid)
write_csv(by, "output/tables/intl_spain_violence_1936_1939_years.csv"); cat("\n== main, by year ==\n"); print(as.data.frame(round(by)), row.names = FALSE)

# what is inside "registered in violent causes", and what is left aside -------------
raw <- nat |> filter(block == "violent", year >= 1933) |> summarise(d = sum(d), .by = year); reg83 <- tab("intl_spain_causes_check.csv") |> filter(year %in% yrs)
cat("\nviolent and accidental deaths registered 1936-1939, both sexes, above 1933 and 1935:", round(sum(raw$d[raw$year %in% yrs]) - 4 * mean(raw$d[raw$year %in% c(1933, 1935)])),
    "| homicide, war and executions (83):", round(sum(reg83$violent_reg_m) + sum(reg83$violent_reg_f)), "\n")
unk <- mk |> filter(age == "desconocida", !grepl("^Violencia registrada|^Compos", cause)) |> summarise(H = sum(H)) |> pull(H)
cat("male excess of unknown age in non-violent causes, counted here with hunger and other causes:", round(unk), "\n")

# 3. provinces -------------------------------------------------------------------------
# registered: men above the pre-war ratio in the violent causes (as in 93); hidden: as above with the national R, s and suicides,
# the negative ones kept, because cutting them would turn noise into violence. The four years together: single years are too noisy.
rho <- H80 |> distinct(province_code, province, rho) |> mutate(denom = pi_m - rho * (1 - pi_m))
P1 <- pv |> filter(province_code != "00")
vp <- P1 |> filter(block == "violent") |> summarise(d = sum(d), .by = c(year, province_code, sex)) |> pivot_wider(names_from = sex, values_from = d, values_fill = 0) |>
  left_join(rho, by = "province_code") |> mutate(K = male - rho * female) |>
  summarise(registered = (sum(K[year %in% yrs]) - 4 * mean(K[year %in% base_yrs])) / denom[1], .by = c(province_code, province))
np <- P1 |> filter(age == "15-44", block %in% sets$F) |> summarise(d = sum(d), .by = c(year, province_code, sex)) |> complete(year, province_code, sex, fill = list(d = 0))
np <- np |> left_join(np |> filter(year %in% base_yrs) |> summarise(b = mean(d), .by = c(province_code, sex)), by = c("province_code", "sex")) |> filter(year %in% yrs) |>
  mutate(E = b * F0$common[cbind(as.character(year), paste(sex, "15-44"))]) |> select(year, province_code, sex, d, E) |> pivot_wider(names_from = sex, values_from = c(d, E)) |>
  left_join(tibble(year = yrs, s = v97$s, su = su, neg = s0$h[, 1] <= 0), by = "year") |> mutate(su = su * E_male / sum(E_male), .by = year) |>
  left_join(rho |> select(province_code, denom), by = "province_code") |>
  mutate(h = (d_female / E_female - 1) * E_male, hidden = (d_male - E_male + su - ifelse(neg, 1, MAIN$R) * h) / s / denom)
lit <- tab("intl_spain_literature_comparison.csv", col_types = cols(.default = "?", province_code = "c")) |> select(province_code, H_3639, salas_total)
pz <- vp |> left_join(np |> summarise(hidden = sum(hidden), .by = province_code), by = "province_code") |>
  left_join(H80 |> summarise(H_80 = sum(H), excess = sum(excess), .by = province_code), by = "province_code") |> left_join(lit, by = "province_code") |>
  mutate(violence = registered + hidden, change = violence / H_80 - 1, share_excess = violence / excess, share_excess_80 = H_80 / excess)
stopifnot(nrow(pz) == 50, !anyNA(pz$violence), !anyNA(pz$salas_total), max(abs(pz$H_80 - pz$H_3639)) < 1)
write_csv(pz |> select(-H_3639), "output/tables/intl_spain_violence_1936_1939_provinces.csv")
cat("\n== provinces, 1936-1939: sum", round(sum(pz$violence)), "| registered", round(sum(pz$registered)), "| hidden", round(sum(pz$hidden)), "==\n")
cat("correlation: with the estimator of 80", round(cor(pz$violence, pz$H_80), 3), "| with Salas, new", round(cor(pz$violence, pz$salas_total), 3), "and 80", round(cor(pz$H_80, pz$salas_total), 3),
    "| median absolute gap with Salas, new", round(median(abs(pz$violence / pz$salas_total - 1)), 2), "and 80", round(median(abs(pz$H_80 / pz$salas_total - 1)), 2), "\n")
print(as.data.frame(pz |> arrange(-H_80) |> select(province, H_80, registered, hidden, violence, change, excess, share_excess_80, share_excess, salas_total) |>
                      mutate(across(c(registered, hidden, H_80, excess, violence), round), across(c(change, starts_with("share")), ~ round(.x, 2)))), row.names = FALSE)

# figure -----------------------------------------------------------------------------------
lv <- c("Hambre, enfermedad y otras causas", "Violencia oculta (estimada)", "Registrada en causas violentas")
f1 <- by |> transmute(year, a = hunger, b = hidden, c = registered) |> pivot_longer(-year) |> mutate(name = factor(lv[match(name, c("a", "b", "c"))], lv))
p1 <- ggplot(f1, aes(factor(year), value / 1000, fill = name)) + geom_col(width = 0.7) +
  geom_point(data = by, aes(factor(year), H_80 / 1000, shape = "Estimador básico (script 80)"), inherit.aes = FALSE, size = 2.8, fill = "white") +
  scale_fill_manual(values = set_names(c("#a3c45a", "#e07b39", "#7f1d1d"), lv), breaks = rev(lv), name = NULL) + scale_shape_manual(values = 23, name = NULL) +
  labs(title = "El exceso de hombres, por año de registro", x = NULL, y = "miles de muertes") +
  guides(fill = guide_legend(ncol = 1, order = 1), shape = guide_legend(order = 2)) + theme_minimal(base_size = 11) +
  theme(legend.position = "bottom", legend.direction = "vertical", panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(), plot.title = element_text(face = "bold"))
f2 <- Vt |> filter(factor == "common", men_1936 == "as the women", set != "-") |> mutate(lab = factor(set_lab[set], rev(set_lab)))
p2 <- ggplot(f2, aes(violence / 1000, lab, colour = R_from)) +
  geom_vline(xintercept = c(sum(Vreg), sum(H80$H)) / 1000, linetype = "dashed", colour = "grey45") +
  annotate("text", x = c(sum(Vreg), sum(H80$H)) / 1000, y = 6.75, label = c("piso registrado", "estimador básico"), size = 3, colour = "grey35", hjust = c(-0.05, 1.05)) +
  geom_linerange(aes(xmin = lo / 1000, xmax = hi / 1000), linewidth = 0.9, position = position_dodge(width = 0.6)) + geom_point(size = 2.6, position = position_dodge(width = 0.6)) +
  scale_colour_manual(values = c(`1937-1939` = "#7f1d1d", `1939-1940` = "#2a78d6"), name = "R medido en") + scale_y_discrete(expand = expansion(add = c(0.6, 1.1))) +
  labs(title = "La violencia de 1936-39 según las causas con que se mide R", x = "miles de muertes (intervalo del 90 %)", y = NULL) +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), plot.title.position = "plot")
ggsave("figures/09_international/spain_hunger_war_years.png", patchwork::wrap_plots(p1, p2, widths = c(1, 1.35)), width = 13, height = 6.2, bg = "white", dpi = 150)
cat("\nfigure written\n")
