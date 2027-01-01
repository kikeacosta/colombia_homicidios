# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 151. Violence and an epidemic at the same time: Colombia 2020-2021
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# COVID-19 killed more men than women, so a method that reads violence from the
# sex ratio of the deaths may take it for violence. The violent deaths of 2020-2021
# are hidden and estimated in two situations:
#   between   the years after are known too (two years in Colombia)
#   ahead     nothing is known after 2019
# and the same is done with pairs of ordinary years (the reference), with the data
# cut at the same distance. Everything out of sample (116).
# methods   N, S, D, DN, ST, B1 as in 125 (sex ratio of all ages); A and AT as in
#           147 (ages 15-44); Y and YT the same from the ages 15-29, where COVID
#           weighs less; Sx, Ax, Dx: S, A and D without the deaths coded as COVID (U07,
#           U10, U12), which needs the causes: it says how much of the error is COVID
# countries Colombia 1979-2023 (15 units of 65). Mexico and Ecuador 1990-2024 with
#           what 72 has (no ages 15-29, no COVID codes)
# checks    the panel of 1979-2019 is that of 72 and 114; the estimates without
#           national total do not move when the hidden violent deaths are random
#
# inputs   data_inter/micro_1979_2023.rds (01), data_inter/intl_datasets.rds (72),
#          output/tables/deaths_15_44_unit_year_1923-2019.csv, homicide_victims_unit_1979-2019.csv (114)
# outputs  output/tables/covid_colombia_{sex_ratio,predictions,scores}.csv
#          figures/09_international/covid_colombia_errors.png
#          output/tables/covid_colombia_differences.csv (units resampled, 95 %)
# time     4 to 7 minutes with 7 processes. "reuse" starts from the saved predictions
#          (data_inter/covid_colombia_fits.rds) and takes a few seconds
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressPackageStartupMessages(library(tidyverse)); options(width = 220)
source("code/70_intl_model_functions.R")
t0 <- Sys.time(); say <- function(...) cat(sprintf("[%3.0f s]", as.numeric(difftime(Sys.time(), t0, units = "secs"))), ..., "\n")
take <- function(file, names) { for (e in parse(file, encoding = "UTF-8")) if (is.call(e) && identical(e[[1]], as.name("<-")) && any(all.vars(e[[2]])[1] %in% names)) eval(e, globalenv()); stopifnot(all(sapply(names, exists))) }
take("code/114_deaths_15_44_unit_panel.R", "cod_unit")
take("code/125_intl_three_methods_out_of_sample.R", c("direct_visible", "simple_visible"))
take("code/147_intl_from_ages_15_44.R", c("io", "v", "get_d", "ccs", "dall", "d15", "window", "ratio_drift", "run_job"))
run_147 <- run_job
sg <- function(x) mutate(x, across(where(is.double), ~ signif(.x, 5))); show <- function(x, k = 0) print(as.data.frame(x |> mutate(across(where(is.double), ~ round(.x, k)))), row.names = FALSE)

fits <- "data_inter/covid_colombia_fits.rds"
if ("reuse" %in% commandArgs(trailingOnly = TRUE)) all <- readRDS(fits) else {
# ---- 1. panel of Colombia, 1979-2023 ----
mic <- readRDS("data_inter/micro_1979_2023.rds") |> as_tibble() |> filter(sexo %in% c("m", "f")) |>
  transmute(unit = coalesce(unname(cod_unit[sprintf("%02d", as.integer(cod_dpto))]), "territorios"), year = ano, m = sexo == "m", age = edad,
            viol = causa %in% c("homicidio", "legal", "violnt_sin_det"), covid = grepl("^U(07|10|12)", ucod))
pan <- function(z) z |> summarise(d = n(), dm = sum(m), df = d - dm, h = sum(viol), hm = sum(viol & m), hf = h - hm, .by = c(unit, year))
lb <- distinct(dall$colombia, unit, unit_label)
ok <- bind_rows(distinct(dall$colombia, unit, year), expand_grid(unit = lb$unit, year = 2020:2023)) # without the partial years of 72
fin <- function(z) pan(z) |> inner_join(ok, by = c("unit", "year")) |> left_join(lb, by = "unit") |> mutate(country = "colombia") |> select(all_of(v)) |> arrange(unit, year)
in_y <- function(z, to) filter(z, !is.na(age), age >= 15, age <= to)
P <- list(all = fin(mic), y44 = fin(in_y(mic, 40)), y29 = fin(in_y(mic, 25)),
          all_x = fin(filter(mic, !covid)), y44_x = fin(in_y(filter(mic, !covid), 40)))
for (k in c("all", "y44")) { o <- inner_join(P[[k]], if (k == "all") dall$colombia else d15$colombia, by = c("unit", "year"))
  cat(k, "against 72 and 114:", nrow(o), "unit-years, largest relative difference in deaths", signif(max(abs(o$d.x / o$d.y - 1)), 2), "| men", signif(max(abs(o$dm.x / o$dm.y - 1)), 2), "| violent", signif(max(abs(o$h.x / pmax(o$h.y, 1) - 1)), 2), "\n")
  stopifnot(nrow(o) == nrow(dall$colombia), max(abs(o$d.x / o$d.y - 1)) < 0.01, abs(sum(o$h.x) / sum(o$h.y) - 1) < 0.002) }

nat <- bind_rows(lapply(c(all = 999, `15-44` = 40, `15-29` = 25), function(to) (if (to == 999) mic else in_y(mic, to)) |> filter(year >= 2010) |>
  summarise(deaths = n(), violent = sum(viol), covid_deaths = sum(covid), sex_ratio = sum(m) / sum(!m), sex_ratio_nonviolent = sum(m & !viol) / sum(!m & !viol),
            sex_ratio_covid = sum(m & covid) / sum(!m & covid), sex_ratio_nonviolent_no_covid = sum(m & !viol & !covid) / sum(!m & !viol & !covid), .by = year)), .id = "ages") |> arrange(ages, year)
write_csv(sg(nat), "output/tables/covid_colombia_sex_ratio.csv"); show(filter(nat, year >= 2017), 3)

# ---- 2. jobs ----
run_one <- function(j) {
  p <- j$p; h <- j$block[[1]]; a <- p$all; tot <- summarise(a, h = sum(h), .by = year); col <- j$cc == "colombia"
  hide <- function(x) { x[x$year %in% h, c("h", "hm", "hf")] <- NA; x }
  ss <- function(z, vs) intl_validate_visible(z, j$block, pi_m = if (col) 0.90, variants = vs)$pred |> transmute(unit, year, m = sub(":.*", "", model), pred = hom_pred, sd = sd_eta)
  aa <- function(z, y, nm) run_147(list(cc = j$cc, block = j$block, a = z, y = y, test = j$test)) |> transmute(unit, year, m = nm, pred = A, sd)
  dd <- function(z) direct_visible(hide(z), tot, if (col) 0.90) |> transmute(unit, year, m, pred = hom_pred)
  out <- bind_rows(ss(a, c("N", "S")), aa(a, p$y44, "A"), dd(a) |> filter(m %in% c("D", "DN")), simple_visible(hide(a), tot) |> filter(m == "B1") |> transmute(unit, year, m, pred = hom_pred),
                   if (!is.null(p$y29)) aa(a, p$y29, "Y"),
                   if (!is.null(p$all_x)) bind_rows(ss(p$all_x, "S") |> mutate(m = "Sx"), aa(p$all_x, p$y44_x, "Ax"), dd(p$all_x) |> filter(m == "D") |> mutate(m = "Dx")))
  rs <- out |> filter(m %in% c("S", "A", "Y")) |> mutate(pred = pred * tot$h[match(year, tot$year)] / sum(pred), sd = NA, m = paste0(m, "T"), .by = c(m, year))
  bind_rows(out, rs) |> left_join(select(a, unit, unit_label, year, d, hom_obs = h), by = c("unit", "year")) |>
    mutate(country = j$cc, test = j$test, situation = j$sit, block = names(j$block), .before = 1)
}
sets <- list(colombia = P, mexico = list(all = dall$mexico, y44 = d15$mexico), ecuador = list(all = dall$ecuador, y44 = d15$ecuador))
jobs <- list()
for (cc in names(sets)) { p <- sets[[cc]]; last <- max(p$all$year); after <- last - 2021
  for (y in c(2020, seq(2016, 2004, by = -2))) for (sit in c("between", "ahead")) { # the reference never uses a year of COVID
    end <- if (sit == "between") y + 1 + after else y + 1; if (y < 2020 && end > 2019) next
    jobs[[length(jobs) + 1]] <- list(cc = cc, p = lapply(p[if (y < 2020) setdiff(names(p), c("all_x", "y44_x")) else names(p)], filter, year <= end), block = setNames(list(y:(y + 1)), paste(y, y + 1, sep = "-")), sit = sit, test = if (y == 2020) "covid" else "reference") } }
set.seed(151); ck <- jobs[[1]]; ck$test <- "check"
ck$p <- lapply(ck$p, function(x) { i <- x$year %in% ck$block[[1]]; x$h[i] <- rbinom(sum(i), x$d[i], 0.3); x$hm[i] <- rbinom(sum(i), x$h[i], 0.7); x$hf[i] <- x$h[i] - x$hm[i]; x }); jobs <- c(jobs, list(ck))
say(length(jobs), "jobs")
cl <- parallel::makeCluster(7); parallel::clusterExport(cl, c("window", "ratio_drift", "run_147", "run_one", "direct_visible", "simple_visible"))
invisible(parallel::clusterEvalQ(cl, { suppressPackageStartupMessages({ library(dplyr); library(tidyr) }); source("code/70_intl_model_functions.R") }))
all <- bind_rows(parallel::parLapplyLB(cl, jobs, function(j) run_one(j), chunk.size = 1)); parallel::stopCluster(cl); say("fits ready")
free <- c("N", "S", "A", "Y", "D", "DN", "Sx", "Ax", "Dx"); ky <- c("country", "situation", "block", "unit", "year", "m")
z <- inner_join(filter(all, test == "check", m %in% free) |> select(all_of(ky), x = pred), filter(all, test == "covid") |> select(all_of(ky), pred), by = ky)
cat("check of leaks, largest change:", signif(max(abs(z$x / z$pred - 1)), 2), "in", nrow(z), "cells\n"); stopifnot(nrow(z) == 15 * 2 * length(free), max(abs(z$x / z$pred - 1)) < 1e-6)
all <- filter(all, test != "check", hom_obs > 0); stopifnot(!anyNA(all$pred))
saveRDS(all, fits)
}
write_csv(sg(all), "output/tables/covid_colombia_predictions.csv")

# ---- 3. errors ----
sc <- all |> mutate(in90 = abs(log(hom_obs / pred)) <= intl_z90 * sqrt(sd^2 + intl_s_e^2 + 1 / pred)) |>
  summarise(error = 100 * median(abs(pred / hom_obs - 1)), national = 100 * (sum(pred) / sum(hom_obs) - 1), cover90 = 100 * mean(in90), share = 100 * sum(hom_obs) / sum(d), cells = n(), .by = c(country, situation, test, block, m))
write_csv(sg(sc), "output/tables/covid_colombia_scores.csv")
cat("\n== COVID years ==\n"); show(filter(sc, test == "covid") |> select(-test, -cells) |> arrange(country, situation, error))
cat("\n== reference years ==\n"); show(filter(sc, test == "reference") |> summarise(blocks = n(), error_med = median(error), e_min = min(error), e_max = max(error), nat_med = median(national), n_min = min(national), n_max = max(national), cover = mean(cover90), .by = c(country, situation, m)) |> arrange(country, situation, error_med))
cat("\n== national estimate by year, Colombia ==\n"); show(all |> filter(country == "colombia", test == "covid") |> summarise(dif = 100 * (sum(pred) / sum(hom_obs) - 1), obs = sum(hom_obs), .by = c(situation, year, m)) |> pivot_wider(names_from = m, values_from = dif))

# differences in the median error, whole units resampled, years of COVID
set.seed(151); pairs <- list(c("S", "N"), c("A", "N"), c("A", "S"), c("Y", "A"), c("D", "A"), c("Sx", "S"), c("Ax", "A"))
dif <- all |> filter(test == "covid") |> mutate(e = 100 * abs(pred / hom_obs - 1)) |> group_by(country, situation) |> group_modify(function(z, k) {
  E <- lapply(split(z, z$m), function(q) split(q$e, q$unit)); us <- unique(z$unit); med <- function(m, i) median(unlist(E[[m]][i]))
  ps <- pairs[sapply(pairs, function(p) all(p %in% names(E)))]; bt <- replicate(2000, { i <- sample(us, replace = TRUE); sapply(ps, function(p) med(p[1], i) - med(p[2], i)) })
  tibble(comparison = sapply(ps, paste, collapse = " - "), difference = sapply(ps, function(p) med(p[1], us) - med(p[2], us)), lo95 = apply(bt, 1, quantile, .025), hi95 = apply(bt, 1, quantile, .975)) }) |> ungroup()
write_csv(sg(dif), "output/tables/covid_colombia_differences.csv"); cat("\n== differences, points ==\n"); show(dif, 1)
cat("\nlargest error of a unit-year with Y, Colombia:\n"); show(all |> filter(country == "colombia", test == "covid", m %in% c("Y", "A")) |> mutate(e = 100 * (pred / hom_obs - 1)) |> slice_max(abs(e), n = 3, by = c(situation, m)) |> select(situation, m, unit, year, hom_obs, e))

# ---- 4. figure ----
lab <- c(N = "Sin pistas", D = "Directo, todas las edades", S = "Modelo, todas las edades", A = "Modelo, 15–44 años", Y = "Modelo, 15–29 años")
g <- sc |> filter(country == "colombia", m %in% names(lab)) |> mutate(m = factor(lab[m], rev(lab)), situation = factor(situation, c("between", "ahead"), c("Con los años siguientes conocidos", "Sin nada conocido después")))
ggplot(g, aes(national, m)) + geom_vline(xintercept = 0, colour = "grey60") +
  geom_point(data = filter(g, test == "reference"), colour = "grey65", size = 2.2) +
  geom_point(data = filter(g, test == "covid"), colour = "#B5322A", size = 3.6) +
  facet_wrap(~situation) + labs(x = "Diferencia entre las muertes violentas estimadas y las registradas, total del país (%)", y = NULL,
    title = "El COVID se confunde con violencia si se usan todas las edades", subtitle = "Colombia. Rojo: 2020–2021 oculto. Gris: otros pares de años, antes de la pandemia") +
  theme_minimal(base_size = 12) + theme(panel.grid.minor = element_blank(), plot.title.position = "plot", panel.spacing = unit(1.5, "lines"))
ggsave("figures/09_international/covid_colombia_errors.png", width = 10, height = 4.2, dpi = 200, bg = "white")
say("done")
