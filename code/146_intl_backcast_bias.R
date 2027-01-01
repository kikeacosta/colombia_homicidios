# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 146. Where does the error of the backcasts come from, and what reduces it?
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# TEST: no estimator of the project changes here. All is out of sample as in
# 116: the violent deaths of the hidden years are erased first.
#
# versions, for the violent deaths of all ages by unit and year:
#   N    nothing in the block (116)
#   S    sex ratio of all deaths (116)
#   T    S with a trend: the non-violent sex ratio of the unit has a speed
#        that persists, w[t] = 0.9 w[t-1] + noise (three states)
#   A    from the ages 15-44: S on the deaths of 15-44, times all ages / 15-44
#        of the unit in the nearest five visible years on each side (pulled to
#        the national ratio with the weight of 20 deaths), interpolated in logs
#   AN   as A but with N at 15-44: the same change of ages without the sex ratio
#   SL, AL   S and A scaled to the national violent deaths that the model itself
#        estimates from the national sex ratio (nothing of the hidden years)
#   O    oracle: S with the true non-violent sex ratio of each unit. Not usable;
#        it is the floor of what a better model of that ratio could reach
# tests: the blocks of 72, and backcasts from other cuts (as in 116)
#
# all the versions are scored in the same cells: those with deaths of 15-44 (in
# the US four small states have none). INTL_REUSE=1 takes the fits of the last run
#
# inputs   data_inter/intl_datasets.rds (72); output/tables/deaths_15_44_unit_year_1923-2019.csv
#          and homicide_victims_unit_1979-2019.csv (114), for Colombia at 15-44
# outputs  output/tables/intl_backcast_bias_scores.csv, _differences.csv, _predictions.csv, _trend.csv
#          figures/09_international/intl_backcast_bias.png
#          data_inter/intl_backcast_bias_fits.rds
# time     about 4 minutes with 7 processes (the trend, most of it); 20 s with INTL_REUSE=1
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
suppressPackageStartupMessages(library(tidyverse)); options(width = 200)
source("code/70_intl_model_functions.R")
t0 <- Sys.time(); phi <- 0.9

# ---- data ----
io <- readRDS("data_inter/intl_datasets.rds"); cfg <- io$cfg
v <- c("country", "unit", "unit_label", "year", "d", "dm", "df", "h", "hm", "hf")
dat_all <- lapply(split(names(io$datasets), sapply(io$datasets, `[[`, "country")), function(nn)
  setNames(lapply(nn, function(n) io$datasets[[n]]$md$md[, v]), sapply(nn, function(n) io$datasets[[n]]$ages)))
vic <- read_csv("output/tables/homicide_victims_unit_1979-2019.csv", show_col_types = FALSE)
d15 <- read_csv("output/tables/deaths_15_44_unit_year_1923-2019.csv", show_col_types = FALSE)
dat_all$colombia[["15-44"]] <- dat_all$colombia$all |> select(country, unit, unit_label, year) |>
  inner_join(d15 |> transmute(unit, year, dm = dm_15_44, df = df_15_44, d = dm + df), by = c("unit", "year")) |>
  inner_join(vic |> transmute(unit, year, h = hom_15_44, hm = hom_male_15_44, hf = h - hm), by = c("unit", "year")) |> select(all_of(v)) |> arrange(unit, year)

# ---- three states: eta, u, and the speed of u (vectorised over the units) ----
tr_filter <- function(w, par, pi_m, x0, link = "log", smooth = FALSE) {
  K <- nrow(w$y_e); nt <- ncol(w$y_e)
  Fm <- rbind(c(1, 0, 0), c(0, 1, phi), c(0, 0, phi)); Q <- diag(c(par[1]^2, par[2]^2, 0)); q <- par[4]^2; Q[2:3, 2:3] <- Q[2:3, 2:3] + q
  x <- matrix(rep(c(x0[1], x0[2], 0), each = K), K); P <- array(0, c(K, 3, 3)); P[, 1, 1] <- 4; P[, 2, 2] <- 0.09; P[, 3, 3] <- max(q / (1 - phi^2), 1e-10)
  if (smooth) { xp <- xf <- array(NA, c(K, 3, nt)); Pp <- Pf <- array(NA, c(K, 3, 3, nt)) }
  ll <- 0
  upd <- function(i, H, inn, R) {
    PH <- sapply(1:3, function(a) P[i, a, 1] * H[, 1] + P[i, a, 2] * H[, 2] + P[i, a, 3] * H[, 3]); PH <- matrix(PH, ncol = 3)
    S <- rowSums(PH * H) + R
    x[i, ] <<- x[i, ] + PH * (inn / S)
    for (a in 1:3) for (b in 1:3) P[i, a, b] <<- P[i, a, b] - PH[, a] * PH[, b] / S
    ll <<- ll - 0.5 * sum(log(2 * pi * S) + inn^2 / S)
  }
  for (t in seq_len(nt)) {
    if (t > 1) {
      x <- x %*% t(Fm); P2 <- P
      for (a in 1:3) for (b in 1:3) { s <- Q[a, b]; for (k in 1:3) for (l in 1:3) if (Fm[a, k] != 0 && Fm[b, l] != 0) s <- s + Fm[a, k] * Fm[b, l] * P[, k, l]; P2[, a, b] <- s }
      P <- P2
    }
    if (smooth) { xp[, , t] <- x; Pp[, , , t] <- P }
    i <- which(!is.na(w$y_sr[, t]))
    if (length(i)) {
      r <- w$rho[i, t]; g0 <- intl_g(r + x[i, 2], x[i, 1], pi_m, link)
      H <- cbind((intl_g(r + x[i, 2], x[i, 1] + 1e-5, pi_m, link) - g0) / 1e-5, (intl_g(r + x[i, 2] + 1e-5, x[i, 1], pi_m, link) - g0) / 1e-5, 0)
      upd(i, H, w$y_sr[i, t] - g0, par[3]^2 + w$q_sr[i, t])
    }
    i <- which(!is.na(w$y_e[, t]))
    if (length(i)) upd(i, cbind(rep(1, length(i)), 0, 0), w$y_e[i, t] - x[i, 1], intl_s_e^2 + w$q_e[i, t])
    if (smooth) { xf[, , t] <- x; Pf[, , , t] <- P }
  }
  if (!smooth) return(ll)
  xs <- xf
  for (t in rev(seq_len(nt - 1))) for (k in seq_len(K)) xs[k, , t] <- xf[k, , t] + Pf[k, , , t] %*% t(Fm) %*% solve(Pp[k, , , t + 1], xs[k, , t + 1] - xp[k, , t + 1])
  matrix(xs[, 1, ], K)
}
fit_trend <- function(md, pi_m, x0, start) {
  w <- intl_ll_prepare(md)
  best <- NULL
  for (sw in c(0.002, 0.01)) { o <- optim(log(pmax(c(start, sw), 1e-4)), function(lp) -tr_filter(w, exp(lp), pi_m, x0), method = "BFGS", control = list(maxit = 200)); if (is.null(best) || o$value < best$value) best <- o }
  eta <- tr_filter(w, exp(best$par), pi_m, x0, smooth = TRUE)
  list(par = exp(best$par), loglik = -best$value, eta = eta[cbind(match(md$unit, unique(md$unit)), ave(md$year, md$unit, FUN = seq_along))])
}

# national violent deaths estimated from the national sex ratio, as inside intl_model_data_visible()
nat_level <- function(m, hidden) {
  n <- m$nat; hid <- n$year %in% hidden
  z <- data.frame(year = n$year, rho = 0, y_sr = log(n$dm / n$df), q_sr = 1 / n$dm + 1 / n$df, y_e = ifelse(hid, NA, log(n$h / n$d)), q_e = 1 / n$h, y_pi = NA_real_)
  k <- intl_kf_unit(z, m$par_nat, m$pi_m, c(log(sum(n$h[!hid]) / sum(n$d[!hid])), mean(n$rho[!hid])), smooth = TRUE)
  data.frame(year = n$year, nat = exp(k$eta) * n$d)[hid, ]
}

run_one <- function(j) {
  cc <- j$cc; hidden <- j$block
  fit <- function(dat, trend, pi_fix) {
    hid <- dat$year %in% hidden; dv <- dat; dv$h[hid] <- NA; dv$hm[hid] <- NA; dv$hf[hid] <- NA
    m <- intl_model_data_visible(dv, pi_m = pi_fix); md <- m$md; f <- intl_fit(md, m$pi_m, x0 = m$x0, fast = TRUE)
    S <- intl_run(md, f$par, m$pi_m, smooth = TRUE, x0 = m$x0); mn <- md; mn$y_sr[mn$year %in% hidden] <- NA
    fN <- intl_fit(mn, m$pi_m, x0 = m$x0, fast = TRUE); N <- intl_run(mn, fN$par, m$pi_m, smooth = TRUE, x0 = m$x0)
    out <- md |> transmute(unit, year, d, S = exp(S$eta) * d, N = exp(N$eta) * d)
    pars <- NULL
    if (trend) {
      tr <- fit_trend(md, m$pi_m, m$x0, f$par); out$T <- exp(tr$eta) * md$d
      i <- match(paste(md$unit, md$year), paste(dat$unit, dat$year)); s <- dat$h[i] / dat$d[i]; mm <- dat$dm[i] / (dat$dm[i] + dat$df[i]); m0 <- (mm - s * m$pi_m) / (1 - s)
      mo <- md; ok <- is.finite(m0) & m0 > 0 & m0 < 1; mo$rho[ok] <- log(m0 / (1 - m0))[ok]
      out$O <- exp(intl_run(mo, c(f$par[1], 1e-4, f$par[3]), m$pi_m, smooth = TRUE, x0 = m$x0)$eta) * md$d
      pars <- data.frame(country = cc, block = j$name, test = j$test, s_u = f$par[[2]], s_u_trend = tr$par[2], s_w = tr$par[4], gain_loglik = tr$loglik - f$loglik)
    }
    list(out = out |> left_join(nat_level(m, hidden), by = "year") |> filter(year %in% hidden), pars = pars)
  }
  a <- dat_all[[cc]]$all; y <- dat_all[[cc]][["15-44"]]
  fa <- fit(a, TRUE, if (cc == "colombia") 0.90); fy <- fit(y, FALSE, NULL)
  # all ages / 15-44 by unit, from the visible years
  b <- inner_join(a |> select(unit, year, ha = h), y |> select(unit, year, hy = h), by = c("unit", "year")) |> filter(!year %in% hidden)
  side <- function(yy) { u <- sort(unique(b$year)); if (yy == "before") tail(u[u < min(hidden)], 5) else head(u[u > max(hidden)], 5) }
  rat <- bind_rows(lapply(c("before", "after"), function(s) { z <- b |> filter(year %in% side(s)); if (!nrow(z)) return(NULL)
    R <- sum(z$ha) / sum(z$hy); z |> summarise(lr = log((sum(ha) + 20 * R) / (sum(hy) + 20)), .by = unit) |> mutate(at = mean(side(s))) }))
  rr <- rat |> group_by(unit) |> group_modify(function(z, k) data.frame(year = hidden, lr = if (nrow(z) == 1) z$lr else approx(z$at, z$lr, xout = hidden, rule = 2)$y)) |> ungroup()
  R <- fa$out |> rename(nat_all = nat) |> left_join(fy$out |> select(unit, year, S15 = S, N15 = N, nat15 = nat), by = c("unit", "year")) |> left_join(rr, by = c("unit", "year")) |>
    mutate(A = S15 * exp(lr), AN = N15 * exp(lr)) |>
    mutate(SL = S * nat_all / sum(S), AL = A * nat15 / sum(S15, na.rm = TRUE), .by = year) |>
    left_join(a |> select(unit, unit_label, year, hom_obs = h), by = c("unit", "year")) |>
    left_join(y |> select(unit, year, hom15_obs = h), by = c("unit", "year")) |>
    mutate(country = cc, test = j$test, block = j$name, .before = 1)
  list(pred = R, pars = fa$pars)
}

# ---- jobs: the blocks of 72 and backcasts from other cuts ----
jobs <- list()
for (cc in names(dat_all)) {
  y <- sort(unique(dat_all[[cc]]$all$year)); k <- cfg[[cc]]
  add <- function(b, test) for (n in names(b)) jobs[[length(jobs) + 1]] <<- list(cc = cc, block = b[[n]], name = n, test = test)
  add(k$blocks, "interior"); add(k$back, "backcast"); add(k$forward, "forward")
  cuts <- setdiff(seq(min(y) + 9, max(y) - 12, by = 5), max(k$back[[1]])); cuts <- cuts[cuts < max(dat_all[[cc]]$all$year[!is.na(dat_all[[cc]]$all$hm)])]
  add(setNames(lapply(cuts, function(z) min(y):z), paste0(min(y), "-", cuts)), "other cut")
}
fits <- "data_inter/intl_backcast_bias_fits.rds"
cl <- parallel::makeCluster(7)
parallel::clusterExport(cl, c("dat_all", "phi", "tr_filter", "fit_trend", "nat_level", "run_one"))
invisible(parallel::clusterEvalQ(cl, { suppressPackageStartupMessages(library(dplyr)); source("code/70_intl_model_functions.R") }))
if (Sys.getenv("INTL_REUSE") == "1" && file.exists(fits)) { res <- readRDS(fits); cat("fits of the last run\n")
} else {
  jobs <- jobs[order(-sapply(jobs, function(j) nrow(dat_all[[j$cc]]$all)))]   # the longest first
  res <- parallel::parLapplyLB(cl, jobs, function(j) run_one(j), chunk.size = 1); saveRDS(res, fits)
}
pred <- bind_rows(lapply(res, `[[`, "pred")) |> filter(hom_obs > 0); cat("cells without 15-44, left out:", sum(is.na(pred$A)), "of", nrow(pred), "\n")
pred <- filter(pred, !is.na(A)); pars <- bind_rows(lapply(res, `[[`, "pars"))
cat(length(jobs), "blocks,", round(difftime(Sys.time(), t0, units = "secs")), "s\n")
cat("cells without an estimate:\n"); print(colSums(is.na(pred[, c("N", "S", "T", "A", "AN", "SL", "AL", "O")])))

long <- pred |> pivot_longer(c(N, S, T, A, AN, SL, AL, O), names_to = "model", values_to = "p") |> mutate(e = abs(p / hom_obs - 1), l = log(p / hom_obs))
sc <- long |> filter(is.finite(e)) |> summarise(n = n(), error = 100 * median(e), bias = mean(l), rmse_log = sqrt(mean(l^2)), .by = c(country, test, block, model))
tot <- long |> filter(is.finite(e)) |> summarise(total = 100 * (sum(p) / sum(hom_obs) - 1), .by = c(country, test, block, model))
scores <- left_join(sc, tot, by = c("country", "test", "block", "model"))
write_csv(scores |> mutate(across(where(is.double), ~ signif(.x, 4))), "output/tables/intl_backcast_bias_scores.csv")
write_csv(pred |> select(country, test, block, unit, unit_label, year, d, hom_obs, N, S, T, A, AN, SL, AL, O) |> mutate(across(where(is.double), ~ signif(.x, 5))), "output/tables/intl_backcast_bias_predictions.csv")
wide <- function(x, val) x |> summarise(z = weighted.mean(.data[[val]], n), .by = c(test, country, model)) |> pivot_wider(names_from = model, values_from = z) |> arrange(test, country)
cat("\n== median absolute error (%), blocks averaged ==\n"); print(as.data.frame(wide(scores, "error")), digits = 3, row.names = FALSE)
cat("\n== mean log error ==\n"); print(as.data.frame(wide(scores, "bias")), digits = 2, row.names = FALSE)
cat("\n== error of the national total of the block (%) ==\n"); print(as.data.frame(wide(scores, "total")), digits = 2, row.names = FALSE)
cat("\n== trend: gain of the likelihood ==\n"); print(pars |> mutate(across(where(is.double), ~ signif(.x, 3))), row.names = FALSE)

# ---- figure: backcast of the first 15 years ----
lb <- c(N = "Sin pistas", S = "Razón de sexos, todas las edades", T = "La misma, con tendencia", A = "Razón de sexos a los 15–44 años")
g <- scores |> filter(test == "backcast", model %in% names(lb)) |>
  mutate(model = factor(lb[model], lb), pais = c(brazil = "Brasil", colombia = "Colombia", ecuador = "Ecuador", mexico = "México", us = "Estados Unidos")[country]) |>
  ggplot(aes(error, fct_reorder(pais, error, .fun = max), colour = model, shape = model)) +
  geom_line(aes(group = pais), colour = "grey80", linewidth = 1) + geom_point(size = 3.2) +
  scale_colour_manual(values = c("grey55", "#0072B2", "#56B4E9", "#D55E00")) + scale_shape_manual(values = c(1, 16, 17, 15)) + scale_x_continuous(limits = c(0, NA)) +
  labs(x = "Error mediano por unidad y año (%)", y = NULL, colour = NULL, shape = NULL, title = "Hacia atrás, el error baja al estimar con las edades 15–44",
       subtitle = "Muertes violentas de todas las edades en los primeros 15 años, ocultos; fuera de muestra") +
  theme_minimal(base_size = 12) + theme(legend.position = "bottom", panel.grid.minor = element_blank()) + guides(colour = guide_legend(nrow = 2))
ggsave("figures/09_international/intl_backcast_bias.png", g, width = 8.5, height = 4.6, dpi = 150, bg = "white")

# ---- differences with S, resampling the units as in 125 ----
B <- 2000
pairs <- list(c("S", "N"), c("T", "S"), c("A", "S"), c("SL", "S"), c("AL", "S"), c("A", "AN"), c("AN", "N"))
boot <- function(z) { # differences of the median error; blocks weighted by cells
  set.seed(146); us <- unique(z$unit); bl <- unique(z$block); ms <- unique(z$model); nu <- length(us)
  M <- lapply(bl, function(b) lapply(setNames(ms, ms), function(m) { k <- z[z$block == b & z$model == m, ]; u <- match(k$unit, us); t <- match(k$year, unique(k$year))
    a <- matrix(NA_real_, max(t), nu); a[cbind(t, u)] <- k$e; a }))
  f <- function(i) { r <- sapply(M, function(p) sapply(p, function(a) median(a[, i], na.rm = TRUE))); n <- sapply(M, function(p) sum(!is.na(p[[1]][, i]))); ok <- n > 0
    100 * drop(r[, ok, drop = FALSE] %*% n[ok]) / sum(n) }
  list(d = f(seq_len(nu)), b = replicate(B, f(sample(nu, replace = TRUE))))
}
key <- interaction(long$test, long$country, drop = TRUE, sep = "|"); parts <- split(as.data.frame(long[, c("unit", "year", "block", "model", "e")]), key)
parallel::clusterExport(cl, c("boot", "B")); bb <- parallel::parLapplyLB(cl, parts, function(z) boot(z), chunk.size = 1); parallel::stopCluster(cl); names(bb) <- names(parts)
dd <- list()
for (ts in unique(long$test)) for (p in pairs) {
  k <- grep(paste0("^", ts, "\\|"), names(bb)); z <- lapply(bb[k], function(x) list(d = x$d[[p[1]]] - x$d[[p[2]]], b = x$b[p[1], ] - x$b[p[2], ])); names(z) <- sub(".*\\|", "", names(z))
  if (length(z) > 1) z[["mean of the countries"]] <- list(d = mean(sapply(z, `[[`, "d")), b = rowMeans(sapply(z, `[[`, "b")))
  for (cc in names(z)) dd[[length(dd) + 1]] <- data.frame(test = ts, country = cc, pair = paste(p, collapse = " - "), diff = z[[cc]]$d, lo = unname(quantile(z[[cc]]$b, .025)), hi = unname(quantile(z[[cc]]$b, .975)))
}
write_csv(pars |> mutate(across(where(is.double), ~ signif(.x, 4))), "output/tables/intl_backcast_bias_trend.csv")
dd <- bind_rows(dd); 
write_csv(dd |> mutate(across(where(is.double), ~ signif(.x, 4))), "output/tables/intl_backcast_bias_differences.csv")
cat("\n== difference of the error, points (95 %) ==\n")
print(as.data.frame(dd |> mutate(v = sprintf("%.1f (%.1f, %.1f)%s", diff, lo, hi, ifelse(lo > 0 | hi < 0, "*", ""))) |> select(test, country, pair, v) |> pivot_wider(names_from = pair, values_from = v)), row.names = FALSE)
cat(round(difftime(Sys.time(), t0, units = "secs")), "s\n")
