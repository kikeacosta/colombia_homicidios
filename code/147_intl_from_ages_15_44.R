# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 147. The version from the ages 15-44 (A of 146) in the main tables of the
#      international validation: errors, intervals and annual changes
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# Violent deaths of all ages, everything out of sample as in 116 and 125.
#   A     S on the deaths of 15-44, times all ages / 15-44 of the unit in the five
#         nearest visible years of each side (pulled to the national ratio with
#         the weight of 20 deaths), interpolated in logs. Where a unit-year has
#         no estimate at 15-44 (four small states of the US), S of all ages
#   AT    A rescaled to the national total of violent deaths of all ages of the
#         year: the information of ST and B1 of 125
# sd of log A   variance = sd_eta^2 at 15-44 (with that of rho_t, 70)
#                 + 1/h15 - 1/h of the years that give the ratio (h15 is part of h)
#                 + v0 + v1 k, the drift of the ratio: fitted in the visible years,
#                   predicting the ratio of each year from five years that end
#                   1, 3, 5, 8 or 12 years away (k: as in 117)
# correction    as in 117: six forms, the form and its b from the backcasts of the
#               other four countries; and b from half of the states of a country
# differences   as in 125: whole units resampled, 95 % percentile interval
# check         A does not move when the violent deaths of the hidden years change;
#               A of the blocks of 146 is the same
#
# inputs   data_inter/intl_datasets.rds (72); output/tables/deaths_15_44_unit_year_1923-2019.csv
#          and homicide_victims_unit_1979-2019.csv (114); the predictions of 116, 125 and 146
# outputs  output/tables/intl_ages_15_44_{predictions,scores,differences,coverage,
#          distance,parameters,changes,dynamic_years}.csv
#          figures/09_international/intl_ages_15_44_differences.png and _colombia.png
#          data_inter/intl_ages_15_44_fits.rds
# time     about 1 minute with 7 processes. "reuse" starts from the last fits
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressPackageStartupMessages(library(tidyverse)); options(width = 220)
source("code/70_intl_model_functions.R")
t0 <- Sys.time(); say <- function(...) cat(sprintf("[%3.0f s]", as.numeric(difftime(Sys.time(), t0, units = "secs"))), ..., "\n")
n_boot <- 2000; n_proc <- 7

# ---- data, as in 146 ----
io <- readRDS("data_inter/intl_datasets.rds"); cfg <- io$cfg
v <- c("country", "unit", "unit_label", "year", "d", "dm", "df", "h", "hm", "hf")
get_d <- function(cc, a) { i <- which(sapply(io$datasets, function(z) z$country == cc && z$ages == a)); if (length(i)) io$datasets[[i]]$md$md[, v] |> mutate(unit = as.character(unit)) }
ccs <- unique(sapply(io$datasets, `[[`, "country"))
dall <- setNames(lapply(ccs, get_d, "all"), ccs); d15 <- setNames(lapply(ccs, get_d, "15-44"), ccs)
d15$colombia <- dall$colombia |> select(country, unit, unit_label, year) |>
  inner_join(read_csv("output/tables/deaths_15_44_unit_year_1923-2019.csv", show_col_types = FALSE) |> transmute(unit, year, dm = dm_15_44, df = df_15_44, d = dm + df), by = c("unit", "year")) |>
  inner_join(read_csv("output/tables/homicide_victims_unit_1979-2019.csv", show_col_types = FALSE) |> transmute(unit, year, h = hom_15_44, hm = hom_male_15_44, hf = h - hm), by = c("unit", "year")) |>
  select(all_of(v)) |> arrange(unit, year)

# ---- ratio all ages / 15-44 ----
# b: visible unit-years with ha and hy. window: log ratio of a set of years, with its sampling variance
window <- function(b, yy) { z <- b[b$year %in% yy, ]; R <- sum(z$ha) / sum(z$hy)
  z |> summarise(Ha = sum(ha), Hy = sum(hy), .by = unit) |> transmute(unit, lr = log((Ha + 20 * R) / (Hy + 20)), vw = pmax(1 / (Hy + 20) - 1 / (Ha + 20 * R), 0), at = mean(yy)) }
ratio_drift <- function(b) {
  ys <- sort(unique(b$year)); out <- list()
  for (y in ys) for (g in c(1, 3, 5, 8, 12)) for (s in c(-1, 1)) { w <- y + s * (g + 0:4); if (!all(w %in% ys)) next
    out[[length(out) + 1]] <- window(b, w) |> inner_join(b[b$year == y & b$hy >= 20, ], by = "unit") |> transmute(g, e2 = (log(ha / hy) - lr)^2 - vw - pmax(1 / hy - 1 / ha, 0)) }
  m <- bind_rows(out) |> summarise(e2 = mean(e2), .by = g)
  f <- coef(lm(e2 ~ g, m))
  if (f[2] < 0) f <- c(mean(m$e2), 0) else if (f[1] < 0) f <- c(0, sum(m$e2 * m$g) / sum(m$g^2))
  c(v0 = max(f[[1]], 0), v1 = max(f[[2]], 0))
}

run_job <- function(j) {
  cc <- j$cc; hidden <- j$block[[1]]; a <- j$a; y <- j$y
  yr <- sort(unique(a$year)); dst <- cbind(year = yr, intl_distance(yr, setdiff(yr, hidden))) |> filter(year %in% hidden)
  s15 <- intl_validate_visible(y, j$block, variants = "S")$pred
  b <- inner_join(a |> select(unit, year, ha = h), y |> select(unit, year, hy = h), by = c("unit", "year")) |> filter(!year %in% hidden)
  vis <- sort(unique(b$year)); dr <- ratio_drift(b)
  w <- bind_rows(lapply(list(tail(vis[vis < min(hidden)], 5), head(vis[vis > max(hidden)], 5)), function(yy) if (length(yy)) window(b, yy)))
  r <- w |> reframe(year = hidden, { q <- if (n() == 1) rep(1, length(hidden)) else pmin(pmax((at[2] - hidden) / (at[2] - at[1]), 0), 1)
                                       data.frame(lr = q * lr[1] + (1 - q) * lr[n()], vw = if (n() == 1) vw[1] else q^2 * vw[1] + (1 - q)^2 * vw[2]) }, .by = unit)
  out <- a |> filter(year %in% hidden) |> select(unit, unit_label, year, d, hom_obs = h) |> left_join(dst, by = "year") |>
    left_join(s15 |> select(unit, year, p15 = hom_pred, sd15 = sd_eta, sdc15 = sd_change), by = c("unit", "year")) |> left_join(r, by = c("unit", "year")) |>
    mutate(A = p15 * exp(lr), sd = sqrt(sd15^2 + vw + dr[["v0"]] + dr[["v1"]] / (1 / kb + 1 / ka)), sdc = sqrt(sdc15^2 + dr[["v1"]]), source = "15-44")
  if (anyNA(out$A)) { # S of all ages where there is nothing at 15-44
    s <- intl_validate_visible(a, j$block, variants = "S", pi_m = if (cc == "colombia") 0.90)$pred
    i <- which(is.na(out$A)); k <- match(paste(out$unit, out$year)[i], paste(s$unit, s$year))
    out$A[i] <- s$hom_pred[k]; out$sd[i] <- s$sd_eta[k]; out$sdc[i] <- s$sd_change[k]; out$source[i] <- "all ages"
  }
  stopifnot(!anyNA(out$A), !anyNA(out$sd))
  out |> mutate(AT = A * sum(hom_obs) / sum(A), .by = year) |> mutate(country = cc, test = j$test, block = names(j$block), v0 = dr[["v0"]], v1 = dr[["v1"]], .before = 1)
}

# ---- jobs: blocks of 72, the common block, other cuts and dynamic years of 116 ----
dynamic <- list(colombia = c(1991, 1986, 1996), mexico = c(2011, 2006, 2016), brazil = c(2014, 2009, 2019), us = c(1991, 1986, 1996), ecuador = c(2023, 2018, 2024))
jobs <- list()
for (cc in ccs) {
  a <- dall[[cc]]; y <- d15[[cc]]; k <- cfg[[cc]]; ys <- sort(unique(a$year))
  add <- function(bl, test, a. = a, y. = y) for (i in seq_along(bl)) jobs[[length(jobs) + 1]] <<- list(cc = cc, block = bl[i], test = test, a = a., y = y.)
  add(k$blocks, "interior"); add(k$back, "backcast"); add(k$forward, "forward")
  if (!"2011-2018" %in% names(k$blocks)) add(list("2011-2018" = 2011:2018), "common block")
  cuts <- setdiff(seq(min(ys) + 9, max(ys) - 12, by = 5), max(k$back[[1]])); cuts <- cuts[cuts < max(a$year[!is.na(a$hm)])]
  add(setNames(lapply(cuts, function(z) min(ys):z), paste0(min(ys), "-", cuts)), "other cut")
  dy <- dynamic[[cc]]; add(setNames(list(dy[2]:dy[3]), paste(dy[2], dy[3], sep = "-")), "dynamic year")
  if (cc %in% c("brazil", "ecuador")) { # the check of the leaks
    set.seed(147); rnd <- function(x) { i <- x$year %in% k$back[[1]]; x$h[i] <- rbinom(sum(i), x$d[i], 0.3); x$hm[i] <- rbinom(sum(i), x$h[i], 0.7); x$hf[i] <- x$h[i] - x$hm[i]; x }
    add(k$back, "check", rnd(a), rnd(y)) }
}
fits <- "data_inter/intl_ages_15_44_fits.rds"
if ("reuse" %in% commandArgs(trailingOnly = TRUE)) all <- readRDS(fits) else {
  say(length(jobs), "jobs")
  jobs <- jobs[order(-sapply(jobs, function(j) nrow(j$a)))]
  cl <- parallel::makeCluster(n_proc); parallel::clusterExport(cl, c("window", "ratio_drift", "run_job"))
  invisible(parallel::clusterEvalQ(cl, { suppressPackageStartupMessages(library(dplyr)); source("code/70_intl_model_functions.R") }))
  all <- bind_rows(parallel::parLapplyLB(cl, jobs, function(j) run_job(j), chunk.size = 1)); parallel::stopCluster(cl); saveRDS(all, fits)
}
say("fits ready")
ky <- c("country", "block", "unit", "year")
ck <- inner_join(filter(all, test == "check") |> select(all_of(ky), x = A, xs = sd), filter(all, test == "backcast") |> select(all_of(ky), A, sd), by = ky)
stopifnot(nrow(ck) > 0, max(abs(ck$x / ck$A - 1)) < 1e-6, max(abs(ck$xs / ck$sd - 1)) < 1e-6)
p146 <- read_csv("output/tables/intl_backcast_bias_predictions.csv", show_col_types = FALSE, col_types = cols(unit = "c")) |> select(all_of(ky), test, A146 = A)
j <- inner_join(all, p146, by = c(ky, "test")); cat("largest difference with 146:", signif(max(abs(j$A / j$A146 - 1)), 2), "in", nrow(j), "cells\n"); stopifnot(nrow(j) == nrow(p146), max(abs(j$A / j$A146 - 1)) < 1e-3)
all <- filter(all, test != "check")
all <- bind_rows(all, filter(all, test == "interior", block == "2011-2018") |> mutate(test = "common block")) |> filter(hom_obs > 0)
write_csv(all |> select(country, test, block, unit, unit_label, year, source, d, hom_obs, A, AT, sd_log = sd) |> mutate(across(where(is.double), ~ signif(.x, 5))), "output/tables/intl_ages_15_44_predictions.csv")
cat("cells from all ages:", sum(all$source == "all ages"), "of", nrow(all), "\n"); print(as.data.frame(all |> distinct(country, test, block, v0, v1) |> summarise(sd0 = mean(sqrt(v0)), sd1 = mean(sqrt(v1)), .by = country)), digits = 2)

# ---- errors and differences in the cells of 125 ----
p125 <- read_csv("output/tables/intl_three_methods_oos_predictions.csv", show_col_types = FALSE, col_types = cols(unit = "c")) |> filter(ages == "all") |>
  select(all_of(ky), test, m, d, hom_obs, hom_pred) |> pivot_wider(names_from = m, values_from = hom_pred)
mt <- c("N", "S", "A", "D", "DN", "ST", "AT", "B1", "DT", "DNT")
P <- p125 |> left_join(all |> select(all_of(ky), test, A, AT), by = c(ky, "test")); stopifnot(!anyNA(P[, mt]))
T <- P |> summarise(across(all_of(c("hom_obs", "d", mt)), sum), .by = c(country, test, block, unit)) |> mutate(year = 0)
pairs <- list(c("A", "S"), c("A", "N"), c("D", "A"), c("DN", "A"), c("AT", "ST"), c("B1", "AT"), c("DNT", "AT"), c("AT", "A"))
boot1 <- function(z) {
  set.seed(147); us <- unique(z$unit); nu <- length(us); bl <- split(z, z$block)
  M <- lapply(bl, function(k) lapply(setNames(mt, mt), function(m) { a <- matrix(NA_real_, length(unique(k$year)), nu); a[cbind(match(k$year, unique(k$year)), match(k$unit, us))] <- 100 * abs(k[[m]] / k$hom_obs - 1); a }))
  f <- function(i) { r <- sapply(M, function(p) sapply(p, function(a) matrixStats::colMedians(matrix(a[, i], ncol = 1), na.rm = TRUE))); n <- sapply(M, function(p) sum(!is.na(p[[1]][, i]))); ok <- n > 0
    drop(r[, ok, drop = FALSE] %*% n[ok]) / sum(n) }
  list(country = z$country[1], test = z$test[1], level = z$level[1], share = 100 * sum(z$hom_obs) / sum(z$d), bias = sapply(mt, function(m) mean(log(z[[m]] / z$hom_obs))), est = f(seq_len(nu)), b = replicate(n_boot, f(sample(nu, replace = TRUE))))
}
sets <- c(lapply(split(P, ~ country + test, drop = TRUE), mutate, level = "unit_year"), lapply(split(T, ~ country + test, drop = TRUE), mutate, level = "unit_total"))
cl <- parallel::makeCluster(n_proc); parallel::clusterExport(cl, c("mt", "n_boot")); B <- parallel::parLapplyLB(cl, unname(sets), boot1, chunk.size = 1); parallel::stopCluster(cl); say("resampling done")
sc <- bind_rows(lapply(B, function(b) tibble(level = b$level, test = b$test, country = b$country, violent_share_pct = b$share, m = mt, error = b$est, bias_log = b$bias, lo95 = apply(b$b, 1, quantile, .025), hi95 = apply(b$b, 1, quantile, .975))))
o125 <- read_csv("output/tables/intl_three_methods_oos_scores.csv", show_col_types = FALSE) |> filter(ages == "all") |> select(level, test, country, m, e125 = error)
cmp <- inner_join(sc, o125, by = c("level", "test", "country", "m")); stopifnot(nrow(cmp) == nrow(sc) - 2 * length(B), max(abs(cmp$error / cmp$e125 - 1)) < 2e-3)
gr <- split(B, sapply(B, function(b) paste(b$level, b$test)))
dd <- bind_rows(lapply(gr, function(g) bind_rows(lapply(pairs, function(p) {
  x <- lapply(g, function(b) list(c = b$country, d = b$est[[p[1]]] - b$est[[p[2]]], b = b$b[p[1], ] - b$b[p[2], ]))
  if (length(x) > 1) x <- c(x, list(list(c = "mean of countries", d = mean(sapply(x, `[[`, "d")), b = rowMeans(sapply(x, `[[`, "b")))))
  bind_rows(lapply(x, function(q) tibble(level = g[[1]]$level, test = g[[1]]$test, country = q$c, comparison = paste(p, collapse = " - "), difference = q$d, lo95 = quantile(q$b, .025), hi95 = quantile(q$b, .975)))) }))))
sg <- function(x) mutate(x, across(where(is.double), ~ signif(.x, 4)))
write_csv(sg(sc), "output/tables/intl_ages_15_44_scores.csv"); write_csv(sg(dd), "output/tables/intl_ages_15_44_differences.csv")
for (l in c("unit_year", "unit_total")) { cat("\n== error,", l, "==\n"); print(as.data.frame(sc |> filter(level == l) |> mutate(error = round(error, 1), share = round(violent_share_pct, 1)) |> select(test, country, share, m, error) |> pivot_wider(names_from = m, values_from = error) |> arrange(test, country)), row.names = FALSE)
  cat("\n== differences ==\n"); print(as.data.frame(dd |> filter(level == l) |> mutate(v = sprintf("%.1f (%.1f, %.1f)%s", difference, lo95, hi95, ifelse(lo95 > 0 | hi95 < 0, "*", ""))) |> select(test, country, comparison, v) |> pivot_wider(names_from = comparison, values_from = v) |> arrange(test, country)), row.names = FALSE) }

# ---- intervals, as in 117 ----
q <- all |> filter(!test %in% c("dynamic year", "common block")) |> mutate(err = log(hom_obs / A), noise = intl_s_e^2 + 1 / A, k = 1 / (1 / kb + 1 / ka), sd_eta = sd)
forms <- names(intl_widen_forms); upper <- c(none = 0, constant = 6, scale_rw = 5, scale_linear = 2, add_rw = 1, add_linear = 0.5); back <- c("backcast", "other cut")
half <- function(d, f, b) intl_z90 * sqrt(intl_widen_forms[[f]](d$sd_eta, d$k, b)^2 + d$noise)
score <- function(d, f, b) { h <- half(d, f, b); 2 * h + 20 * pmax(abs(d$err) - h, 0) }
wt <- function(d) as.numeric(1 / table(d$country)[d$country])
fit_b <- function(d, f) if (f == "none") 0 else { w <- wt(d); optimize(function(b) sum(w * score(d, f, b)), c(0, upper[[f]]), tol = 1e-4)$minimum }
loo <- function(d) sapply(forms, function(f) mean(sapply(unique(d$country), function(cc) mean(score(d[d$country == cc, ], f, fit_b(d[d$country != cc, ], f))))))
bc <- filter(q, test %in% back); set.seed(147); par <- list(); ev <- list(); st <- list()
for (cc in ccs) { tr <- filter(bc, country != cc); f <- names(which.min(loo(tr))); b <- fit_b(tr, f); par[[cc]] <- tibble(left_out = cc, form = f, b = b)
  ev[[cc]] <- filter(q, country == cc) |> mutate(h0 = half(pick(everything()), "none", 0), h1 = half(pick(everything()), f, b), sd1 = intl_widen_forms[[f]](sd_eta, k, b)) }
f <- names(which.min(loo(bc))); par$none <- tibble(left_out = "none", form = f, b = fit_b(bc, f)); par <- bind_rows(par)
for (cc in ccs) { z <- filter(q, country == cc); u <- unique(z$unit)
  st[[cc]] <- bind_rows(lapply(1:20, function(i) { a <- sample(u, length(u) %/% 2); b <- fit_b(filter(z, unit %in% a, test %in% back), f); te <- filter(z, !unit %in% a); te |> mutate(ok = abs(err) <= half(te, f, b)) |> summarise(ok = mean(ok), .by = test) })) |> summarise(states_out = mean(ok), .by = test) |> mutate(country = cc) }
ev <- bind_rows(ev)
cov <- ev |> summarise(n = n(), before = mean(abs(err) <= h0), after = mean(abs(err) <= h1), sd_before = mean(sd_eta), sd_after = mean(sd1), .by = c(test, country)) |> left_join(bind_rows(st), by = c("test", "country")) |> arrange(test, country)
dst <- ev |> filter(test %in% back) |> mutate(years = as.character(cut(ka, c(0, 5, 10, 15, 20, 50), labels = c("01-05", "06-10", "11-15", "16-20", "21+")))) |> summarise(before = mean(abs(err) <= h0), after = mean(abs(err) <= h1), .by = c(country, years))
write_csv(sg(par), "output/tables/intl_ages_15_44_parameters.csv"); write_csv(sg(cov), "output/tables/intl_ages_15_44_coverage.csv"); write_csv(sg(dst), "output/tables/intl_ages_15_44_distance.csv")
cat("\n== correction ==\n"); print(as.data.frame(par)); print(round(loo(bc), 3)); cat("\n== coverage ==\n"); print(as.data.frame(cov), digits = 2)
cat("\n== by distance ==\n"); print(as.data.frame(dst |> summarise(countries = n(), before = mean(before), worst = min(after), after = mean(after), .by = years) |> arrange(years)), digits = 2)

# ---- changes from one year to the next, as in 116 ----
ch <- all |> filter(test %in% c("interior", "backcast", "forward")) |> arrange(country, test, block, unit, year) |>
  mutate(p = lag(year) == year - 1, y = log(hom_obs / d) - lag(log(hom_obs / d)), x = log(A / d) - lag(log(A / d)), nq = 1 / hom_obs + 1 / lag(hom_obs), .by = c(country, test, block, unit)) |> filter(p %in% TRUE)
chg <- ch |> mutate(real = abs(y) > intl_z90 * sqrt(nq)) |> summarise(n = n(), correlation = cor(y, x), sd_ratio = sd(x) / sd(y), direction = mean(sign(y[real]) == sign(x[real])), error = 100 * median(abs(y - x)), error0 = 100 * median(abs(y)),
  coverage90 = mean(abs(y - x) <= intl_z90 * sqrt(sdc^2 + 2 * intl_s_e^2 + nq), na.rm = TRUE), no_sd = sum(is.na(sdc)), .by = c(test, country)) |> arrange(test, country)
c116 <- read_csv("output/tables/intl_out_of_sample_changes.csv", show_col_types = FALSE) |> filter(ages == "all", grepl("^S:", model)) |> select(test, country, n116 = n, cor_S = correlation, dir_S = direction, error_S = error)
chg <- left_join(chg, c116, by = c("test", "country")); write_csv(sg(chg), "output/tables/intl_ages_15_44_changes.csv"); cat("\n== annual changes ==\n"); print(as.data.frame(chg), digits = 2)

# ---- most dynamic year ----
dyn <- all |> filter(test == "dynamic year", year == sapply(country, function(x) dynamic[[x]][1])) |> summarise(national = 100 * (sum(A) / sum(hom_obs) - 1), A = 100 * median(abs(A / hom_obs - 1)), AT = 100 * median(abs(AT / hom_obs - 1)), .by = c(country, year)) |>
  left_join(read_csv("output/tables/intl_out_of_sample_dynamic_years.csv", show_col_types = FALSE) |> mutate(m = sub(":.*", "", model)) |> select(country, m, error) |> pivot_wider(names_from = m, values_from = error), by = "country")
write_csv(sg(dyn), "output/tables/intl_ages_15_44_dynamic_years.csv"); cat("\n== most dynamic year ==\n"); print(as.data.frame(dyn), digits = 3)
# ---- figures ----
pais <- c(colombia = "Colombia", brazil = "Brasil", mexico = "México", ecuador = "Ecuador", us = "EE. UU.", "mean of countries" = "Promedio")
cp <- c("A - S" = "Por 15–44 (A) frente a\nrazón de todas las edades (S)", "A - N" = "Por 15–44 (A)\nfrente a sin pistas (N)", "DN - A" = "Directo (DN)\nfrente a por 15–44 (A)", "B1 - AT" = "Regresión (B1) frente a\npor 15–44 (AT), con total")
pr <- c(interior = "años intermedios", backcast = "hacia atrás", forward = "hacia adelante", "common block" = "2011–2018")
base <- theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), plot.title.position = "plot", strip.text = element_text(face = "bold"), strip.text.y = element_text(angle = 0, hjust = 0))
fd <- dd |> filter(level == "unit_year", comparison %in% names(cp)) |> mutate(fila = factor(pais[country], rev(pais)), prueba = factor(pr[test], pr), comp = factor(cp[comparison], cp),
  gana = factor(case_when(hi95 < 0 ~ "menor error el primero", lo95 > 0 ~ "menor error el segundo", TRUE ~ "no se distinguen"), c("menor error el primero", "no se distinguen", "menor error el segundo")))
g1 <- ggplot(fd, aes(difference, fila, colour = gana)) + geom_vline(xintercept = 0, colour = "grey55", linetype = "22") + geom_linerange(aes(xmin = lo95, xmax = hi95), linewidth = 0.6) + geom_point(size = 2) +
  scale_colour_manual(values = c("menor error el primero" = "#2a78d6", "no se distinguen" = "grey55", "menor error el segundo" = "#eb6834"), name = NULL) + facet_grid(prueba ~ comp, scales = "free", space = "free_y") +
  labs(title = "Todas las edades: qué método se equivoca menos, y con qué seguridad", subtitle = "Diferencia del error mediano por unidad y año, en puntos, fuera de muestra. Menos de 0: el primero se equivoca menos.\nLínea: intervalo del 95 % remuestreando estados completos.", x = "puntos", y = NULL) + base
ggsave("figures/09_international/intl_ages_15_44_differences.png", g1, width = 12, height = 7.5, dpi = 160, bg = "white")
u6 <- c("antioquia", "valle_del_cauca", "tolima", "bolivar", "cundinamarca", "santander"); lb <- c("Intervalo del modelo", "Intervalo corregido")
ec <- ev |> filter(country == "colombia", test == "backcast", unit %in% u6) |> mutate(unit_label = factor(unit_label, unique(unit_label)[match(u6, unique(unit))]))
bd <- bind_rows(mutate(ec, s = sd1, t = lb[2]), mutate(ec, s = sd_eta, t = lb[1])) |> mutate(lo = 100 * A / d * exp(-intl_z90 * s), hi = 100 * A / d * exp(intl_z90 * s), t = factor(t, rev(lb)))
g2 <- ggplot(ec, aes(year)) + geom_ribbon(data = bd, aes(ymin = lo, ymax = hi, fill = t)) + geom_line(aes(y = 100 * A / d, linetype = "Estimado"), colour = "#1c5cab", linewidth = 0.7) + geom_point(aes(y = 100 * hom_obs / d, shape = "Registrado"), size = 1.7) +
  scale_fill_manual(values = setNames(c("#dbe9fb", "#86b6ef"), rev(lb)), name = NULL) + scale_linetype_manual(values = "solid", name = NULL) + scale_shape_manual(values = 16, name = NULL) + scale_y_log10(labels = scales::label_number(drop0trailing = TRUE)) + scale_x_continuous(breaks = seq(1980, 1992, 4)) + facet_wrap(~unit_label, scales = "free_y") +
  labs(title = "Colombia hacia atrás, 1979–1993, estimando con las edades 15–44", subtitle = "Muertes violentas como % de las defunciones, escala logarítmica. El primer año conocido es 1994.\nCorrección calibrada en los otros cuatro países.", x = NULL, y = NULL) + base
ggsave("figures/09_international/intl_ages_15_44_colombia.png", g2, width = 11, height = 6.3, dpi = 160, bg = "white")
w <- ev |> filter(country == "colombia", test == "backcast"); cat("\nColombia, interval for 1000:", round(1000 * exp(c(-1, 1) * intl_z90 * mean(w$sd_eta))), "->", round(1000 * exp(c(-1, 1) * intl_z90 * mean(w$sd1))), "\n")
say("done")
