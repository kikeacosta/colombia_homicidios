# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 116. The hidden blocks of 72 fully out of sample: nothing of the violent
#      deaths of the hidden years enters the model
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# In 72 four things come from the hidden years: the three standard deviations
# (fitted with all the data), the share of men among the violent deaths, the
# starting state, and rho_t, the national non-violent sex ratio, computed with
# the national violent share of the hidden year. Here the violent deaths of the
# hidden years are erased first and everything is estimated again for each block
# (intl_validate_visible() of 70). Versions compared, in the same cells:
#   published       72: parameters of the fit with all the data
#   SN, ST          parameters from the visible years; rho_t still uses the
#                   national total of the hidden year (the case of a known total)
#   N, S            parameters from the visible years and, in S, rho_t estimated:
#                   nothing about the violence of the hidden years is used
# Colombia keeps its share of men at 0.90, an assumption of 65 and not a measure.
#
# Second part: the changes from one year to the next inside the blocks, not
# only the level.
#
# Third part, the most dynamic year of each country (90) in the same way.
#
# Fourth part, the raw material of 117: backcasts from other cuts. All the years up
# to the cut are hidden; cuts every five years from 10 hidden years on, while at
# least 12 years stay visible (S and SN, on the log and on the logit scale). In the
# US the last cut is 2002: from 2005 the sex of the victims is not known by state,
# and the share of men could not be measured in the visible years.
#
# inputs   data_inter/intl_datasets.rds (72), output/tables/intl_validation_predictions.csv (72)
#          output/tables/intl_dynamic_years_scores.csv (90)
# outputs  output/tables/intl_out_of_sample_parameters.csv
#          output/tables/intl_out_of_sample_predictions.csv  (the blocks of 72, log)
#          output/tables/intl_out_of_sample_scores.csv
#          output/tables/intl_out_of_sample_changes.csv
#          output/tables/intl_out_of_sample_dynamic_years.csv
#          data_inter/intl_out_of_sample_all.rds             (all blocks, cuts and scales, for 117)
# time     about 5 minutes with 6 processes
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressPackageStartupMessages(library(tidyverse))
source("code/70_intl_model_functions.R")
say <- function(...) cat(format(Sys.time(), "%H:%M:%S"), ..., "\n")
options(width = 200)

io <- readRDS("data_inter/intl_datasets.rds")
cfg <- io$cfg
dats <- lapply(io$datasets, function(ds) list(country = ds$country, ages = ds$ages, pi_all = ds$md$pi_m,
                                              dat = select(ds$md$md, country, unit, unit_label, year, d, dm, df, h, hm, hf)))

# the vectorised likelihood against the unit-by-unit filter
for (nm in names(dats)) {
  m <- io$datasets[[nm]]$md; x0 <- c(log(sum(m$md$h) / sum(m$md$d)), 0); p <- c(0.13, 0.015, 0.01)
  stopifnot(abs(intl_run(m$md, p, m$pi_m) - intl_ll(intl_ll_prepare(m$md), p, m$pi_m, x0)) < 1e-5)
}

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 1. fits, one job per data set, block and scale ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
jobs <- list()
for (nm in names(dats)) {
  cc <- dats[[nm]]$country; yrs <- sort(unique(dats[[nm]]$dat$year))
  bl <- c(cfg[[cc]]$blocks, cfg[[cc]]$back, cfg[[cc]]$forward)
  test <- c(rep("interior", length(cfg[[cc]]$blocks)), "backcast", rep("forward", length(cfg[[cc]]$forward)))
  cuts <- seq(min(yrs) + 9, max(yrs) - 12, by = 5)
  cuts <- setdiff(cuts, max(cfg[[cc]]$back[[1]]))
  cuts <- cuts[cuts < max(dats[[nm]]$dat$year[!is.na(dats[[nm]]$dat$hm)])]
  extra <- setNames(lapply(cuts, function(k) min(yrs):k), paste0(min(yrs), "-", cuts))
  for (i in seq_along(bl)) for (lk in c("log", "logit"))
    jobs[[length(jobs) + 1]] <- list(nm = nm, block = bl[i], test = test[i], link = lk, variants = c(if (lk == "log") "N", "S", "SN"))
  for (i in seq_along(extra)) for (lk in c("log", "logit"))
    jobs[[length(jobs) + 1]] <- list(nm = nm, block = extra[i], test = "other cut", link = lk, variants = c("S", "SN"))
}
# the blocks of 90, deaths of all ages
dynamic <- list(colombia = c(1991, 1986, 1996), mexico = c(2011, 2006, 2016), brazil = c(2014, 2009, 2019), us = c(1991, 1986, 1996), ecuador = c(2023, 2018, 2024))
for (cc in names(dynamic)) { y <- dynamic[[cc]]
  jobs[[length(jobs) + 1]] <- list(nm = paste(cc, "all"), block = setNames(list(y[2]:y[3]), paste(y[2], y[3], sep = "-")), test = "dynamic year", link = "log", variants = c("N", "S", "SN")) }
jobs <- jobs[order(-sapply(jobs, function(j) nrow(dats[[j$nm]]$dat) * length(j$variants)))]
say(length(jobs), "jobs")
run_job <- function(j) {
  ds <- dats[[j$nm]]
  r <- intl_validate_visible(ds$dat, j$block, pi_m = if (ds$country == "colombia") 0.90, link = j$link, variants = j$variants)
  lapply(r, function(x) dplyr::mutate(x, country = ds$country, ages = ds$ages, test = j$test, .before = 1))
}
cl <- parallel::makeCluster(6)
parallel::clusterExport(cl, c("dats", "run_job"))
invisible(parallel::clusterEvalQ(cl, { suppressPackageStartupMessages(library(dplyr)); source("code/70_intl_model_functions.R") }))
res <- parallel::parLapplyLB(cl, jobs, function(j) run_job(j), chunk.size = 1)
parallel::stopCluster(cl)
pred <- bind_rows(lapply(res, `[[`, "pred")); pars <- bind_rows(lapply(res, `[[`, "pars"))
say("fits done | not converged:", sum(pars$convergence != 0))
saveRDS(list(pred = pred, pars = pars), "data_inter/intl_out_of_sample_all.rds")
write_csv(pars |> mutate(across(where(is.double), \(x) signif(x, 6))) |> arrange(country, ages, link, test, block, model), "output/tables/intl_out_of_sample_parameters.csv")

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 2. error and coverage of the level, before and after ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
main <- filter(pred, !test %in% c("other cut", "dynamic year"), link == "log")
cat("cells with no violent death, left out of the scores as in 72:", nrow(filter(main, is.na(truth), model == "S: sex ratio")), "\n")
main <- filter(main, !is.na(truth))
write_csv(main |> select(-family, -link, -truth, -eta, -q_obs, -q_pred, -y_change, -q_change) |> mutate(across(where(is.double), \(x) signif(x, 5))) |> arrange(country, ages, block, model, unit, year),
          "output/tables/intl_out_of_sample_predictions.csv")
old <- read_csv("output/tables/intl_validation_predictions.csv", show_col_types = FALSE, col_types = cols(unit = col_character())) |>
  filter(family == "state-space")
both <- bind_rows(mutate(old, version = "published"), mutate(main, version = "visible years only"))
stopifnot(all(count(both, country, ages, block, unit, year, version, model) |> pull(n) == 1),
          nrow(anti_join(filter(main, model == "S: sex ratio"), old, by = c("country", "ages", "block", "unit", "year"))) == 0,
          nrow(filter(main, model == "S: sex ratio")) == nrow(filter(old, model == "S: sex ratio")))
sc <- function(by) both |>
  summarise(n = n(), median_abs_error_pct = 100 * median(abs(hom_pred / hom_obs - 1)), rmse_log = sqrt(mean(log(hom_pred / hom_obs)^2)),
            bias_log = mean(log(hom_pred / hom_obs)), coverage90 = if (all(is.na(covered90))) NA else mean(covered90),
            coverage90_pred = if (all(is.na(covered90_pred))) NA else mean(covered90_pred), .by = all_of(by))
scores <- bind_rows(sc(c("country", "ages", "test", "version", "model")) |> mutate(block = "all"), sc(c("country", "ages", "test", "block", "version", "model")))
write_csv(scores |> mutate(across(where(is.double), \(x) signif(x, 4))), "output/tables/intl_out_of_sample_scores.csv")
show <- scores |> filter(block == "all") |> mutate(v = paste(ifelse(version == "published", "pub", "vis"), sub(":.*", "", model), sep = "_")) |> arrange(test, country, ages)
cat("\n== median absolute error (%) ==\n")
print(as.data.frame(show |> transmute(test, country, ages, n, v, e = round(median_abs_error_pct, 1)) |> pivot_wider(names_from = v, values_from = e)), row.names = FALSE)
cat("\n== coverage of the 90 % interval (%), rule of 72 ==\n")
print(as.data.frame(show |> filter(!grepl("ST", v)) |> transmute(test, country, ages, v, e = round(100 * coverage90)) |> pivot_wider(names_from = v, values_from = e)), row.names = FALSE)
cat("\n== coverage with the noise of the count taken from the prediction (%) ==\n")
print(as.data.frame(show |> filter(!grepl("ST|pub", v)) |> transmute(test, country, ages, v, e = round(100 * coverage90_pred)) |> pivot_wider(names_from = v, values_from = e)), row.names = FALSE)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 3. changes from one year to the next ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# change of the log share of violent deaths between two consecutive hidden years.
#   correlation     observed against predicted
#   slope           of the observed on the predicted: 1 = the predicted changes
#                   have the right size on average, < 1 = too large
#   sd_ratio        sd of the predicted / sd of the observed (< 1 = too smooth)
#   direction       share of changes with the right sign, among those larger than
#                   what the noise of the counts gives in 90 % of cases
#   error, error0   median absolute error of the predicted change and of "no
#                   change" (percentage points of growth, 100 * log)
#   coverage        of the 90 % interval of the change
ch <- main |> filter(!is.na(y_change), !is.na(d_change)) |> mutate(real = abs(y_change) > intl_z90 * sqrt(q_change))
changes <- ch |>
  summarise(n = n(), correlation = cor(y_change, d_change), slope = cov(y_change, d_change) / var(d_change), sd_ratio = sd(d_change) / sd(y_change),
            n_real = sum(real), direction = mean(sign(y_change[real]) == sign(d_change[real])),
            error = 100 * median(abs(y_change - d_change)), error0 = 100 * median(abs(y_change)),
            coverage90 = if (all(is.na(sd_change))) NA else mean(abs(y_change - d_change) <= intl_z90 * sqrt(sd_change^2 + 2 * intl_s_e^2 + q_change)),
            .by = c(country, ages, test, model)) |> arrange(test, country, ages, model)
write_csv(changes |> mutate(across(where(is.double), \(x) signif(x, 4))), "output/tables/intl_out_of_sample_changes.csv")
cat("\n== changes from one year to the next ==\n")
print(as.data.frame(changes |> mutate(model = sub(":.*", "", model), across(where(is.double), \(x) round(x, 2)))), row.names = FALSE)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 4. the most dynamic year of each country ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
dyn <- pred |> filter(test == "dynamic year", year == sapply(country, function(x) dynamic[[x]][1]), !is.na(truth)) |>
  summarise(units = n(), error = 100 * median(abs(hom_pred / hom_obs - 1)), national = 100 * (sum(hom_pred) / sum(hom_obs) - 1), coverage90 = mean(covered90), .by = c(country, year, model)) |>
  mutate(m = sub(":.*", "", model)) |>
  left_join(read_csv("output/tables/intl_dynamic_years_scores.csv", show_col_types = FALSE) |> select(country, m, error_published = err, national_published = nat), by = c("country", "m"))
write_csv(dyn |> mutate(across(where(is.double), \(x) signif(x, 4))), "output/tables/intl_out_of_sample_dynamic_years.csv")
cat("\n== most dynamic year: median error by unit and error of the national total (%) ==\n")
print(as.data.frame(dyn |> select(-m) |> mutate(across(where(is.double), \(x) round(x, 2)))), row.names = FALSE)
say("done")
