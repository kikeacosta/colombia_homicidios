# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 117. Intervals of the backcast: a correction that grows with the distance to
#      the nearest year with data, evaluated in data not used to fit it
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# The 90 % intervals of the state-space model hold the truth 90-96 % of the
# times between known years and 64-88 % in a backcast of 15 years (72). The
# estimates do not change here, only the width of their intervals.
#
# error        truth - eta in the hidden years, everything re-estimated without
#              them (116). four cases, each with its own correction:
#                scale     log or logit of the violent share (Colombia uses logit)
#                national  "estimated": nothing known about the violence of the
#                          hidden years (S of 116); "known": the national total
#                          of the year is known and gives rho_t (SN), as in 65
# distance     k = 1 / (1 / kb + 1 / ka), kb and ka the years to the nearest known
#              year before and after: the distance itself outside the data, and
#              a harmonic mean, much shorter, between two known years, as the
#              variance of a random walk tied at both ends
# corrections  six, with at most one number b to estimate (intl_widen_forms of 70)
# estimation   b minimises the interval score (Gneiting and Raftery 2007): the
#              width plus 20 times what the truth falls outside. it pays for
#              missing the truth and for useless width at once. only backcasts
#              (that of 72 and the other cuts of 116); each country weighs the same
# evaluation   1. one country out: b, and also which of the six corrections to use,
#                 come from the other four countries (the choice by a second
#                 leave-one-out among those four)
#              2. half of the states out, inside each country: b from the other
#                 half, 20 random splits. weaker, the two halves share the years
#              the correction is also tried between known years, where it is not
#              needed (intl_widen() leaves them alone unless asked)
#              the count noise in the coverage comes from the prediction, not
#              from the observed count
#
# input    data_inter/intl_out_of_sample_all.rds (116)
# outputs  output/tables/intl_interval_calibration_parameters.csv
#          output/tables/intl_interval_calibration_coverage.csv
#          output/tables/intl_interval_calibration_forms.csv
#          output/tables/intl_interval_calibration_distance.csv
#          figures/09_international/intl_interval_calibration.png
#          figures/09_international/intl_interval_calibration_colombia.png
# time     about 1 minute with 4 processes
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressPackageStartupMessages(library(tidyverse))
source("code/70_intl_model_functions.R")
say <- function(...) cat(format(Sys.time(), "%H:%M:%S"), ..., "\n")
options(width = 200)

p <- readRDS("data_inter/intl_out_of_sample_all.rds")$pred |>
  filter(model %in% c("S: sex ratio", "SN: sex ratio, national level known"), test != "dynamic year", !is.na(truth)) |>
  transmute(link, national = ifelse(model == "S: sex ratio", "estimated", "known"), country, ages, test, block, unit, unit_label, year, kb, ka, d,
            hom_obs, eta, sd_eta, err = truth - eta, noise = intl_s_e^2 + q_pred,
            k = 1 / (1 / kb + 1 / ka))
stopifnot(!anyNA(p$err), !anyNA(p$sd_eta))
forms <- names(intl_widen_forms)
upper <- c(none = 0, constant = 6, scale_rw = 5, scale_linear = 2, add_rw = 1, add_linear = 0.5)
is_back <- c("backcast", "other cut")

half <- function(d, form, b) intl_z90 * sqrt(intl_widen(d$sd_eta, d$kb, d$ka, form = form, b = b, between = TRUE)^2 + d$noise)
score <- function(d, form, b) { h <- half(d, form, b); 2 * h + 20 * pmax(abs(d$err) - h, 0) }
# every country weighs 1, its two sets of ages share it
weight <- function(d) {
  n <- table(d$country, d$ages)
  as.numeric(1 / (n[cbind(d$country, d$ages)] * rowSums(n > 0)[d$country]))
}
fit_b <- function(d, form) {
  if (form == "none") return(0)
  w <- weight(d); f <- intl_widen_forms[[form]]; s <- d$sd_eta; k <- d$k; nz <- d$noise; e <- abs(d$err)
  # the score at 90 %, as in score(), on plain vectors: this is the inner loop
  optimize(function(b) { h <- intl_z90 * sqrt(f(s, k, b)^2 + nz); sum(w * (2 * h + 20 * pmax(e - h, 0))) }, c(0, upper[[form]]), tol = 1e-4)$minimum
}
# mean score of each correction in countries left out one by one
loo_score <- function(d) sapply(forms, function(f) mean(sapply(unique(d$country), function(cc) {
  i <- d$country == cc; te <- d[i, ]; sum(weight(te) * score(te, f, fit_b(d[!i, ], f))) })))

# one case (scale x national): the two evaluations and the final b
run_case <- function(q) {
  set.seed(117)
  bc <- filter(q, test %in% is_back)
  ev <- list(); af <- list(); par <- list()
  for (cc in unique(q$country)) {
    tr <- filter(bc, country != cc); te <- filter(q, country == cc)
    best <- names(which.min(loo_score(tr)))
    for (f in forms) { bf <- fit_b(tr, f)
      if (f == best) { b <- bf; ev[[cc]] <- mutate(te, form = f, b = bf, h0 = half(te, "none", 0), h1 = half(te, f, bf)) }
      af[[paste(cc, f)]] <- te |> mutate(form = f, b = bf, h = half(te, f, bf), s = score(te, f, bf)) |>
        summarise(coverage = mean(abs(err) <= h), width = mean(2 * h), score = mean(s), .by = c(country, ages, test, form, b)) }
    par[[cc]] <- tibble(left_out = cc, form = best, b = b)
  }
  best <- names(which.min(loo_score(bc)))
  par[["none"]] <- tibble(left_out = "none", form = best, b = fit_b(bc, best))
  # half of the states out
  st <- q |> group_by(country, ages) |> group_modify(function(d, key) {
    d <- mutate(d, country = key$country, ages = key$ages); u <- unique(d$unit)
    map_dfr(1:20, function(i) {
      a <- sample(u, length(u) %/% 2); b <- fit_b(filter(d, unit %in% a, test %in% is_back), best); te <- filter(d, !unit %in% a)
      te |> mutate(ok = abs(err) <= half(te, best, b)) |> summarise(cov = mean(ok), .by = test) |> mutate(b = b)
    }) |> summarise(coverage_states_out = mean(cov), b_states = mean(b), .by = test)
  }) |> ungroup()
  # coverage before and after, with a 90 % interval from resampling the states
  boot <- function(ok, unit) { m <- tapply(ok, unit, mean); quantile(replicate(500, mean(sample(m, replace = TRUE))), c(0.05, 0.95), names = FALSE) }
  ev <- bind_rows(ev)
  cov <- ev |> mutate(ok = abs(err) <= h1) |>
    summarise(n = n(), units = n_distinct(unit), form = first(form), b = first(b), coverage_before = mean(abs(err) <= h0), coverage_after = mean(ok),
              ci = list(boot(ok, unit)), width_before = mean(2 * h0), width_after = mean(2 * h1), .by = c(country, ages, test)) |>
    mutate(lo = map_dbl(ci, 1), hi = map_dbl(ci, 2), .keep = "unused", .after = coverage_after) |>
    left_join(st, by = c("country", "ages", "test"))
  dst <- ev |> filter(test %in% is_back) |> mutate(years = as.character(cut(ka, c(0, 5, 10, 15, 20, 50), labels = c("01-05", "06-10", "11-15", "16-20", "21+")))) |>
    summarise(n = n(), before = mean(abs(err) <= h0), after = mean(abs(err) <= h1), .by = c(country, ages, years))
  lapply(list(par = bind_rows(par), forms = bind_rows(af), cov = cov, dst = dst, ev = ev), function(x) mutate(x, link = q$link[1], national = q$national[1], .before = 1))
}
cases <- split(p, paste(p$link, p$national))
cl <- parallel::makeCluster(length(cases))
parallel::clusterEvalQ(cl, { suppressPackageStartupMessages(library(tidyverse)); source("code/70_intl_model_functions.R") }) |> invisible()
parallel::clusterExport(cl, c("forms", "upper", "is_back", "half", "score", "weight", "fit_b", "loo_score"))
res <- parallel::parLapply(cl, cases, run_case)
parallel::stopCluster(cl)
get <- function(x) bind_rows(lapply(res, `[[`, x))
par <- get("par"); allforms <- get("forms"); cov <- arrange(get("cov"), link, national, test, country, ages); dst <- arrange(get("dst"), link, national, country, ages, years); ev <- get("ev")
sg <- function(x) mutate(x, across(where(is.double), \(v) signif(v, 4)))
write_csv(sg(par), "output/tables/intl_interval_calibration_parameters.csv")
write_csv(sg(allforms), "output/tables/intl_interval_calibration_forms.csv")
write_csv(sg(cov), "output/tables/intl_interval_calibration_coverage.csv")
write_csv(sg(dst), "output/tables/intl_interval_calibration_distance.csv")

# the constants of intl_widen() in 70 are these
chk <- par |> filter(left_out == "none") |> left_join(intl_widen_par, by = c("link", "national"), suffix = c("", "_70"))
stopifnot(chk$form == chk$form_70, abs(chk$b - chk$b_70) < 0.001)

cat("\n== correction chosen and its b, by country left out (none = all five, the one stored in 70) ==\n"); print(as.data.frame(par), row.names = FALSE)
cat("\n== the six corrections, each country out: mean over countries (gap = mean distance to 90 % coverage, points) ==\n")
print(as.data.frame(allforms |> summarise(coverage = mean(coverage), score = mean(score), width = mean(width), .by = c(link, national, country, test, form)) |>
                      summarise(gap = round(100 * mean(abs(coverage - 0.9)), 1), worst = round(100 * min(coverage)), coverage = round(100 * mean(coverage)),
                                score = round(mean(score), 3), width = round(mean(width), 2), .by = c(link, national, test, form)) |>
                      filter(test != "other cut") |> arrange(link, national, test, score)), row.names = FALSE)
cat("\n== coverage of the 90 % interval (%), before and after: the country left out of the calibration; and with half of its own states ==\n")
print(as.data.frame(cov |> transmute(link, national, test, country, ages, n, before = round(100 * coverage_before), after = round(100 * coverage_after),
                                     range = paste0(round(100 * lo), "-", round(100 * hi)), half_states = round(100 * coverage_states_out),
                                     width_before = round(width_before, 2), width_after = round(width_after, 2))), row.names = FALSE)
cat("\n== coverage by distance (backcasts of all the cuts), mean over the countries ==\n")
print(as.data.frame(dst |> summarise(before = mean(before), after = mean(after), .by = c(link, national, country, years)) |>
                      summarise(countries = n(), worst_after = round(100 * min(after)), before = round(100 * mean(before)), after = round(100 * mean(after)), .by = c(link, national, years)) |>
                      arrange(link, national, years)), row.names = FALSE)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 3. figures (log scale, nothing known about the hidden years) ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
base <- theme_minimal(base_size = 11) +
  theme(legend.position = "top", legend.justification = "left", panel.grid.minor = element_blank(), panel.grid.major.y = element_blank(),
        strip.text = element_text(face = "bold", hjust = 0), plot.title = element_text(face = "bold"), plot.title.position = "plot",
        plot.caption = element_text(colour = "grey45", hjust = 0), plot.caption.position = "plot")
pais <- c(colombia = "Colombia", brazil = "Brasil", mexico = "México", ecuador = "Ecuador", us = "EE. UU.")
fd <- cov |> filter(link == "log", national == "estimated", test %in% c("backcast", "forward")) |>
  mutate(fila = factor(paste0(pais[country], ifelse(ages == "all", ", todas las edades", ", 15–44")),
                       rev(c("Colombia, todas las edades", outer(c(", todas las edades", ", 15–44"), pais[-1], \(a, b) paste0(b, a))))),
         prueba = factor(test, c("backcast", "forward"), c("Hacia atrás, 15 años", "Hacia adelante, 4 años (Ecuador 2021–2024)")))
labs2 <- c("Intervalo del modelo", "Intervalo corregido")
fig <- ggplot(fd, aes(y = fila)) +
  geom_vline(xintercept = 90, colour = "grey30", linewidth = 0.4) +
  geom_segment(aes(x = 100 * coverage_before, xend = 100 * coverage_after, yend = fila), colour = "grey75", linewidth = 0.7) +
  geom_point(aes(x = 100 * coverage_before, fill = labs2[1]), shape = 21, colour = "grey45", size = 3) +
  geom_point(aes(x = 100 * coverage_after, fill = labs2[2]), shape = 21, colour = "white", size = 3.2) +
  scale_fill_manual(values = setNames(c("white", "#2a78d6"), labs2), breaks = labs2, name = NULL) +
  guides(fill = guide_legend(override.aes = list(colour = c("grey45", "#2a78d6")))) +
  scale_x_continuous(limits = c(40, 100), breaks = seq(40, 100, 10)) +
  facet_grid(~prueba) +
  labs(title = "La corrección lleva la cobertura hacia atrás de 66–92 % a 78–99 %; no arregla los saltos hacia adelante",
       subtitle = "% de celdas ocultas cuyo valor registrado cae dentro del intervalo del 90 %. Línea vertical: 90 %.\nCada país se corrige con una amplitud calibrada solo en los otros cuatro.",
       x = "Cobertura (%)", y = NULL, caption = "Todos los parámetros se estiman sin los años ocultos. Escala logarítmica, nivel nacional estimado.") + base
ggsave("figures/09_international/intl_interval_calibration.png", fig, w = 11, h = 5, bg = "white", dpi = 160)

# Colombia, the backcast 1979-1993: the two intervals in six units
u6 <- c("antioquia", "valle_del_cauca", "tolima", "bolivar", "cundinamarca", "santander")
ec <- ev |> filter(link == "log", national == "estimated", country == "colombia", test == "backcast", unit %in% u6) |>
  mutate(unit_label = factor(unit_label, unique(unit_label)[match(u6, unique(unit))]), s1 = intl_widen(sd_eta, kb, ka, form = form[1], b = b[1]))
band <- bind_rows(mutate(ec, s = s1, tipo = labs2[2]), mutate(ec, s = sd_eta, tipo = labs2[1])) |> mutate(lo = 100 * exp(eta - intl_z90 * s), hi = 100 * exp(eta + intl_z90 * s))
fig2 <- ggplot(ec, aes(year)) +
  geom_ribbon(data = filter(band, tipo == labs2[2]), aes(ymin = lo, ymax = hi, fill = tipo)) +
  geom_ribbon(data = filter(band, tipo == labs2[1]), aes(ymin = lo, ymax = hi, fill = tipo)) +
  geom_line(aes(y = 100 * exp(eta), linetype = "Estimado"), colour = "#1c5cab", linewidth = 0.7) +
  geom_point(aes(y = 100 * hom_obs / d, shape = "Registrado"), colour = "#1f1f1e", size = 1.7) +
  scale_fill_manual(values = setNames(c("#86b6ef", "#dbe9fb"), labs2), breaks = labs2, name = NULL) +
  scale_linetype_manual(values = "solid", name = NULL) + scale_shape_manual(values = 16, name = NULL) +
  scale_y_log10(labels = scales::label_number(drop0trailing = TRUE)) + scale_x_continuous(breaks = seq(1980, 1992, 4)) +
  facet_wrap(~unit_label, scales = "free_y") +
  labs(title = "Colombia hacia atrás, 1979–1993: el intervalo se abre al alejarse de 1994, el primer año conocido",
       subtitle = "Muertes violentas como % de las defunciones, escala logarítmica. Corrección calibrada en los otros cuatro países.", x = NULL, y = NULL) +
  base + theme(panel.grid.major.y = element_line())
ggsave("figures/09_international/intl_interval_calibration_colombia.png", fig2, w = 11, h = 6.3, bg = "white", dpi = 160)
say("done")
