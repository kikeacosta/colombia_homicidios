# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 136. Growth balance open to migration, by department, 1985-2015
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# Completeness of the registered deaths of each department RELATIVE to the
# country in 1985-1995, 1995-2005 and 2005-2015, with the method of 133 and 137.
# It is the second measure of completeness of 50, next to Adair-Lopez (33).
#
#   population  DANE scaled to WPP by year, sex and age (138). with DANE as it is,
#               the balances come out too low, above all in men (see 138)
#   migration   net balances that DANE adopted by department (Estudios
#               Postcensales 7, tables 4 and 6), net of the national one; half to
#               each sex; ages from the residuals of the survival ratios
#   fit         geometric mean of four age windows; slope = ratio of the standard
#               deviations. the country is fitted too and each department is
#               divided by it: the level comes from 42, not from here
#   gap         log(balance / Adair-Lopez), mean of both sexes, after both are
#               centred so that the registered deaths keep the national level
#
# limits      the population between censuses is DANE's own projection, so the
#             balance is not fully independent of DANE's mortality; Arauca,
#             Casanare, Putumayo, San Andres and the Amazon group are too small for
#             a period of their own: 50 takes the mean of their three gaps
#
# units       the 29 of 50
# output      output/tables/dept_growth_balance_open_1985-2015.csv
# needs       data_input/migration/dane_internal/ (not in git); run after 33
# time        about 15 seconds
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls())
suppressPackageStartupMessages({library(tidyverse); library(arrow)})
options(width = 170)
source("code/138_population_to_wpp.R")
rd <- function(f) read_csv(f, show_col_types = FALSE)
mig_dir <- "data_input/migration/dane_internal/"
if (!dir.exists(mig_dir)) mig_dir <- paste0("C:/Users/kikep/gits/colombia_homicidios/", mig_dir)   # not in git: main folder

periods <- list(c(1985, 1995), c(1995, 2005), c(2005, 2015))
a5 <- seq(0, 80, 5)
unit_of <- function(cod) if_else(cod %in% c("91", "94", "95", "97", "99"), "9X", cod)
key <- function(x) gsub("[^a-z]", "", tolower(iconv(x, "UTF-8", "ASCII//TRANSLIT")))

raw <- read_parquet("output/deaths_pop_munic_age_1985_2023.parquet") |> transmute(cod = unit_of(cod_dpto), dpto, year, sex, age = pmin(age, 80), pop, d = dx_all)
names_tab <- raw |> distinct(cod, dpto) |> slice(1, .by = cod) |>
  mutate(dpto = case_when(cod == "9X" ~ "Grupo Amazonía", cod == "88" ~ "San Andrés y Providencia", TRUE ~ dpto), k = key(dpto))
r <- raw |> summarise(pop = sum(pop, na.rm = TRUE), d = sum(d), .by = c(cod, year, sex, age)) |>
  mutate(d = d * (1 + sum(d[is.na(age)]) / sum(d[!is.na(age)])), .by = c(cod, year, sex)) |> filter(!is.na(age)) |> pop_to_wpp()

mig <- bind_rows(rd(paste0(mig_dir, "epc07_snm_department_1985-2005.csv")), rd(paste0(mig_dir, "epc07_snm_department_2005-2020.csv"))) |>
  filter(unit != "Nacional") |> mutate(k = key(unit), y0 = as.integer(substr(quinquenio, 1, 4))) |> left_join(names_tab |> select(k, cod), by = "k")
stopifnot(!anyNA(mig$cod), nrow(mig) == 29 * 7, nrow(names_tab) == 29)

over <- function(v) rev(cumsum(rev(v)))
windows <- list(c(5, 70), c(15, 65), c(30, 65), c(30, 75))
ggb <- function(p1, p2, d, nm, span) {   # as in 133 and 137
  n <- length(a5); py <- over(sqrt(p1 * p2))
  y <- c(NA, sqrt(p1[-n] * p2[-1]) / 5) / py - log(over(p2) / over(p1)) / span + over(nm) / py
  x <- over(d) / py
  exp(mean(log(sapply(windows, \(w) { i <- a5 >= w[1] & a5 <= w[2]; sd(x[i]) / sd(y[i]) }))))
}
single <- function(n) pmax(diff(splinefun(c(a5, 100), c(0, cumsum(n)), method = "hyman")(0:100)), 0)
wide <- function(d, v) { m <- xtabs(as.formula(paste(v, "~ id + a")), mutate(d, id = paste(cod, sex), a = age %/% 5 * 5)); class(m) <- "matrix"; m }

balance <- function(y1, y2, open = TRUE) {
  L <- y2 - y1; w <- c(0.5, rep(1, L - 1), 0.5)
  P1 <- wide(filter(r, year == y1), "pop"); P2 <- wide(filter(r, year == y2), "pop")
  D <- wide(filter(r, year %in% y1:y2) |> mutate(d = d * w[year - y1 + 1] / L), "d")
  stopifnot(identical(rownames(P1), rownames(D)), identical(rownames(P1), rownames(P2)))
  id_cod <- sub(" .*", "", rownames(P1)); id_sex <- sub(".* ", "", rownames(P1))
  profile <- sapply(c("m", "f"), function(s) {   # ages of the migrants
    i <- which(id_sex == s); a <- sapply(i, \(j) single(P1[j, ])); b <- sapply(i, \(j) single(P2[j, ]))
    res <- abs(b[(L + 1):100, ] - rowSums(b)[(L + 1):100] / rowSums(a)[1:(100 - L)] * a[1:(100 - L), ])
    x <- rowSums(apply(res, 2, \(q) tapply(q, factor(pmin((0:(99 - L) + L / 2) %/% 5 * 5, 80), a5), sum)), na.rm = TRUE)
    x[a5 >= 60] <- 0; x / sum(x) })
  q <- mig |> filter(y0 >= y1, y0 < y2) |> summarise(snm = sum(snm) / L, .by = cod) |>
    left_join(filter(r, year == y1) |> summarise(p = sum(pop), .by = cod), by = "cod") |> mutate(net = snm - sum(snm) * p / sum(p))
  net <- setNames(q$net, q$cod)[id_cod]
  country <- sapply(c("m", "f"), \(s) { i <- id_sex == s; ggb(colSums(P1[i, ]), colSums(P2[i, ]), colSums(D[i, ]), 0 * a5, L) })
  tibble(cod = id_cod, sex = id_sex, registered_5plus = rowSums(D[, -1]), country_ggb = country[id_sex],
         rel = map_dbl(seq_along(id_cod), \(j) ggb(P1[j, ], P2[j, ], D[j, ], profile[, id_sex[j]] * net[[j]] / 2 * open, L)) / country[id_sex])
}
al <- rd("output/tables/completeness_empirical_dept_1985-2023.csv") |>
  filter(level == "department", variant == "non_violent", model == 1, q5_source == "DANE-ENDS", sex %in% c("m", "f"))
centre <- function(v, R) v * sum(R / v) / sum(R)
out <- map_dfr(periods, \(p) balance(p[1], p[2]) |> rename(rel_ggb = rel) |>
                 left_join(balance(p[1], p[2], FALSE) |> select(cod, sex, rel_ggb_closed = rel), by = c("cod", "sex")) |>
                 left_join(al |> filter(year %in% p[1]:p[2]) |> summarise(rel_al = mean(pmin(completeness, 1)), .by = c(cod, sex)), by = c("cod", "sex")) |>
                 mutate(across(c(rel_ggb, rel_ggb_closed, rel_al), \(v) centre(v, registered_5plus)), .by = sex) |>
                 mutate(period = paste0(p[1], "-", p[2]), mid = mean(p))) |>
  mutate(small = cod %in% c("81", "85", "86", "88", "9X"), gap = log(rel_ggb / rel_al), gap_unit = mean(gap), .by = c(period, cod)) |>
  left_join(names_tab |> select(cod, unit = dpto), by = "cod") |>
  select(period, mid, cod, unit, sex, small, registered_5plus, country_ggb, rel_ggb, rel_ggb_closed, rel_al, gap, gap_unit) |> arrange(period, cod, sex)
stopifnot(nrow(out) == 3 * 29 * 2, !anyNA(out), all(out$rel_ggb > 0))
write_csv(out |> mutate(across(where(is.double), \(v) signif(v, 5))), "output/tables/dept_growth_balance_open_1985-2015.csv")

show <- function(x) print(as.data.frame(mutate(x, across(where(is.double) & !any_of("mid"), \(v) round(v, 2)))), row.names = FALSE)
cat("agreement of the two measures (log), by period:\n")
show(out |> summarise(cor = cor(log(rel_ggb), log(rel_al)), cor_closed = cor(log(rel_ggb_closed), log(rel_al)), sd_gap = sd(gap), .by = c(period, sex, small)))
cat("\nrelative completeness, mean of both sexes:\n")
show(out |> summarise(balance = exp(mean(log(rel_ggb))), adair = exp(mean(log(rel_al))), .by = c(unit, period)) |> pivot_wider(names_from = period, values_from = c(balance, adair)))
