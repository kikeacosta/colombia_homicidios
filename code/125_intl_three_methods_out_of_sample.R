# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 125. The three methods (86) and the common block 2011-2018 (88) fully out of
#      sample, with the uncertainty of the differences between methods
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 86 and 88 take from the hidden years the standard deviations and the starting
# state of the state-space model, the share of men among the violent deaths (used
# by the direct estimator too) and, in S and DN, rho_t. Two smaller leaks: the
# regression and ST were rescaled over the unit-years with some violent death,
# so they knew where there was none. Here the violent deaths of the hidden years are
# erased first (as in 116) and every method gets one of two sets of information:
#
#   nothing     deaths by sex of the hidden years; violent deaths of the others
#     N    state-space, not even the sex ratio (interpolation, the reference)
#     S    state-space with the sex ratio, rho_t estimated
#     D    direct estimator, the unit's own non-violent ratio (5 visible years on
#          each side), as in 86
#     DN   the same deviation from the national ratio, with the rho_t of S
#   total       the same, and the national total of violent deaths of each year
#     ST   state-space, rho_t from that total, rescaled to it
#     B0   regression without the sex ratio, rescaled to the total
#     B1   regression with the sex ratio, rescaled to the total
#     DT   D rescaled to the total
#     DNT  DN with rho_t from the total, rescaled to it (new: the direct
#          estimator with exactly the information of ST)
# The totals are those of all the units, with or without violent deaths. Errors are
# measured in the cells of 72 (h > 0), the same for all methods. Colombia keeps the
# share of men at 0.90, an assumption of 65 and not a measure.
#
# error       as in 86: median absolute error (%) of each block, averaged over
#             the blocks of the test with the cells as weights. By unit and year,
#             and on the total of the block by unit
# differences error of one method minus another in the same cells. Interval: whole
#             units are drawn with replacement within each country (all their years
#             and blocks together, the same draw for every method), 95 % percentile
#             interval. "mean of countries": plain average, each country resampled
#             on its own; the countries are fixed
#             The interval says how much depends on which states there are. It
#             holds the fits, the blocks and the countries fixed: it does not cover
#             what would happen in another period or in a sixth country
# checks      (1) N, S, D and DN do not move when the violent deaths of the hidden
#             years are changed at random, and the others do not move when they are
#             shuffled between units; (2) N, S and ST equal those of 116
#
# inputs   data_inter/intl_datasets.rds (72), output/tables/intl_out_of_sample_predictions.csv (116)
#          output/tables/intl_three_methods_scores.csv, _scores_unit_totals.csv (86)
#          output/tables/intl_holdout_2015_scores.csv (88)
# outputs  output/tables/intl_three_methods_oos_predictions.csv
#          output/tables/intl_three_methods_oos_scores.csv        (error with interval)
#          output/tables/intl_three_methods_oos_differences.csv
#          output/tables/intl_three_methods_oos_vs_published.csv
#          output/tables/intl_holdout_2015_oos_scores.csv         (the year 2015, as in 88)
#          figures/09_international/intl_three_methods_oos_differences.png
#          figures/09_international/intl_holdout_2015_oos.png
#          data_inter/intl_three_methods_oos_fits.rds  (all the predictions, with the checks)
# time     about 5 minutes with 3 processes. With the argument "reuse" it starts
#          from the saved predictions and repeats only sections 3 to 5
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressPackageStartupMessages(library(tidyverse))
source("code/70_intl_model_functions.R")
say <- function(...) cat(format(Sys.time(), "%H:%M:%S"), ..., "\n")
options(width = 220)
n_proc <- 3
n_boot <- 2000
common <- list("2011-2018" = 2011:2018)

io <- readRDS("data_inter/intl_datasets.rds"); cfg <- io$cfg
dats <- lapply(io$datasets, function(ds) list(country = ds$country, ages = ds$ages,
                                              dat = select(ds$md$md, country, unit, unit_label, year, d, dm, df, h, hm, hf)))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 1. direct estimator and regression from visible data ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# dv: unit-year data with NA in h, hm and hf in the hidden years. h_nat: national
# totals by year. Neither function sees anything else
direct_visible <- function(dv, h_nat, pi_m = NULL, k_side = 5) {
  s <- intl_model_data_visible(dv, pi_m = pi_m)                 # rho_t estimated
  k <- intl_model_data_visible(dv, pi_m = pi_m, h_nat = h_nat)  # rho_t from the national total
  p <- s$pi_m; known <- h_nat                 # (s$md has its own column h_nat)
  md <- s$md |> mutate(rho_known = k$md$rho[match(paste(unit, year), paste(k$md$unit, k$md$year))],
                       lnv = log(pmax(dm - p * h, 1) / pmax(df - (1 - p) * h, 1)), dev = lnv - rho)
  hid <- is.na(md$h); lo <- min(md$year[hid]); hi <- max(md$year[hid])
  side <- function(z, sfx) z |> summarise(lnv = mean(lnv), dev = mean(dev), yr = mean(year), .by = unit) |> rename_with(\(x) paste0(x, sfx), -unit)
  L <- md[!hid, ] |> filter(year < lo) |> slice_max(year, n = k_side, by = unit) |> side("_l")
  R <- md[!hid, ] |> filter(year > hi) |> slice_min(year, n = k_side, by = unit) |> side("_r")
  est <- function(lr, dm, df) pmax((dm - exp(lr) * df) / (p - exp(lr) * (1 - p)), 1)
  x <- md[hid, ] |> left_join(L, by = "unit") |> left_join(R, by = "unit") |>
    mutate(w = case_when(is.na(yr_l) ~ 1, is.na(yr_r) ~ 0, TRUE ~ (year - yr_l) / (yr_r - yr_l)),
           own = coalesce((1 - w) * lnv_l, 0) + coalesce(w * lnv_r, 0),
           dv_ = coalesce((1 - w) * dev_l, 0) + coalesce(w * dev_r, 0),
           D = est(own, dm, df), DN = est(rho + dv_, dm, df), DT = D, DNT = est(rho_known + dv_, dm, df),
           tot = known$h[match(year, known$year)]) |>
    mutate(DT = DT * tot / sum(DT), DNT = DNT * tot / sum(DNT), .by = year)
  stopifnot(!anyNA(x$D), !anyNA(x$DN))
  x |> select(unit, year, D, DN, DT, DNT) |> pivot_longer(-c(unit, year), names_to = "m", values_to = "hom_pred") |> mutate(note = "")
}

# the regressions of intl_simple(): fitted on the visible unit-years with violent
# deaths (what the state-space model observes too), predicted for all the hidden ones
simple_visible <- function(dv, h_nat) {
  z <- dv |> mutate(d_nat = sum(d), .by = year) |>
    mutate(log_nat = log(h_nat$h[match(year, h_nat$year)] / d_nat), lsr = ifelse(dm > 0 & df > 0, log(dm / df), NA),
           lsr_c = lsr - mean(lsr, na.rm = TRUE))
  hid <- is.na(z$h)
  fit <- filter(z[!hid, ], h > 0, h < d, !is.na(lsr)); new <- z[hid, ]
  # (a unit-year without deaths of women, if any, gets the mean ratio of its unit)
  new <- new |> left_join(summarise(fit, m_ = mean(lsr_c), .by = unit), by = "unit") |> mutate(lsr_c = coalesce(lsr_c, m_))
  run <- function(f) tryCatch(suppressWarnings(glmmTMB::glmmTMB(f, data = fit, family = glmmTMB::nbinom2)), error = function(e) NULL)
  bad <- function(m) is.null(m) || !isTRUE(m$sdr$pdHess) || m$fit$convergence != 0
  m0 <- run(h ~ log_nat + (1 | unit) + offset(log(d)))
  m1 <- run(h ~ log_nat + lsr_c + (1 + lsr_c | unit) + offset(log(d))); n1 <- "ok"
  if (bad(m1)) {
    m2 <- run(h ~ log_nat + lsr_c + (1 | unit) + (0 + lsr_c | unit) + offset(log(d)))
    if (!is.null(m2)) { m1 <- m2; n1 <- if (bad(m2)) "uncorrelated, not converged" else "uncorrelated" } else n1 <- "not converged"
  }
  out <- function(m, lab, note) new |> mutate(mu = predict(m, newdata = new, type = "response"), tot = h_nat$h[match(year, h_nat$year)]) |>
    mutate(hom_pred = mu * tot / sum(mu), .by = year) |> transmute(unit, year, m = lab, hom_pred, note = note)
  bind_rows(out(m0, "B0", if (bad(m0)) "not converged" else "ok"), out(m1, "B1", n1))
}

run_job <- function(j) {
  ds <- dats[[j$nm]]; dat <- if (is.null(j$dat)) ds$dat else j$dat
  dat$unit <- as.character(dat$unit)
  pi_out <- if (ds$country == "colombia") 0.90
  h_nat <- summarise(dat, h = sum(h), .by = year)
  dv <- dat; dv[dv$year %in% j$block[[1]], c("h", "hm", "hf")] <- NA
  ss <- intl_validate_visible(dat, j$block, pi_m = pi_out)
  bind_rows(ss$pred |> transmute(unit, year, m = sub(":.*", "", model), hom_pred, note = "") |> filter(m != "SN"),
            direct_visible(dv, h_nat, pi_out), simple_visible(dv, h_nat)) |>
    left_join(select(dat, unit, unit_label, year, d, hom_obs = h), by = c("unit", "year")) |>
    mutate(country = ds$country, ages = ds$ages, test = j$test, block = names(j$block), .before = 1)
}

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 2. fits ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
jobs <- list()
for (nm in names(dats)) {
  k <- cfg[[dats[[nm]]$country]]
  add <- function(bl, test) for (i in seq_along(bl)) jobs[[length(jobs) + 1]] <<- list(nm = nm, block = bl[i], test = test)
  add(k$blocks, "interior"); add(k$back, "backcast"); add(k$forward, "forward")
  stopifnot(all(c(2010, 2019) %in% dats[[nm]]$dat$year))
  if (!names(common) %in% names(k$blocks)) add(common, "common block") # in Brazil it is one of the blocks of 72, copied below
}
# the check of the leaks, in one interior and one backcast block
set.seed(125)
for (nm in c("brazil all", "ecuador 15-44")) {
  k <- cfg[[dats[[nm]]$country]]
  for (bl in list(k$blocks[1], k$back)) {
    x <- dats[[nm]]$dat; i <- x$year %in% bl[[1]]
    rnd <- x; rnd$h[i] <- rbinom(sum(i), x$d[i], 0.02 + 0.5 * x$h[i] / x$d[i]); rnd$hm[i] <- rbinom(sum(i), rnd$h[i], 0.7); rnd$hf[i] <- rnd$h[i] - rnd$hm[i]
    shf <- x |> mutate(o = if (year[1] %in% bl[[1]]) sample(n()) else seq_len(n()), h = h[o], hm = hm[o], hf = hf[o], .by = year) |> select(-o)
    jobs[[length(jobs) + 1]] <- list(nm = nm, block = bl, test = "check: random", dat = rnd)
    jobs[[length(jobs) + 1]] <- list(nm = nm, block = bl, test = "check: shuffled", dat = shf)
  }
}
jobs <- jobs[order(-sapply(jobs, function(j) nrow(dats[[j$nm]]$dat)))]
fits <- "data_inter/intl_three_methods_oos_fits.rds"
if ("reuse" %in% commandArgs(trailingOnly = TRUE)) { all <- readRDS(fits) } else {
say(length(jobs), "jobs")
cl <- parallel::makeCluster(n_proc)
parallel::clusterExport(cl, c("dats", "run_job", "direct_visible", "simple_visible"))
invisible(parallel::clusterEvalQ(cl, { suppressPackageStartupMessages({ library(dplyr); library(tidyr) }); source("code/70_intl_model_functions.R") }))
all <- bind_rows(parallel::parLapplyLB(cl, jobs, function(j) run_job(j), chunk.size = 1))
parallel::stopCluster(cl)
all <- bind_rows(all, all |> filter(test == "interior", block == names(common)) |> mutate(test = "common block"))
stopifnot(n_distinct(paste(all$country, all$ages)[all$test == "common block"]) == length(dats))
saveRDS(all, fits)
say("fits done")
}

free <- c("N", "S", "D", "DN"); with_total <- c("ST", "B0", "B1", "DT", "DNT"); m_order <- c(free, with_total)
chk <- filter(all, grepl("check", test)) |> select(country, ages, block, unit, year, m, test, alt = hom_pred) |>
  inner_join(filter(all, test %in% c("interior", "backcast")) |> select(country, ages, block, unit, year, m, hom_pred), by = c("country", "ages", "block", "unit", "year", "m")) |>
  summarise(max_change = max(abs(alt / hom_pred - 1)), .by = c(test, m)) |> pivot_wider(names_from = test, values_from = max_change)
cat("\n== check: largest relative change of a prediction when the hidden violent deaths are changed ==\n"); print(as.data.frame(chk))
stopifnot(all(chk$`check: random`[chk$m %in% free] < 1e-6), all(chk$`check: shuffled` < 1e-6), all(chk$`check: random`[chk$m %in% with_total] > 1e-3))
pred <- filter(all, !grepl("check", test))
cat("\nregressions by outcome of the fit (blocks):\n")
print(as.data.frame(pred |> filter(m %in% c("B0", "B1")) |> distinct(country, ages, test, block, m, note) |> count(m, note)))
cat("hidden cells without violent deaths, not scored:", nrow(filter(pred, hom_obs == 0, m == "S", test != "common block")), "+", nrow(filter(pred, hom_obs == 0, m == "S", test == "common block")), "in the common block\n")
pred <- filter(pred, hom_obs > 0)
stopifnot(!anyNA(pred$hom_pred), all(count(pred, country, ages, test, block, unit, year)$n == length(m_order)))

o116 <- read_csv("output/tables/intl_out_of_sample_predictions.csv", show_col_types = FALSE, col_types = cols(unit = col_character())) |>
  mutate(m = sub(":.*", "", model)) |> filter(m != "SN") |> select(country, ages, test, block, unit, year, m, p116 = hom_pred)
j <- full_join(filter(pred, m %in% c("N", "S", "ST"), test != "common block"), o116, by = c("country", "ages", "test", "block", "unit", "year", "m"))
stopifnot(!anyNA(j$p116), !anyNA(j$hom_pred)); cat("largest relative difference with 116:", signif(max(abs(j$hom_pred / j$p116 - 1)), 2), "\n")
stopifnot(max(abs(j$hom_pred / j$p116 - 1)) < 1e-3)
write_csv(pred |> mutate(m = factor(m, m_order), hom_pred = signif(hom_pred, 5)) |> arrange(country, ages, test, block, m, unit, year), "output/tables/intl_three_methods_oos_predictions.csv")

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 3. errors and differences, resampling units ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# cells in rows, methods in columns
wide <- function(x) x |> mutate(e = 100 * abs(hom_pred / hom_obs - 1)) |> select(-hom_pred) |> pivot_wider(names_from = m, values_from = e)
cells <- list(unit_year = pred |> select(country, ages, test, block, unit, year, m, hom_obs, hom_pred) |> wide(),
              unit_total = pred |> summarise(hom_obs = sum(hom_obs), hom_pred = sum(hom_pred), .by = c(country, ages, test, block, unit, m)) |> wide())
err_of <- function(E, block) { # mean of the block medians, weighted by cells
  b <- split(seq_along(block), block); n <- lengths(b)
  colSums(do.call(rbind, lapply(b, function(i) matrixStats::colMedians(E[i, , drop = FALSE]))) * n) / sum(n)
}
pairs <- list(c("S", "N"), c("D", "N"), c("DN", "N"), c("D", "S"), c("DN", "S"), c("DN", "D"),
              c("B1", "ST"), c("DT", "ST"), c("DNT", "ST"), c("DT", "B1"), c("DNT", "B1"), c("B1", "B0"), c("ST", "B0"), c("ST", "S"))
p_lab <- sapply(pairs, paste, collapse = " - ")
boot_one <- function(z) {
  lv <- z$lv; g <- z$g
  E <- as.matrix(g[, m_order]); rows <- split(seq_len(nrow(g)), g$unit)
  dr <- t(vapply(seq_len(n_boot), function(b) { i <- unlist(rows[sample.int(length(rows), replace = TRUE)], use.names = FALSE); err_of(E[i, , drop = FALSE], g$block[i]) }, numeric(length(m_order))))
  # units where the first method of the pair has the smaller median error
  um <- do.call(rbind, lapply(rows, function(i) matrixStats::colMedians(E[i, , drop = FALSE]))); colnames(um) <- m_order; colnames(dr) <- m_order
  list(key = tibble(level = lv, country = g$country[1], ages = g$ages[1], test = g$test[1], units = length(rows), cells = nrow(g)),
                                   est = setNames(err_of(E, g$block), m_order), draws = dr,
                                   better = sapply(pairs, function(p) 100 * mean(um[, p[1]] < um[, p[2]])))
}
sets <- unlist(lapply(names(cells), function(lv) lapply(split(cells[[lv]], ~ country + ages + test, drop = TRUE), function(g) list(lv = lv, g = g))), recursive = FALSE)
cl <- parallel::makeCluster(n_proc)
parallel::clusterSetRNGStream(cl, 125)
parallel::clusterExport(cl, c("err_of", "pairs", "m_order", "n_boot"))
invisible(parallel::clusterEvalQ(cl, library(tibble)))
boot <- unname(parallel::clusterApply(cl, sets, boot_one)) # fixed order of the sets: the seed gives the same draws
parallel::stopCluster(cl)
say("resampling done")
q <- function(x) unname(quantile(x, c(0.025, 0.975)))
extra <- bind_rows(pred |> mutate(level = "unit_year"),
                   pred |> summarise(hom_obs = sum(hom_obs), hom_pred = sum(hom_pred), d = sum(d), .by = c(country, ages, test, block, unit, m)) |> mutate(level = "unit_total")) |>
  summarise(bias_log = mean(log(hom_pred / hom_obs)), at_floor_pct = 100 * mean(hom_pred <= 1), violent_share_pct = 100 * sum(hom_obs) / sum(d), .by = c(level, country, ages, test, m))
scores <- bind_rows(lapply(boot, function(b) { ci <- apply(b$draws, 2, q); bind_cols(b$key, tibble(m = m_order, information = ifelse(m_order %in% free, "no total", "national total"), error = b$est, lo95 = ci[1, ], hi95 = ci[2, ])) })) |>
  left_join(extra, by = c("level", "country", "ages", "test", "m"))
write_csv(scores |> mutate(across(where(is.double), \(x) signif(x, 4))), "output/tables/intl_three_methods_oos_scores.csv")

diff_row <- function(est, dr) { # est: named errors; dr: draws, or lists of them, one per country
  bind_rows(lapply(seq_along(pairs), function(i) {
    a <- pairs[[i]][1]; b <- pairs[[i]][2]
    d <- rowMeans(sapply(dr, function(x) x[, a] - x[, b])); r <- exp(rowMeans(sapply(dr, function(x) log(x[, a] / x[, b]))))
    tibble(comparison = p_lab[i], error_1 = mean(sapply(est, `[[`, a)), error_2 = mean(sapply(est, `[[`, b)),
           difference = error_1 - error_2, lo95 = q(d)[1], hi95 = q(d)[2],
           ratio = exp(mean(sapply(est, function(e) log(e[[a]] / e[[b]])))), ratio_lo95 = q(r)[1], ratio_hi95 = q(r)[2])
  })) |> mutate(verdict = case_when(hi95 < 0 ~ "first better", lo95 > 0 ~ "second better", TRUE ~ "not distinguishable"))
}
diffs <- bind_rows(lapply(boot, function(b) bind_cols(select(b$key, -cells), diff_row(list(b$est), list(b$draws)) |> mutate(units_first_better_pct = b$better))))
keys <- bind_rows(lapply(boot, `[[`, "key")) |> mutate(i = row_number())
pooled <- bind_rows(lapply(split(keys, ~ level + ages + test, drop = TRUE), function(k) if (nrow(k) > 1)
  bind_cols(tibble(level = k$level[1], country = "mean of countries", ages = k$ages[1], test = k$test[1], units = sum(k$units)),
            diff_row(lapply(boot[k$i], `[[`, "est"), lapply(boot[k$i], `[[`, "draws")))))
diffs <- bind_rows(diffs, pooled)
write_csv(diffs |> mutate(across(where(is.double), \(x) signif(x, 4))), "output/tables/intl_three_methods_oos_differences.csv")

t_order <- c("interior", "backcast", "forward", "common block")
for (lv in names(cells)) {
  cat("\n== median absolute error (%),", lv, "==\n")
  print(as.data.frame(scores |> filter(level == lv) |> transmute(test = factor(test, t_order), country, ages, share = round(violent_share_pct, 1), m, e = round(error, 1)) |>
                        pivot_wider(names_from = m, values_from = e) |> arrange(test, country, ages)), row.names = FALSE)
  cat("\n== differences in points [95 %],", lv, "==\n")
  print(as.data.frame(diffs |> filter(level == lv) |> transmute(test = factor(test, t_order), country, ages, comparison, v = sprintf("%.1f [%.1f, %.1f]%s", difference, lo95, hi95, ifelse(verdict == "not distinguishable", "", "*"))) |>
                        filter(comparison %in% c("S - N", "D - S", "DN - S", "D - N", "B1 - ST", "DT - ST", "DNT - ST", "B1 - B0", "ST - B0")) |>
                        pivot_wider(names_from = comparison, values_from = v) |> arrange(test, country, ages)), row.names = FALSE)
}

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 4. against the published figures ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
short <- function(x) mutate(x, m = sub(":.*", "", model))
rd <- function(f) read_csv(paste0("output/tables/", f), show_col_types = FALSE)
p88 <- rd("intl_holdout_2015_scores.csv")
published <- bind_rows(
  rd("intl_three_methods_scores.csv") |> filter(level == "test") |> short() |> transmute(level = "unit_year", country, ages, test, m, published = median_abs_error_pct),
  rd("intl_three_methods_scores_unit_totals.csv") |> short() |> transmute(level = "unit_total", country, ages, test, m, published = median_abs_error_pct_unit_total),
  p88 |> transmute(level = "unit_year", country, ages, test = "common block", m, published = err_block))
vs <- scores |> select(level, country, ages, test, information, m, out_of_sample = error, lo95, hi95) |> inner_join(published, by = c("level", "country", "ages", "test", "m")) |>
  mutate(change = out_of_sample - published)
stopifnot(nrow(vs) == nrow(filter(published, m %in% m_order)))
# best of each group, N and B0 aside (references); DNT did not exist
best <- vs |> filter(!m %in% c("N", "B0")) |> summarise(best_published = m[which.min(published)], best_out_of_sample = m[which.min(out_of_sample)], .by = c(level, country, ages, test, information))
vs <- left_join(vs, best, by = c("level", "country", "ages", "test", "information"))
write_csv(vs |> mutate(across(where(is.double), \(x) signif(x, 4))), "output/tables/intl_three_methods_oos_vs_published.csv")
cat("\n== published -> out of sample, error by unit and year (%) ==\n")
print(as.data.frame(vs |> filter(level == "unit_year") |> transmute(test = factor(test, t_order), country, ages, m, v = sprintf("%.0f>%.0f", published, out_of_sample)) |>
                      pivot_wider(names_from = m, values_from = v) |> arrange(test, country, ages)), row.names = FALSE)
cat("\n== groups where the best method changes ==\n")
print(as.data.frame(best |> filter(best_published != best_out_of_sample)), row.names = FALSE)

# the year 2015, as in 88
s15 <- pred |> filter(test == "common block") |>
  summarise(err_2015 = 100 * median(abs(hom_pred / hom_obs - 1)[year == 2015]), nat_2015 = 100 * (sum(hom_pred[year == 2015]) / sum(hom_obs[year == 2015]) - 1),
            r_log_2015 = cor(log(hom_pred[year == 2015]), log(hom_obs[year == 2015])), .by = c(country, ages, m)) |>
  left_join(p88 |> select(country, ages, m, err_2015_published = err_2015, nat_2015_published = nat_2015), by = c("country", "ages", "m"))
write_csv(s15 |> mutate(across(where(is.double), \(x) signif(x, 4))), "output/tables/intl_holdout_2015_oos_scores.csv")
cat("\n== 2015: error by unit and of the national total (%) ==\n")
print(as.data.frame(s15 |> filter(m %in% c("N", "S", "ST", "B1", "D", "DN")) |> mutate(across(where(is.double), \(x) round(x, 1)))), row.names = FALSE)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 5. figure: ratio of errors with its interval ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pais <- c(colombia = "Colombia", brazil = "Brasil", mexico = "México", ecuador = "Ecuador", us = "EE. UU.")
prueba <- c(interior = "años intermedios", backcast = "hacia atrás", forward = "hacia adelante", "common block" = "2011-2018")
comp <- c("S - N" = "Estados ocultos (S)\nfrente a sin pistas (N)", "D - S" = "Directo (D)\nfrente a estados ocultos (S)",
          "B1 - ST" = "Regresión (B1) frente a\nestados ocultos (ST), con total", "DNT - ST" = "Directo (DNT) frente a\nestados ocultos (ST), con total")
fd <- diffs |> filter(level == "unit_year", country %in% names(pais), comparison %in% names(comp)) |>
  mutate(fila = factor(paste0(pais[country], ", ", ifelse(ages == "all", "todas", "15-44")), rev(paste0(rep(pais, each = 2), c(", todas", ", 15-44")))),
         prueba = factor(prueba[test], prueba), comp = factor(comp[comparison], comp),
         gana = c("first better" = "menor error el primero", "second better" = "menor error el segundo", "not distinguishable" = "no se distinguen")[verdict])
fig <- ggplot(fd, aes(ratio, fila, colour = gana)) +
  geom_vline(xintercept = 1, colour = "grey55", linetype = "22") +
  geom_linerange(aes(xmin = ratio_lo95, xmax = ratio_hi95), linewidth = 0.6) + geom_point(size = 1.9) +
  scale_x_log10(breaks = c(0.25, 0.5, 1, 2, 5, 10, 50), labels = scales::label_number(drop0trailing = TRUE, decimal.mark = ",")) +
  scale_colour_manual(values = c("menor error el primero" = "#2a78d6", "no se distinguen" = "grey55", "menor error el segundo" = "#eb6834"), name = NULL) +
  facet_grid(prueba ~ comp, scales = "free", space = "free_y") +
  labs(title = "Qué método se equivoca menos, y con qué seguridad",
       subtitle = "Error mediano del primer método dividido por el del segundo, todo fuera de muestra. Menos de 1: el primero se equivoca menos.\nLínea: intervalo del 95 % remuestreando estados completos dentro de cada país. Escala logarítmica.",
       x = "razón de errores", y = NULL) +
  theme_minimal(base_size = 10) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), strip.text = element_text(face = "bold"), strip.text.y = element_text(angle = 0, hjust = 0))
ggsave("figures/09_international/intl_three_methods_oos_differences.png", fig, w = 12, h = 8.5, bg = "white", dpi = 160)
country_names <- pais # (inside mutate, pais is the new column)
# the year 2015 of the common block by unit, the figure of 88 out of sample
met <- c(N = "Sin pistas\n(interpolación)", S = "1. Estados ocultos\n(razón de sexos)", B1 = "2. Regresión simple\n(+ total nacional)", D = "3. Directo\n(estimador de España)")
f15 <- pred |> filter(test == "common block", ages == "all", year == 2015, m %in% names(met)) |>
  left_join(scores |> filter(level == "unit_year", test == "common block", ages == "all", m == "S") |> select(country, violent_share_pct), by = "country") |>
  mutate(pais = paste0(pais[country], "\n(", format(round(violent_share_pct, 1), decimal.mark = ",", trim = TRUE), " % violentas)"),
         pais = factor(pais, unique(pais[order(match(country, names(country_names)))])), metodo = factor(met[m], met))
lab <- f15 |> summarise(txt = paste0("error mediano ", round(100 * median(abs(hom_pred / hom_obs - 1))), " %"), .by = c(pais, metodo))
fig2 <- ggplot(f15, aes(hom_obs, hom_pred)) +
  geom_abline(slope = 1, intercept = 0, colour = "grey55", linetype = "22") +
  geom_point(aes(colour = metodo), size = 1.5, alpha = 0.8, show.legend = FALSE) +
  geom_text(data = lab, aes(x = 0, y = Inf, label = txt), hjust = -0.05, vjust = 1.4, size = 2.8, colour = "grey20", inherit.aes = FALSE) +
  scale_x_log10(labels = scales::label_number(big.mark = ".", decimal.mark = ",")) + scale_y_log10(labels = scales::label_number(big.mark = ".", decimal.mark = ",")) +
  scale_colour_manual(values = c("grey50", "#2a78d6", "#1baf7a", "#eb6834")) +
  facet_grid(pais ~ metodo, scales = "free") +
  labs(title = "¿Qué tan bien estima cada método las muertes violentas de un año que no vio? Estados o departamentos, 2015",
       subtitle = "Se ocultaron las muertes violentas de 2011-2018 en cada país y todo se estimó sin ellas; el punto es una unidad en 2015.\nSobre la línea punteada, la estimación es exacta. Todas las edades. Escalas logarítmicas.",
       x = "muertes violentas registradas en 2015", y = "muertes violentas estimadas") +
  theme_minimal(base_size = 10) +
  theme(panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), strip.text = element_text(face = "bold"), strip.text.y = element_text(angle = 0, hjust = 0))
ggsave("figures/09_international/intl_holdout_2015_oos.png", fig2, w = 13, h = 12, bg = "white", dpi = 160)
say("done")
