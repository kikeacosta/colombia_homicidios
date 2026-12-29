# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 123. Wider intervals for the departmental model (65): test of the correction
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# TEST. Reads the tables written by 65 and fits nothing: the estimates do not
# change, only their limits. 65 does not use this yet; the change it needs is
# at the end of this header.
#
# question   which years need the correction of 117 (variance + b^2 k, b = 0.104
#            on the logit scale) and is that b right for this model?
# rules      none      the intervals of 65 as they are
#            outside   intl_widen(between = FALSE): only years without a count
#                      on one side (1915 to the first count of the unit)
#            all       intl_widen(between = TRUE): every unit-year without a count
# distance   k = 1 / (1 / kb + 1 / ka), kb and ka the years to the nearest known
#            year of the SAME unit before and after. known: a count of registered
#            homicides of the whole unit (anuario not read as a gross error, or
#            EEVV). not known, although the model uses them: the Policia (its
#            bias moves), a national total (WHO, T, ST) and a part of the unit
#            (Bogota alone)
# blocks     all the hidden blocks have known years on both sides, so "outside"
#            cannot be tested here. the real gaps (1932-35, 1937, 1941-45, 1950,
#            1966-78) are before 1980: the blocks that say something about them
#            are 1946-1953, 1954-1965 and 1979-1984. 1985-97 and 1998-2010 are
#            shown to see what the rule would do if those years were ever missing
# b          117 calibrated it with five countries, Colombia 1979-2019 among
#            them (0.108 without Colombia). here it is estimated again with the
#            blocks of 65 before 1985, leaving one block out each time
# coverage   as in 65: the noise of the observed count is added to the variance.
#            its 90 % range comes from resampling whole units, whose errors are
#            correlated in time; it does not cover errors shared by the units
#
# inputs     output/tables/homicide_backcast_{dept_1915-2019,age_validation_predictions,
#            validation_predictions,age_parameters,age_refit_parameters}.csv (65)
# outputs    output/tables/backcast_interval_test_coverage.csv     before and after
#            output/tables/backcast_interval_test_b.csv            other values of b
#            output/tables/backcast_interval_test_application.csv  1915-2019, limits
#                                                                  before and after
# time       about half a minute
#
# limits     - 1946-1948 are still badly covered: without the homicides of the
#              block the model puts the rise of La Violencia too early and
#              gives 1.5 to 2 times the homicides registered (geometric mean).
#              a wider interval does not correct a bias
#            - 1915-22: no block tests it. the evidence is the backcast of
#              Colombia 1979-1993 in 117 (72 % to 92 %, b without Colombia)
#            - the national total is not known in every gap (1915-22, 1932-35,
#              1937, 1941-45, 1950): rho_t is then interpolated, or constant at
#              the start, and its uncertainty is not in the sd of 65
#            - the limits are of each unit-year. they cannot be added up to
#              national limits: the errors of the units are correlated
#
# the change in 65 ------
# one place, run_model(): everything that writes an interval gets its sd from it.
#   1. after source("code/00_setup.R"):
#        source("code/70_intl_model_functions.R")
#   2. in run_model(), add to the tibble it returns with smooth = TRUE:
#        |>
#          mutate(known = !is.na(dat$y_e) | (!is.na(dat$y_a) & coalesce(p_outlier, 0) <= 0.5), sd_eta_model = sd_eta) |>
#          mutate(intl_distance(year, year[known]), .by = unit) |>
#          mutate(k_count = 1 / (1 / kb + 1 / ka),
#                 sd_eta = intl_widen(sd_eta, kb, ka, link = link, national = "known", between = TRUE))
#   3. in the first clusterExport(), next to "run_model": "intl_distance",
#      "intl_widen", "intl_widen_forms", "intl_widen_par"
#   4. homicide_backcast_dept_1915-2019.csv: sd_log_share is now the corrected
#      sd; add sd_log_share_model = sd_eta_model and years_to_count = k_count
# run this test with the tables of 65 BEFORE the change: with it the intervals
# would be widened twice, so the script stops if it finds sd_log_share_model
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressPackageStartupMessages(library(tidyverse))
source("code/70_intl_model_functions.R")
options(width = 200)
rd <- function(f) read_csv(paste0("output/tables/", f), show_col_types = FALSE)
show <- function(x, d = 0) print(as.data.frame(mutate(x, across(where(is.double) & !any_of(c("year", "b")), ~ round(.x, d)))), row.names = FALSE)
b70 <- with(intl_widen_par, b[link == "logit" & national == "known"])

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 1. known years and distances ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
est <- rd("homicide_backcast_dept_1915-2019.csv")
if ("sd_log_share_model" %in% names(est)) stop("the tables of 65 already have the wider intervals")
est <- est |>
  mutate(known = grepl("E", sources) | (grepl("A", sources) & coalesce(anuario_gross_error_prob, 0) <= 0.5))
known <- est |> filter(known) |> summarise(years = list(year), .by = unit) |> deframe()
# distances of a unit when the years `hidden` have no count
dist_of <- function(u, year, hidden = NULL) mutate(intl_distance(year, setdiff(known[[u]], hidden)), unit = u, year = year)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 2. hidden blocks: predictions with their observation noise ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
s_a <- rd("homicide_backcast_age_parameters.csv") |> filter(term == "s_a") |> select(model, s_a = estimate)
s_a_refit <- rd("homicide_backcast_age_refit_parameters.csv") |> filter(term == "s_a") |> select(block, model, s_a_refit = estimate)
# section 5b of 65: what the model knows of the block (national = known, hidden, refit)
p1 <- rd("homicide_backcast_age_validation_predictions.csv") |>
  filter(model == "SYC" | inputs == "N", !gross_error) |> # N exists only without ages
  left_join(s_a, by = "model") |> left_join(s_a_refit, by = c("block", "model")) |>
  transmute(block, inputs, national, unit, year, deaths_reg, hom_obs, err = err_log, sd = sd_log_share, covered90,
            s_a = ifelse(national == "refit", s_a_refit, s_a))
# section 4 of 65: the variants that 5b does not have
p2 <- rd("homicide_backcast_validation_predictions.csv") |>
  mutate(inputs = sub(":.*", "", variant)) |> filter(inputs %in% c("P", "T", "ST")) |>
  transmute(block, inputs, national = "known", unit, year, deaths_reg, hom_obs, err = qlogis(hom_pred / deaths_reg) - qlogis(hom_obs / deaths_reg),
            sd = sd_log_share, covered90, s_a = s_a$s_a[s_a$model == "SYC"])
p <- bind_rows(p1, p2) |>
  mutate(y0 = as.integer(substr(block, 1, 4)), y1 = as.integer(substr(block, 6, 9)),
         noise = ifelse(y1 <= 1965, s_a, intl_s_e)^2 + 1 / hom_obs + 1 / (deaths_reg - hom_obs))
dst <- p |> distinct(block, y0, y1, unit) |> pmap_dfr(function(block, y0, y1, unit) mutate(dist_of(unit, y0:y1, y0:y1), block = block))
p <- p |> left_join(dst, by = c("block", "unit", "year")) |> mutate(k = 1 / (1 / kb + 1 / ka))
half <- function(sd, noise) intl_z90 * sqrt(sd^2 + noise)
stopifnot("the coverage of 65 is not reproduced" = all((abs(p$err) <= half(p$sd, p$noise)) == p$covered90),
          "a hidden block without known years on one side" = all(is.finite(p$kb) & is.finite(p$ka)))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 3. coverage and width with the three rules ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rules <- c("none", "outside", "all")
widen <- function(z, rule, b = b70) if (rule == "none") z$sd else
  intl_widen(z$sd, z$kb, z$ka, form = "add_rw", b = b, between = rule == "all")
long <- map_dfr(rules, \(r) p |> mutate(rule = r, sd1 = widen(p, r)))
set.seed(123)
boot <- function(ok, unit) { a <- split(ok, unit); quantile(replicate(1000, mean(unlist(sample(a, replace = TRUE)))), c(0.05, 0.95), names = FALSE) }
cov <- long |>
  mutate(h = half(sd1, noise), ok = abs(err) <= h, score = 2 * h + 20 * pmax(abs(err) - h, 0)) |>
  summarise(n = n(), units = n_distinct(unit), k = mean(k), bias_log = mean(err), rmse_log = sqrt(mean(err^2)), coverage = 100 * mean(ok), ci = list(100 * boot(ok, unit)),
            width = median(exp(2 * intl_z90 * sd1)), # upper over lower limit (odds), as in 115
            score = mean(score), .by = c(block, inputs, national, rule)) |>
  mutate(lo90 = map_dbl(ci, 1), hi90 = map_dbl(ci, 2), .keep = "unused", .after = coverage)
tab <- cov |> pivot_wider(names_from = rule, values_from = c(coverage, lo90, hi90, width, score)) |>
  arrange(block, match(inputs, c("N", "S", "P", "SP", "T", "ST")), match(national, c("known", "hidden", "refit")))
stopifnot(all(tab$coverage_none == tab$coverage_outside)) # nothing outside the counts in these blocks
write_csv(tab |> mutate(across(where(is.double), ~ signif(.x, 5))), "output/tables/backcast_interval_test_coverage.csv")
cat("\n== coverage of the 90 % interval (%) and its width (upper over lower limit). `outside` changes nothing in these blocks ==\n")
show(tab |> transmute(block, inputs, national, n, k = sprintf("%.1f", k), bias = sprintf("%+.2f", bias_log), before = coverage_none, after = coverage_all,
                      range_after = sprintf("%.0f-%.0f", lo90_all, hi90_all), width_before = sprintf("%.2f", width_none), width_after = sprintf("%.2f", width_all),
                      score_before = sprintf("%.2f", score_none), score_after = sprintf("%.2f", score_all)))

# where the correction is not enough: the years of 1946-1953
cat("\n== 1946-1953, sex ratio, parameters estimated without the block: by year ==\n")
show(long |> filter(block == "1946-1953", inputs == "S", national == "refit", rule != "outside") |> mutate(ok = abs(err) <= half(sd1, noise)) |>
       summarise(n = n(), bias = mean(err), rmse = sqrt(mean(err^2)), coverage = 100 * mean(ok), .by = c(year, rule)) |>
       pivot_wider(names_from = rule, values_from = coverage) |> arrange(year), 2)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 4. is b = 0.104 right for this model? ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
early <- c("1946-1953", "1954-1965", "1979-1984")
q <- p |> filter(block %in% early, inputs == "S", national == "refit")
score_b <- function(z, b) { h <- half(sqrt(z$sd^2 + b^2 * z$k), z$noise); mean(tapply(2 * h + 20 * pmax(abs(z$err) - h, 0), z$block, mean)) } # each block weighs the same
fit_b <- function(z) optimize(\(b) score_b(z, b), c(0, 1), tol = 1e-4)$minimum
cover_b <- function(z, b) 100 * mean(abs(z$err) <= half(sqrt(z$sd^2 + b^2 * z$k), z$noise))
own <- map_dfr(early, \(bl) { b <- fit_b(filter(q, block != bl)); te <- filter(q, block == bl)
  tibble(left_out = bl, b_other_blocks = b, coverage_other_blocks = cover_b(te, b), coverage_b70 = cover_b(te, b70)) })
cat("\n== b estimated with the other early blocks (sex ratio, refit) and coverage in the one left out; b of the three blocks:", round(fit_b(q), 3), "==\n")
show(own, 3)
grid <- expand_grid(b = c(0, 0.05, b70, 0.15, 0.2, 0.25, 0.3), distinct(p, block, inputs, national)) |>
  pmap_dfr(function(b, block, inputs, national) { z <- p[p$block == block & p$inputs == inputs & p$national == national, ]
    tibble(block, inputs, national, b, coverage = cover_b(z, b), score = score_b(z, b), width = median(exp(2 * intl_z90 * sqrt(z$sd^2 + b^2 * z$k)))) })
write_csv(grid |> mutate(across(where(is.double), ~ signif(.x, 5))), "output/tables/backcast_interval_test_b.csv")
cat("\n== coverage (%) by b, sex ratio (S) and sex ratio + Policia (SP), refit ==\n")
show(grid |> filter(national == "refit", inputs %in% c("S", "SP")) |> select(-score, -width) |> pivot_wider(names_from = b, values_from = coverage))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 5. the rule in the estimates of 1915-2019 ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
app <- est |>
  left_join(map_dfr(names(known), \(u) dist_of(u, 1915:2019)), by = c("unit", "year")) |>
  mutate(k = ifelse(known, 0, 1 / (1 / kb + 1 / ka)), eta = qlogis(share_est),
         sd_new = intl_widen(sd_log_share, kb, ka, link = "logit", national = "known", between = TRUE),
         lo_check = plogis(eta - intl_z90 * sd_log_share) * deaths_adj,
         lo_new = plogis(eta - intl_z90 * sd_new) * deaths_adj, hi_new = plogis(eta + intl_z90 * sd_new) * deaths_adj)
stopifnot("the limits of 65 are not reproduced" = max(abs(app$lo_check / app$hom_lo90 - 1)) < 1e-6,
          "a known year changed" = all(app$sd_new[app$known] == app$sd_log_share[app$known]),
          "a year without a count did not change" = all(app$sd_new[!app$known] > app$sd_log_share[!app$known]),
          "the estimate is outside its limits" = all(app$lo_new < app$hom_est & app$hi_new > app$hom_est))
write_csv(app |> transmute(unit, year, sources, known, years_before = kb, years_after = ka, years_to_count = k, hom_est, hom_lo90, hom_hi90,
                           hom_lo90_new = lo_new, hom_hi90_new = hi_new, sd_log_share, sd_log_share_new = sd_new) |>
            mutate(across(where(is.double) & !year, ~ signif(.x, 6))), "output/tables/backcast_interval_test_application.csv")
cat("\n== unit-years without a count, by period: sd and limits for an estimate of 100 homicides, before and after ==\n")
show(app |> filter(!known) |>
       mutate(period = cut(year, c(1914, 1922, 1931, 1935, 1940, 1945, 1949, 1950, 1965, 1978, 2019),
                           c("1915-22", "1923-31", "1932-35", "1936-40", "1941-45", "1946-49", "1950", "1951-65", "1966-78", "1979-2019"))) |>
       summarise(unit_years = n(), one_side = sum(!is.finite(kb)), k_max = max(k), sd_before = mean(sd_log_share), sd_after = mean(sd_new), .by = period) |>
       mutate(before = sprintf("%.0f-%.0f", 100 * exp(-intl_z90 * sd_before), 100 * exp(intl_z90 * sd_before)),
              after = sprintf("%.0f-%.0f", 100 * exp(-intl_z90 * sd_after), 100 * exp(intl_z90 * sd_after))), 2)
