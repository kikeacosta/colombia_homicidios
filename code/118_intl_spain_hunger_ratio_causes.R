# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 118. Spain 1939-1942: the hunger ratio R measured with the causes of
#      1939-1940 by province, sex and age (table XXIII), and the violence of
#      1940-1942 with it
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# R = (Xm / Em) / (Xf / Ef): how much more hunger raised the deaths of men than
# those of women, in relative terms (97, 99). X excess, E expected deaths.
# 97 solves R from the non-violent deaths of the year itself, assuming it is the
# same at 15-44 and 45-59. Here R comes from the deaths of 1939-1940 in causes
# linked to hunger, where a violent death is hard to hide.
#
# 1. causes, nested: A nutrition and diarrhoea; B + infections and
#    tuberculosis; C + respiratory (MAIN); D + heart, circulatory, nephritis,
#    other digestive; E all natural causes; F + ill-defined (where hidden
#    violence is most likely). Deaths of pregnancy and childbirth are out of
#    every set: they fell with the births (1939, 1941), not with hunger, and 97
#    had them in the women's expected and observed deaths. Suicide is out too.
# 2. expected deaths = mean of 1933-1935 (the peace reference) x a national
#    factor by sex and age. Four factors:
#      common    trend 1926-1935 of all deaths of that sex (as in 96, 97, 99): MAIN
#      own       trend 1926-1935 of the natural deaths of that sex and age
#      between   log-linear between 1933-1935 and 1943-1945
#      rates     own trend of the death rate x HMD population
#    Check: the women in 1943-1945 against each factor.
# 3. provinces: all; the third with least violence outside the southwest
#    (deaths registered as violent, men 15-44, 1936-1940, per expected death;
#    the southwest has few because its killings were not registered, not
#    because there were few); without the southwest; without the ten with most
#    prison deaths per expected male death.
# 4. carrying R to 1941-1942. (a) R of set C in 1941-1942 itself, from the
#    national table; (b) R at 45-59, where violence hardly reaches; (c) a
#    regression between provinces of the men's natural excess on the women's
#    and on deaths in prison, 1939-1940 and 1941-1942.
# 5. violence 1940-1942 = registered (97) + hidden, as in 97:
#      hidden = [Xm(natural, ill-defined, suicide; 15-44) - R (Xf/Ef) Em] / s / denom
#    and the steps from 97 to here.
# 6. 90 % intervals, 2,000 draws: Poisson deaths; the baseline (residuals of
#    1926-1935 redrawn by year, both sexes and ages together: trend error + one
#    shock per year); provinces resampled where a group of provinces is used.
#
# input  data_input/reference/: spain_ine_deaths_province_sex_age_cause_1933-1940.csv (102),
#        spain_ine_deaths_cause_sex_agegroup_national_1926-1932.csv, _1933-1946.csv,
#        spain_ine_deaths_province_sex_1926-1946.csv, spain_ine_deaths_province_sex_age15-44_1933-1946.csv,
#        spain_ine_deaths_province_cause44_sex_1941-1946.csv, spain_ine_deaths_prison_province_1933-1946.csv,
#        spain_ine_deaths_causes_detailed200_national_1941-1946.csv
#        output/tables/intl_spain_hunger_violence_national.csv (97), intl_spain_cause_age_male_excess.csv (96)
#        SPAIN_DATA/hmd/ESP/STATS/Exposures_1x1.txt (HMD, not versioned; without it the factor "rates" is skipped)
# output output/tables/intl_spain_hunger_ratio_causes.csv        R by causes, provinces, age, year, baseline
#        output/tables/intl_spain_hunger_ratio_transport.csv     tests of 4
#        output/tables/intl_spain_violence_1940_1942_ratio.csv   violence by R and baseline
#        output/tables/intl_spain_violence_1940_1942_steps.csv   from 97 to here
#        output/tables/intl_spain_nonviolent_excess_provinces.csv  used by 119
#        figures/09_international/spain_hunger_ratio_causes.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse))
options(width = 220, dplyr.summarise.inform = FALSE)
set.seed(118)
nsim <- 2000; pi_m <- 0.95; base_yrs <- 1933:1935; yrs <- 1939:1942
ref <- function(f, ...) read_csv(paste0("data_input/reference/", f), show_col_types = FALSE, progress = FALSE, ...)
tab <- function(f, ...) read_csv(paste0("output/tables/", f), show_col_types = FALSE, ...)
ci <- function(v) unname(quantile(v, c(0.05, 0.95), na.rm = TRUE))
young <- c("15-19", "20-24", "25-29", "30-34", "35-39", "40-44"); mid <- c("45-49", "50-54", "55-59")
band <- function(a) case_when(a %in% young ~ "15-44", a %in% mid ~ "45-59", .default = "other")

# cause blocks in the numbering of 1933-1940, and of the list of 1941 and of 1926 --
rest <- function(n, b) case_when(n %in% c(20, 29) ~ "a", n %in% b ~ "b", n %in% 26:28 ~ "c", n %in% c(22, 24, 25, 32, 33) ~ "d", n %in% 35:36 ~ "maternal", n == 40 ~ "suicide", .default = "e")
block33 <- function(n) case_when(n == 43 ~ "f", n %in% 41:42 ~ "violent", .default = rest(n, c(1:3, 10, 11, 13, 14, 37)))
block41 <- function(n) case_when(n == 44 ~ "f", n %in% 41:43 ~ "violent", .default = rest(n, c(1, 6:8, 11, 13, 14, 37)))
block26 <- function(n) case_when(n %in% 31:32 ~ "maternal", n == 35 ~ "violent", n == 36 ~ "suicide", n == 38 ~ "f", .default = "e")
sets <- list(A = "a", B = c("a", "b"), C = c("a", "b", "c"), D = c("a", "b", "c", "d"), E = c("a", "b", "c", "d", "e"), F = c("a", "b", "c", "d", "e", "f"))
set_lab <- c(A = "A. Carencias y diarrea", B = "B. A + infecciones y tuberculosis", C = "C. B + respiratorias (principal)", D = "D. C + corazón, nefritis, digestivas",
             E = "E. Todas las naturales", F = "F. E + mal definidas")

# data -------------------------------------------------------------------------
pv <- as_tibble(data.table::fread("data_input/reference/spain_ine_deaths_province_sex_age_cause_1933-1940.csv", encoding = "UTF-8", colClasses = list(character = "province_code"),
                                  select = c("year", "province", "province_code", "cause", "sex", "age_group", "deaths"))) |>
  filter(sex != "both", age_group != "total") |>
  left_join(tibble(cause = 1:43, block = block33(1:43)), by = "cause") |>
  left_join(tibble(age_group = c("<1", "1-4", "5-9", "10-14", young, mid, "60+", "60-64", "65-69", "70+", "unknown")) |> mutate(b = band(age_group)), by = "age_group") |>
  summarise(d = sum(deaths), .by = c(year, province_code, province, sex, b, block)) |> rename(age = b)
nat0 <- bind_rows(ref("spain_ine_deaths_cause_sex_agegroup_national_1926-1932.csv", col_types = cols(cause_no = "c", printed = "c", note = "c")),
                  ref("spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv", col_types = cols(cause_no = "c", note = "c"))) |>
  filter(sex != "both", cause_no != "total", age_group != "total") |> mutate(n = as.integer(cause_no), age = band(age_group)) |>
  mutate(block = ifelse(year <= 1930, block26(n), ifelse(year <= 1940, block33(n), block41(n)))) |>
  summarise(d = sum(deaths), .by = c(year, sex, age, block))
ck <- pv |> filter(province_code != "00", age != "other") |> summarise(p = sum(d), .by = c(year, sex, age, block)) |> inner_join(nat0, by = c("year", "sex", "age", "block"))
stopifnot(!anyNA(pv$block), !anyNA(pv$age), max(abs(ck$p - ck$d)) <= 1)
cat("table XXIII against the national table by cause and age: largest difference", max(abs(ck$p - ck$d)), "deaths in", nrow(ck), "cells\n")
nat <- nat0 |> filter(age != "other")
prov_all <- ref("spain_ine_deaths_province_sex_1926-1946.csv", col_types = cols(province_code = "c")) |>
  filter(!is.na(province_code), !grepl("+", province_code, fixed = TRUE), sex != "total")

# factors of the expected deaths, and their draws -------------------------------
G <- expand_grid(age = c("15-44", "45-59"), sex = c("male", "female")) |> mutate(g = paste(sex, age))   # the four groups
natural <- nat |> filter(block %in% sets$F) |> summarise(d = sum(d), .by = c(year, sex, age)) |> mutate(g = paste(sex, age))
W <- natural |> select(year, g, d) |> pivot_wider(names_from = g, values_from = d) |> arrange(year)
Ld <- log(as.matrix(W[, G$g])); rownames(Ld) <- W$year
La <- prov_all |> summarise(d = sum(deaths), .by = c(year, sex)) |> pivot_wider(names_from = sex, values_from = d) |> arrange(year)
La <- `rownames<-`(log(as.matrix(La[, c("male", "female")])), La$year)[, G$sex]; colnames(La) <- G$g
hmd <- file.path(Sys.getenv("SPAIN_DATA", "C:/Users/kikep/gits/colombia_homicidios/data_input/spain_mortality"), "hmd/ESP/STATS/Exposures_1x1.txt")
has_pop <- file.exists(hmd)
if (has_pop) {
  P <- as_tibble(read.table(hmd, skip = 2, header = TRUE)) |> mutate(Age = suppressWarnings(as.integer(Age))) |>
    filter(Year %in% 1926:1946, Age %in% 15:59) |> mutate(age = ifelse(Age < 45, "15-44", "45-59")) |>
    summarise(male = sum(as.numeric(Male)), female = sum(as.numeric(Female)), .by = c(Year, age)) |> pivot_longer(c(male, female), names_to = "sex") |>
    mutate(g = paste(sex, age)) |> select(Year, g, value) |> pivot_wider(names_from = g, values_from = value) |> arrange(Year)
  Lp <- `rownames<-`(log(as.matrix(P[, G$g])), P$Year)
}
pre <- as.character(1926:1935); b3 <- as.character(base_yrs); tc <- as.character(1939:1945); xc <- 1926:1935 - 1930.5; Sxx <- sum(xc^2)
slope <- function(M) colSums(xc * M) / Sxx
resid_m <- function(M) M - rep(colMeans(M), each = 10) - outer(xc, slope(M))
kinds <- c("common", "own", "between", if (has_pop) "rates")
kind_lab <- c(common = "Tendencia común 1926-35 (principal)", own = "Tendencia propia de cada edad", between = "Entre 1933-35 y 1943-45", rates = "Tasas y población")
rate_or_death <- function(kind) switch(kind, common = La[pre, ], own = Ld[pre, ], between = Ld[pre, ], rates = Ld[pre, ] - Lp[pre, ])
# relative to the mean level of 1933-1935: exp(trend x (year - 1934))
centre <- function(kind) {
  b <- if (kind == "between") (log(colMeans(exp(Ld[as.character(1943:1945), ]))) - log(colMeans(exp(Ld[b3, ])))) / 10 else slope(rate_or_death(kind))
  L <- outer(as.integer(tc) - 1934, b); dimnames(L) <- list(tc, G$g)
  if (kind == "rates") L <- L + Lp[tc, ] - rep(log(colMeans(exp(Lp[b3, ]))), each = length(tc))
  L
}
F0 <- set_names(map(kinds, \(k) exp(centre(k))), kinds)
# draws: slope error (residuals redrawn by year, the four groups together) + a shock per year + that of the base years
FS <- set_names(map(kinds, \(kind) {
  E <- resid_m(rate_or_death(kind)) * sqrt(10 / 8); S <- resid_m(Ld[pre, ]) * sqrt(10 / 8)
  k <- matrix(sample(10, 10 * nsim, TRUE), 10); ky <- matrix(sample(10, 7 * nsim, TRUE), 7); kb <- matrix(sample(10, 3 * nsim, TRUE), 3); C <- centre(kind)
  out <- array(0, c(7, 4, nsim), list(tc, G$g, NULL))
  for (j in 1:4) { db <- colSums(xc * matrix(E[k, j], 10)) / Sxx
    out[, j, ] <- exp(C[, j] + outer(as.integer(tc) - 1934, db) + matrix(S[ky, j], 7) - rep(colMeans(matrix(S[kb, j], 3)), each = 7)) }
  out }), kinds)
N <- bind_rows(pv |> filter(year == 1934, province_code == "00", age != "other") |> select(year, sex, age, block, d), nat |> filter(year != 1934)) |> filter(year %in% c(base_yrs, 1936:1945))
stopifnot(all(base_yrs %in% N$year))
Nar <- xtabs(d ~ g + block + year, N |> mutate(g = factor(paste(sex, age), G$g)))   # group x block x year
nm <- function(yy, bl) rowSums(Nar[, bl, as.character(yy), drop = FALSE]) / length(yy)
cat("\n== check of the factors: women in natural causes, registered / expected - 1 ==\n")
Bf <- nm(base_yrs, sets$F)
print(map_dfr(kinds, \(k) as_tibble(exp(Ld[tc, ]) / (F0[[k]] * rep(Bf, each = 7)) - 1, rownames = "year") |> mutate(factor = k)) |>
        pivot_longer(starts_with("female"), names_to = "g") |> mutate(value = round(value, 3)) |> select(factor, g, year, value) |> pivot_wider(names_from = year, values_from = value) |>
        as.data.frame(), row.names = FALSE)

# 1-3. R -------------------------------------------------------------------------
P0 <- pv |> filter(province_code != "00", age != "other") |> mutate(g = paste(sex, age))
codes <- sort(unique(P0$province_code)); pname <- P0 |> distinct(province_code, province) |> distinct(province_code, .keep_all = TRUE)
arr <- function(yy, bl) {   # province x group matrix of deaths, summed over the blocks and averaged over the years
  z <- P0 |> filter(year %in% yy, block %in% bl) |> summarise(d = sum(d) / length(yy), .by = c(province_code, g))
  m <- matrix(0, length(codes), 4, dimnames = list(codes, G$g)); m[cbind(z$province_code, z$g)] <- z$d; m
}
AD <- map(sets, \(s) list(B = arr(base_yrs, s), `1939` = arr(1939, s), `1940` = arr(1940, s)))
prison <- ref("spain_ine_deaths_prison_province_1933-1946.csv", col_types = cols(province_code = "c")) |> filter(sex == "both", province_code != "00") |>
  select(year, province_code, prison = deaths)
Ball <- AD$F$B
vi <- rowSums(sapply(1936:1940, \(y) arr(y, "violent")[, "male 15-44"])) / Ball[, "male 15-44"] / 5
pr <- prison |> filter(year %in% 1939:1940) |> summarise(p = sum(prison), .by = province_code); pr <- set_names(pr$p, pr$province_code)[codes] / Ball[, "male 15-44"]
sw <- c("11", "41", "29", "06", "21", "14"); five <- c("27", "32", "35", "38", "42")
G_low <- "Tercio con menos violencia, sin el suroeste"
groups <- list(Todas = codes, low = head(setdiff(names(sort(vi)), sw), 15), `Cinco con menos violencia (script 99)` = five,
               `Sin el suroeste` = setdiff(codes, sw), `Sin las diez con más muertes en prisión` = names(sort(pr))[1:40])
names(groups)[2] <- G_low
nm_of <- function(k) paste(pname$province[match(k, pname$province_code)], collapse = ", ")
cat("\nleast violent third outside the southwest:", nm_of(groups[[2]]), "\nten with most prison deaths:", nm_of(names(sort(-pr))[1:10]), "\n")
# point estimate, 90 % interval and draws (draw k uses the baseline draw k everywhere)
excess <- function(dm, df, bm, bf, fm, ff) { Em <- colSums(fm) * bm; Ef <- colSums(ff) * bf
  list(rm = colSums(dm) / Em - 1, rf = colSums(df) / Ef - 1, Xm = colSums(dm) - Em, Xf = colSums(df) - Ef) }
one_R <- function(set, gname, kind, a, yy) {
  g <- paste(c("male", "female"), a); i <- match(groups[[gname]], codes); n <- length(i); y <- as.character(yy); ny <- length(y); A <- AD[[set]]
  v <- excess(cbind(map_dbl(y, \(t) sum(A[[t]][i, g[1]]))), cbind(map_dbl(y, \(t) sum(A[[t]][i, g[2]]))), sum(A$B[i, g[1]]), sum(A$B[i, g[2]]),
              F0[[kind]][y, g[1], drop = FALSE], F0[[kind]][y, g[2], drop = FALSE])
  J <- if (gname == "Todas") NULL else matrix(sample(i, n * nsim, TRUE), n)
  dr <- function(m, j, k = 1) rpois(nsim, k * (if (is.null(J)) sum(m[i, j]) else colSums(matrix(m[J, j], n)))) / k
  dm <- t(vapply(y, \(t) dr(A[[t]], g[1]), numeric(nsim))); df <- t(vapply(y, \(t) dr(A[[t]], g[2]), numeric(nsim)))
  k <- excess(dm, df, dr(A$B, g[1], 3), dr(A$B, g[2], 3), matrix(FS[[kind]][y, g[1], ], ny), matrix(FS[[kind]][y, g[2], ], ny))
  s <- ifelse(k$rf > 0.01, k$rm / k$rf, NA)   # women hardly above expected: R has no value
  list(row = tibble(set, provinces = gname, factor = kind, age = a, years = paste(unique(range(yy)), collapse = "-"), Xm = v$Xm, Xf = v$Xf, rm = v$rm, rf = v$rf,
                    R = v$rm / v$rf, lo = ci(s)[1], hi = ci(s)[2], undefined = mean(is.na(s))), draws = s)
}
grid <- bind_rows(
  expand_grid(set = names(sets), provinces = "Todas", factor = "common", age = c("15-44", "45-59"), yy = list(1939:1940, 1939, 1940)),
  expand_grid(set = c("C", "F"), provinces = names(groups)[-1], factor = "common", age = c("15-44", "45-59"), yy = list(1939:1940)),
  expand_grid(set = names(sets), provinces = "Todas", factor = kinds[-1], age = c("15-44", "45-59"), yy = list(1939:1940)),
  expand_grid(set = "C", provinces = G_low, factor = kinds[-1], age = "15-44", yy = list(1939:1940)))
RL <- pmap(grid, \(set, provinces, factor, age, yy) one_R(set, provinces, factor, age, yy))
Rt <- map_dfr(RL, "row"); keyR <- with(Rt, paste(set, provinces, factor, age, years, sep = "|")); drawsR <- set_names(map(RL, "draws"), keyR)
write_csv(Rt, "output/tables/intl_spain_hunger_ratio_causes.csv")
show <- function(d) print(as.data.frame(d |> mutate(across(c(Xm, Xf), round), across(c(rm, rf), ~ round(.x, 3)), across(c(R, lo, hi, undefined), ~ round(.x, 2)))), row.names = FALSE)
cat("\n== R by causes, all provinces, common trend ==\n"); show(Rt |> filter(provinces == "Todas", factor == "common"))
cat("\n== R by provinces, 1939-1940 ==\n"); show(Rt |> filter(provinces != "Todas"))
cat("\n== R with the other factors, 1939-1940 ==\n"); show(Rt |> filter(provinces == "Todas", factor != "common"))

# 4. carrying R to 1941-1942 -----------------------------------------------------
nat_R <- function(set, kind, a, yy) {
  g <- paste(c("male", "female"), a); y <- as.character(yy); ny <- length(y); B <- nm(base_yrs, sets[[set]])[g]; D <- matrix(sapply(yy, \(t) nm(t, sets[[set]])[g]), 2)
  v <- excess(cbind(D[1, ]), cbind(D[2, ]), B[1], B[2], F0[[kind]][y, g[1], drop = FALSE], F0[[kind]][y, g[2], drop = FALSE])
  k <- excess(matrix(rpois(ny * nsim, D[1, ]), ny), matrix(rpois(ny * nsim, D[2, ]), ny), rpois(nsim, 3 * B[1]) / 3, rpois(nsim, 3 * B[2]) / 3,
              matrix(FS[[kind]][y, g[1], ], ny), matrix(FS[[kind]][y, g[2], ], ny))
  s <- ifelse(k$rf > 0.01, k$rm / k$rf, NA)
  list(row = tibble(test = "national", set, factor = kind, age = a, years = paste(unique(range(yy)), collapse = "-"), rm = v$rm, rf = v$rf, R = v$rm / v$rf, lo = ci(s)[1], hi = ci(s)[2]), draws = s)
}
TN <- pmap(expand_grid(set = names(sets), kind = kinds, a = c("15-44", "45-59"), yy = list(1939:1940, 1941:1942, 1941, 1942)), nat_R)
Tt <- map_dfr(TN, "row"); names(TN) <- with(Tt, paste(set, factor, age, years, sep = "|"))
wide <- function(d, id) print(as.data.frame(d |> mutate(v = sprintf("%.2f (%.1f-%.1f)", R, lo, hi)) |> select(all_of(id), age, years, v) |> pivot_wider(names_from = years, values_from = v)), row.names = FALSE)
cat("\n== is R the same in 1939-1940 and 1941-1942? national, common trend ==\n"); wide(Tt |> filter(factor == "common"), "set")
cat("set C, the other factors:\n"); wide(Tt |> filter(factor != "common", set == "C"), "factor")

# between provinces: natural (and ill-defined) excess at 15-44. In 1941-1942 there is no cause by age: violent deaths,
# suicides and maternal deaths at 15-44 are the province's deaths of that cause x the national share at 15-44
a15 <- ref("spain_ine_deaths_province_sex_age15-44_1933-1946.csv", col_types = cols(province_code = "c")) |> summarise(all = sum(deaths), .by = c(year, province_code, sex))
sh <- nat0 |> summarise(sh = sum(d[age == "15-44"]) / sum(d), .by = c(year, sex, block))
c33 <- pv |> filter(province_code != "00") |> summarise(d = sum(d), .by = c(year, province_code, sex, block))
c41 <- ref("spain_ine_deaths_province_cause44_sex_1941-1946.csv", col_types = cols(cause_no = "c", province_code = "c", note = "c")) |>
  filter(cause_no != "total") |> mutate(block = block41(as.integer(cause_no))) |> summarise(d = sum(deaths), .by = c(year, province_code, sex, block))
out3 <- bind_rows(c33, c41) |> filter(block %in% c("violent", "suicide", "maternal"), year %in% yrs, d > 0) |> left_join(sh, by = c("year", "sex", "block")) |>
  summarise(o = sum(d * sh), .by = c(year, province_code, sex))
xp <- a15 |> filter(year %in% yrs) |> left_join(out3, by = c("year", "province_code", "sex")) |> transmute(year, province_code, sex, d_alloc = all - o) |>
  left_join(P0 |> filter(age == "15-44", block %in% sets$F, year %in% 1939:1940) |> summarise(d_true = sum(d), .by = c(year, province_code, sex)), by = c("year", "province_code", "sex")) |>
  mutate(d = coalesce(d_true, d_alloc), E = Ball[cbind(province_code, paste(sex, "15-44"))] * F0$common[cbind(as.character(year), paste(sex, "15-44"))])
stopifnot(!anyNA(xp$d))
cat("\nnatural deaths at 15-44 by province, 1939-1940: allocated with national shares against table XXIII:\n")
print(as.data.frame(xp |> filter(!is.na(d_true)) |> summarise(allocated = round(sum(d_alloc)), true = sum(d_true), mean_abs_error = round(mean(abs(d_alloc - d_true))),
                                                              cor_excess = round(cor(d_alloc - E, d_true - E), 3), .by = c(year, sex))), row.names = FALSE)
xw <- xp |> transmute(year, province_code, sex, X = d - E, E) |> pivot_wider(names_from = sex, values_from = c(X, E)) |>
  left_join(prison, by = c("year", "province_code")) |> left_join(tibble(province_code = codes, vrate = vi), by = "province_code") |> left_join(pname, by = "province_code")
write_csv(xw |> relocate(province, .after = province_code), "output/tables/intl_spain_nonviolent_excess_provinces.csv")
no_return <- c("29", "37", "47")   # Málaga, Salamanca, Valladolid: dashes that look like missing returns
wls <- function(X, y, w) .lm.fit(X * sqrt(w), y * sqrt(w))$coefficients
regdraws <- list()
regs <- map_dfr(list(1939:1940, 1941:1942), \(yy) {
  z <- xw |> filter(year %in% yy, !province_code %in% no_return) |> summarise(across(c(X_male, X_female, E_male, E_female, prison), sum), vrate = vrate[1], .by = province_code) |>
    mutate(rm = X_male / E_male, rf = X_female / E_female, pr = prison / E_male)
  X <- cbind(1, z$rf, z$pr, z$vrate)
  f <- function(j) c(wls(X[j, 1:2], z$rm[j], z$E_male[j])[2], wls(X[j, ], z$rm[j], z$E_male[j])[2:4])
  bs <- replicate(nsim, f(sample(nrow(z), replace = TRUE))); regdraws[[paste(range(yy), collapse = "-")]] <<- bs[1, ]
  tibble(test = "between provinces", years = paste(range(yy), collapse = "-"), term = c("R, women only", "R, with prison and violence", "male excess per prison death", "violence 1936-1940"),
         R = f(seq_len(nrow(z))), lo = apply(bs, 1, \(v) ci(v)[1]), hi = apply(bs, 1, \(v) ci(v)[2]), n = nrow(z)) })
cat("\n== between provinces (47, without Málaga, Salamanca and Valladolid): men's natural excess at 15-44 ==\n")
print(as.data.frame(regs |> mutate(across(c(R, lo, hi), ~ round(.x, 2)))), row.names = FALSE)
write_csv(bind_rows(Tt, regs), "output/tables/intl_spain_hunger_ratio_transport.csv")

# 5. violence 1940-1942 ------------------------------------------------------------
v97 <- tab("intl_spain_hunger_violence_national.csv") |> filter(grepl("joint", ages), year %in% 1940:1942) |> arrange(year)
viol <- "Violencia registrada (homicidio, guerra, ejecución, accidentes)"
q <- tab("intl_spain_cause_age_male_excess.csv") |> filter(cause == viol, year %in% 1940:1942) |>
  summarise(q = sum(H[age %in% c("45-54", "55-59")]) / sum(H[age %in% c("15-24", "25-34", "35-44")]), .by = year) |> arrange(year) |> pull(q)
Htot <- tab("intl_spain_hunger_violence_1940_1942.csv")$H_total[1]
y3 <- c("1940", "1941", "1942"); den <- v97$s * v97$denom; Vreg <- sum(v97$V_reg)
cnt <- function(bl) `colnames<-`(sapply(1940:1942, \(t) nm(t, bl)), y3)          # group x year
Dn <- cnt(sets$F); Bn <- nm(base_yrs, sets$F); my <- "male 15-44"; fy <- "female 15-44"
su <- cnt("suicide")[my, ] - nm(base_yrs, "suicide")[[my]]                        # men's suicides above peace: may be hidden violence
split1 <- function(dm, df, bm, bf, fm, ff) list(xs = dm - fm * rep(bm, each = 3) + su, h = (df / (ff * rep(bf, each = 3)) - 1) * fm * rep(bm, each = 3))
SD <- set_names(map(kinds, \(kind) list(
  p = split1(cbind(Dn[my, ]), cbind(Dn[fy, ]), Bn[[my]], Bn[[fy]], F0[[kind]][y3, my, drop = FALSE], F0[[kind]][y3, fy, drop = FALSE]),
  s = split1(matrix(rpois(3 * nsim, Dn[my, ]), 3), matrix(rpois(3 * nsim, Dn[fy, ]), 3), rpois(nsim, 3 * Bn[[my]]) / 3, rpois(nsim, 3 * Bn[[fy]]) / 3,
             matrix(FS[[kind]][y3, my, ], 3), matrix(FS[[kind]][y3, fy, ], 3)))), kinds)
Vn <- sum(sapply(1940:1942, \(t) sum(nm(t, "violent")[c(my, "male 45-59")]))); dV <- rnorm(nsim, 0, 1.15 * sqrt(Vn))   # noise of the registered violence
violence <- function(kind, R, draws) {
  s <- SD[[kind]]; hid <- sum(pmax(s$p$xs - R * s$p$h, 0) / den)
  hd <- colSums(pmax(s$s$xs - rep(draws, each = 3) * s$s$h, 0) / den); tot <- Vreg + dV + hd
  tibble(violence = Vreg + hid, lo = ci(tot)[1], hi = ci(tot)[2], hidden = hid, hidden_lo = ci(hd)[1], hidden_hi = ci(hd)[2])
}
kR <- function(set, prov = "Todas", kind = "common") paste(set, prov, kind, "15-44", "1939-1940", sep = "|")
cases <- bind_rows(tibble(set = names(sets), prov = "Todas", kind = "common"), tibble(set = "C", prov = names(groups)[-1], kind = "common"),
                   tibble(set = "F", prov = G_low, kind = "common"), expand_grid(set = "C", prov = c("Todas", G_low), kind = kinds[-1]))
Vt <- pmap_dfr(cases, \(set, prov, kind) { r <- Rt$R[keyR == kR(set, prov, kind)]
  bind_cols(tibble(R_from = "1939-1940", set, provinces = prov, factor = kind, R = r), violence(kind, r, drawsR[[kR(set, prov, kind)]])) })
Vt <- bind_rows(Vt, pmap_dfr(expand_grid(set = c("C", "D", "E"), kind = kinds), \(set, kind) { r <- TN[[paste(set, kind, "15-44", "1941-1942", sep = "|")]]
  bind_cols(tibble(R_from = "1941-1942", set, provinces = "Todas", factor = kind, R = r$row$R), violence(kind, r$row$R, r$draws)) })) |>
  mutate(hunger_men = Htot - violence)
# R from the regression between provinces, without controls: the high end
Vt <- bind_rows(Vt, map_dfr(c("1939-1940", "1941-1942"), \(y) { r <- regs |> filter(years == y, term == "R, women only")
  bind_cols(tibble(R_from = y, set = "F", provinces = "regresión entre provincias", factor = "common", R = r$R), violence("common", r$R, regdraws[[y]])) })) |>
  mutate(hunger_men = Htot - violence)
MAIN <- Vt |> filter(R_from == "1939-1940", set == "C", provinces == "Todas", factor == "common")
# one interval over the baselines as well: the four factors with equal weight, R of set C, all provinces
mix <- map(kinds, \(k) Vreg + dV + colSums(pmax(SD[[k]]$s$xs - rep(drawsR[[kR("C", "Todas", k)]], each = 3) * SD[[k]]$s$h, 0) / den)) |> unlist()
cat("\n== violence 1940-1942 (registered:", round(Vreg), ") ==\n")
print(as.data.frame(Vt |> mutate(across(c(violence, lo, hi, hidden, hidden_lo, hidden_hi, hunger_men), round), R = round(R, 2))), row.names = FALSE)
cat("set C, the four baselines with equal weight: median", round(median(mix, na.rm = TRUE)), "90 %", round(ci(mix)), "\n")
write_csv(bind_rows(Vt, tibble(R_from = "1939-1940", set = "C", provinces = "Todas", factor = "the four, equal weight", violence = median(mix, na.rm = TRUE), lo = ci(mix)[1], hi = ci(mix)[2])),
          "output/tables/intl_spain_violence_1940_1942_ratio.csv")
cat("by year, main: male excess", round(SD$common$p$xs), "| hunger", round(MAIN$R * SD$common$p$h), "| hidden violence", round(pmax(0, SD$common$p$xs - MAIN$R * SD$common$p$h) / den), "\n")

# the steps from 97 to here, all with the common trend
joint <- function(bl_f, bl_m, by) {   # R solved from 15-44 and 45-59 of the same year, as in 97
  f <- t(sapply(G$g, \(g) exp(slope(La[pre, ])[[g]] * (1940:1942 - 1934)) / mean(exp(slope(La[pre, ])[[g]] * (by - 1934)))))
  Ef <- nm(by, bl_f) * f; Em <- nm(by, bl_m) * f; X <- cnt(bl_f) - Ef; Xm <- cnt(bl_m) - Em
  h <- function(a) X[paste("female", a), ] / Ef[paste("female", a), ] * Em[paste("male", a), ]
  R <- (Xm["male 45-59", ] - q * Xm[my, ]) / (h("45-59") - q * h("15-44"))
  c(set_names(R, paste0("R_", y3)), violence = Vreg + sum(pmax(0, Xm[my, ] - R * h("15-44")) / den))
}
allnv <- c(sets$F, "suicide", "maternal")
st <- bind_rows(c(step = "0. Script 97, publicado", set_names(v97$R, paste0("R_", y3)), violence = sum(v97$total)),
                c(step = "1. Lo mismo, con 15-44 como un solo grupo", joint(allnv, allnv, c(1933, 1935))),
                c(step = "2. Sin las muertes maternas ni el suicidio en las mujeres", joint(sets$F, c(sets$F, "suicide"), c(1933, 1935))),
                c(step = "3. Con 1934 en la base", joint(sets$F, c(sets$F, "suicide"), base_yrs)),
                c(step = "4. R de 1939-1940, causas ligadas al hambre", set_names(rep(MAIN$R, 3), paste0("R_", y3)), violence = MAIN$violence)) |> mutate(across(-step, as.numeric))
cat("\n== from 97 to here ==\n"); print(as.data.frame(st |> mutate(across(starts_with("R_"), ~ round(.x, 2)), violence = round(violence))), row.names = FALSE)
write_csv(st, "output/tables/intl_spain_violence_1940_1942_steps.csv")

# deaths of hunger or thirst (rubric 189) inside the registered violence
hs <- ref("spain_ine_deaths_causes_detailed200_national_1941-1946.csv", col_types = cols(.default = "c")) |> filter(cause_no == "189", year %in% 1941:1942) |>
  summarise(d = sum(as.numeric(deaths)), .by = sex)
cat("\nrubric 189, hunger or thirst, 1941-1942, inside 'other violent deaths':", paste(hs$sex, hs$d), "| male excess it adds, about:", round((hs$d[hs$sex == "male"] - hs$d[hs$sex == "female"]) / 0.9), "\n")

# figure ----------------------------------------------------------------------------
pan <- c("Según las causas", "Según las provincias (causas C)", "Según las muertes esperadas (causas C)")
f1 <- Rt |> filter(age == "15-44", years == "1939-1940") |>
  mutate(panel = case_when(provinces == "Todas" & factor == "common" ~ pan[1], factor == "common" & set == "C" ~ pan[2], provinces == "Todas" & set == "C" ~ pan[3]),
         lab = case_when(panel == pan[1] ~ set_lab[set], panel == pan[2] ~ provinces, .default = kind_lab[factor])) |> filter(!is.na(panel))
t41 <- Tt |> filter(age == "15-44", years == "1941-1942", factor == "common" | set == "C") |>
  mutate(panel = ifelse(factor == "common", pan[1], pan[3]), lab = ifelse(factor == "common", set_lab[set], kind_lab[factor]))
cap <- 6
fd <- bind_rows(f1 |> mutate(w = "1939-1940"), t41 |> mutate(w = "1941-1942")) |>
  mutate(lab = factor(lab, rev(c(set_lab, names(groups)[-1], kind_lab[-1]))), panel = factor(panel, pan), hi = pmin(hi, cap), lo = pmax(lo, 0))
p1 <- ggplot(fd, aes(R, lab, colour = w)) +
  geom_vline(xintercept = 1, linetype = "dashed", colour = "grey50") + geom_vline(xintercept = MAIN$R, colour = "#7f1d1d", alpha = 0.4) +
  geom_linerange(aes(xmin = lo, xmax = hi), linewidth = 0.9, position = position_dodge(width = 0.6)) +
  geom_point(size = 2.6, position = position_dodge(width = 0.6)) +
  facet_grid(panel ~ ., scales = "free_y", space = "free_y", labeller = label_wrap_gen(24)) +
  scale_colour_manual(values = c(`1939-1940` = "#7f1d1d", `1941-1942` = "#2a78d6"), name = NULL) + coord_cartesian(xlim = c(0, cap)) +
  labs(title = "España: cuántas veces más subió el hambre la mortalidad de los hombres de 15-44 años que la de las mujeres (R)",
       subtitle = "Exceso relativo de hombres entre exceso relativo de mujeres, sin muertes violentas, suicidios ni muertes maternas. Base 1933-35. Barras: intervalo del 90 %,\ncortado en 6. Línea discontinua: hombres y mujeres por igual. Línea roja: el valor principal.",
       x = "R", y = NULL) +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", plot.title = element_text(face = "bold"), panel.grid.minor = element_blank(),
                                        strip.text.y = element_text(angle = 0, hjust = 0, face = "bold"), plot.title.position = "plot")
ggsave("figures/09_international/spain_hunger_ratio_causes.png", p1, width = 13, height = 8, bg = "white", dpi = 140)
cat("\nfigure written\n")
