# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 148. The three methods with the same information: the regression and the direct
#      estimator also from the ages 15-44
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# In 147 only the state-space model (A) uses the age of the deaths. Here every
# method is run on the deaths of 15-44 and taken to all ages with the same ratio
# as A (all ages / 15-44 of the unit in the nearest visible years). Out of sample.
#   no total        A    state-space with the sex ratio (147)
#                   AN   state-space without the sex ratio: the ages alone
#                   DA   direct estimator, the unit's own ratio (D of 125)
#                   DNA  direct estimator with the national trend (DN of 125)
#   national total  AT, ANT, DAT, DNAT  the same, rescaled to the national total
#   of all ages     B1A  regression with the sex ratio at 15-44. Its national share
#                        at 15-44 is not known: the total of all ages divided by
#                        the national ratio of the visible years
#                   B0A  the same without the sex ratio
# A unit-year without 15-44 (four small states of the US) takes the version of
# all ages of the same method (125), rescaled with the rest
# differences     whole units resampled, 95 % interval, as in 125 and 147
# check           nothing moves when the hidden violent deaths are changed, keeping
#                 the national total of all ages; S at 15-44 gives A of 147
#
# inputs   data_inter/intl_datasets.rds (72), the two files of 114 read by 147,
#          the predictions of 125 and 147. The functions come from 125 and 147
# outputs  output/tables/intl_methods_15_44_{predictions,scores,differences}.csv
#          figures/09_international/intl_methods_15_44.png
#          data_inter/intl_methods_15_44_fits.rds
# time     about 1 minute with 7 processes; "reuse" starts from the last fits
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressPackageStartupMessages(library(tidyverse)); options(width = 230)
source("code/70_intl_model_functions.R")
t0 <- Sys.time(); say <- function(...) cat(sprintf("[%3.0f s]", as.numeric(difftime(Sys.time(), t0, units = "secs"))), ..., "\n")
n_boot <- 2000; n_proc <- 7
# the objects named, as they are defined in another script
take <- function(file, names) { for (e in parse(file, encoding = "UTF-8")) if (is.call(e) && identical(e[[1]], as.name("<-")) && any(all.vars(e[[2]])[1] %in% names)) eval(e, globalenv()); stopifnot(all(sapply(names, exists))) }
take("code/125_intl_three_methods_out_of_sample.R", c("direct_visible", "simple_visible"))
take("code/147_intl_from_ages_15_44.R", c("io", "v", "get_d", "ccs", "dall", "d15", "window"))

run_job <- function(j) {
  hidden <- j$block[[1]]; a <- j$a; y <- j$y; tot <- summarise(a, tot = sum(h), .by = year)
  hide <- function(x) { x[x$year %in% hidden, c("h", "hm", "hf")] <- NA; x }
  b <- inner_join(a |> select(unit, year, ha = h), y |> select(unit, year, hy = h), by = c("unit", "year")) |> filter(!year %in% hidden)
  vis <- sort(unique(b$year)); w <- list(tail(vis[vis < min(hidden)], 5), head(vis[vis > max(hidden)], 5)); w <- w[lengths(w) > 0]
  mix <- function(z) { q <- if (nrow(z) == 1) rep(1, length(hidden)) else pmin(pmax((z$at[2] - hidden) / (z$at[2] - z$at[1]), 0), 1); data.frame(year = hidden, lr = q * z$lr[1] + (1 - q) * z$lr[nrow(z)]) }
  r <- bind_rows(lapply(w, function(k) window(b, k))) |> group_by(unit) |> group_modify(function(z, k) mix(z)) |> ungroup()
  nr <- mix(bind_rows(lapply(w, function(k) { z <- b[b$year %in% k, ]; data.frame(at = mean(k), lr = log(sum(z$ha) / sum(z$hy))) })))
  # national violent deaths of 15-44: known in the visible years, from the total of all ages in the hidden ones
  h15 <- summarise(y, h = sum(h), .by = year) |> left_join(tot, by = "year") |> left_join(nr, by = "year") |> transmute(year, h = ifelse(year %in% hidden, tot / exp(lr), h))
  s <- intl_validate_visible(y, j$block, variants = c("N", "S"))$pred |> transmute(unit, year, m = c(N = "AN", S = "A")[sub(":.*", "", model)], hom_pred, note = "")
  out <- bind_rows(s, direct_visible(hide(y), h15) |> filter(m %in% c("D", "DN")) |> mutate(m = paste0(m, "A")), simple_visible(hide(y), h15) |> mutate(m = paste0(m, "A")))
  a |> filter(year %in% hidden) |> select(unit, unit_label, year, d, hom_obs = h) |> cross_join(data.frame(m = c("A", "AN", "DA", "DNA", "B1A", "B0A"))) |>
    left_join(out, by = c("unit", "year", "m")) |> left_join(r, by = c("unit", "year")) |> mutate(p = hom_pred * exp(lr)) |>
    transmute(country = j$cc, test = j$test, block = names(j$block), unit, unit_label, year, d, hom_obs, m, p, note)
}
jobs <- list()
for (cc in ccs) { k <- cfg <- io$cfg[[cc]]; a <- dall[[cc]]; y <- d15[[cc]]
  add <- function(bl, test, a. = a, y. = y) for (i in seq_along(bl)) jobs[[length(jobs) + 1]] <<- list(cc = cc, block = bl[i], test = test, a = a., y = y.)
  add(k$blocks, "interior"); add(k$back, "backcast"); add(k$forward, "forward"); if (!"2011-2018" %in% names(k$blocks)) add(list("2011-2018" = 2011:2018), "common block")
  if (cc %in% c("brazil", "ecuador")) { set.seed(148) # units shuffled inside each hidden year: the national totals stay
    o <- a |> distinct(unit, year) |> filter(year %in% k$back[[1]]) |> mutate(from = sample(unit), .by = year)
    sh <- function(x) { i <- which(x$year %in% k$back[[1]]); f <- o$from[match(paste(x$unit, x$year)[i], paste(o$unit, o$year))]; g <- match(paste(f, x$year[i]), paste(x$unit, x$year)); x[i, c("h", "hm", "hf")] <- x[g, c("h", "hm", "hf")]; x }
    add(k$back, "check", sh(a), sh(y)) } }
fits <- "data_inter/intl_methods_15_44_fits.rds"
if ("reuse" %in% commandArgs(trailingOnly = TRUE)) all <- readRDS(fits) else {
  say(length(jobs), "jobs"); jobs <- jobs[order(-sapply(jobs, function(j) nrow(j$a)))]
  cl <- parallel::makeCluster(n_proc); parallel::clusterExport(cl, c("window", "run_job", "direct_visible", "simple_visible"))
  invisible(parallel::clusterEvalQ(cl, { suppressPackageStartupMessages({ library(dplyr); library(tidyr) }); source("code/70_intl_model_functions.R") }))
  all <- bind_rows(parallel::parLapplyLB(cl, jobs, function(j) run_job(j), chunk.size = 1)); parallel::stopCluster(cl); saveRDS(all, fits) }
say("fits ready")
ky <- c("country", "block", "unit", "year")
ck <- inner_join(filter(all, test == "check") |> select(all_of(ky), m, x = p), filter(all, test == "backcast") |> select(all_of(ky), m, p), by = c(ky, "m")); cat("check, largest change:", signif(max(abs(ck$x / ck$p - 1), na.rm = TRUE), 2), "\n"); stopifnot(nrow(ck) > 0, max(abs(ck$x / ck$p - 1), na.rm = TRUE) < 1e-6)
all <- filter(all, test != "check"); all <- bind_rows(all, filter(all, country == "brazil", block == "2011-2018") |> mutate(test = "common block"))
cat("fits of the regressions:\n"); print(as.data.frame(all |> filter(grepl("^B", m), !is.na(p)) |> distinct(country, test, block, m, note) |> count(m, note)))

rc <- function(f) read_csv(paste0("output/tables/intl_", f, ".csv"), show_col_types = FALSE, col_types = cols(unit = "c"))
p125 <- rc("three_methods_oos_predictions") |> filter(ages == "all") |> select(all_of(ky), test, m, hom_pred) |> pivot_wider(names_from = m, values_from = hom_pred)
p147 <- rc("ages_15_44_predictions") |> select(all_of(ky), test, A147 = A, AT147 = AT)
W <- all |> select(-note) |> pivot_wider(names_from = m, values_from = p) |> left_join(p125, by = c(ky, "test")) |>
  mutate(miss = is.na(DA), A = coalesce(A, S), AN = coalesce(AN, N), DA = coalesce(DA, D), DNA = coalesce(DNA, DN), B1A = coalesce(B1A, B1), B0A = coalesce(B0A, B0))
lost <- filter(W, is.na(A) | is.na(B1A)); stopifnot(all(lost$hom_obs == 0)); cat("cells without any estimate (no violent death, not scored):", nrow(lost), "| from all ages:", sum(W$miss & W$hom_obs > 0), "\n")
W <- W |> filter(!is.na(A), !is.na(B1A)) |> mutate(AT = A * sum(hom_obs) / sum(A), ANT = AN * sum(hom_obs) / sum(AN), DAT = DA * sum(hom_obs) / sum(DA), DNAT = DNA * sum(hom_obs) / sum(DNA),
  B1A = B1A * sum(hom_obs) / sum(B1A), B0A = B0A * sum(hom_obs) / sum(B0A), .by = c(country, test, block, year)) |> filter(hom_obs > 0) |> left_join(p147, by = c(ky, "test"))
cat("largest difference with A of 147:", signif(max(abs(W$A / W$A147 - 1)), 2), "| AT:", signif(max(abs(W$AT / W$AT147 - 1)), 2), "\n"); stopifnot(nrow(W) == nrow(p125), max(abs(W$A / W$A147 - 1)) < 1e-3)
mt <- c("N", "AN", "S", "A", "D", "DA", "DN", "DNA", "ST", "ANT", "AT", "B0", "B0A", "B1", "B1A", "DT", "DAT", "DNT", "DNAT"); stopifnot(!anyNA(W[, mt]))
write_csv(W |> select(all_of(ky), unit_label, test, d, hom_obs, A, AN, DA, DNA, AT, ANT, B0A, B1A, DAT, DNAT) |> mutate(across(where(is.double), ~ signif(.x, 5))), "output/tables/intl_methods_15_44_predictions.csv")

Tt <- W |> summarise(across(all_of(c("hom_obs", "d", mt)), sum), .by = c(country, test, block, unit)) |> mutate(year = 0)
pairs <- list(c("A", "AN"), c("DA", "D"), c("DNA", "DN"), c("DA", "A"), c("DNA", "A"), c("B1A", "B1"), c("B1A", "AT"), c("B1A", "B0A"), c("DNAT", "AT"), c("DAT", "AT"), c("DNAT", "DNT"), c("AT", "ANT"))
boot1 <- function(z) { set.seed(148); us <- unique(z$unit); nu <- length(us)
  M <- lapply(split(z, z$block), function(k) lapply(setNames(mt, mt), function(m) { a <- matrix(NA_real_, length(unique(k$year)), nu); a[cbind(match(k$year, unique(k$year)), match(k$unit, us))] <- 100 * abs(k[[m]] / k$hom_obs - 1); a }))
  f <- function(i) { r <- sapply(M, function(p) sapply(p, function(a) matrixStats::colMedians(matrix(a[, i], ncol = 1), na.rm = TRUE))); n <- sapply(M, function(p) sum(!is.na(p[[1]][, i]))); ok <- n > 0; drop(r[, ok, drop = FALSE] %*% n[ok]) / sum(n) }
  list(country = z$country[1], test = z$test[1], level = z$level[1], bias = sapply(mt, function(m) mean(log(z[[m]] / z$hom_obs))), floor = sapply(mt, function(m) 100 * mean(z[[m]] <= 2)), est = f(seq_len(nu)), b = replicate(n_boot, f(sample(nu, replace = TRUE)))) }
sets <- c(lapply(split(W, ~ country + test, drop = TRUE), mutate, level = "unit_year"), lapply(split(Tt, ~ country + test, drop = TRUE), mutate, level = "unit_total"))
cl <- parallel::makeCluster(n_proc); parallel::clusterExport(cl, c("mt", "n_boot")); B <- parallel::parLapplyLB(cl, unname(sets), boot1, chunk.size = 1); parallel::stopCluster(cl); say("resampling done")
sc <- bind_rows(lapply(B, function(b) tibble(level = b$level, test = b$test, country = b$country, m = mt, error = b$est, bias_log = b$bias, near_zero_pct = b$floor, lo95 = apply(b$b, 1, quantile, .025), hi95 = apply(b$b, 1, quantile, .975))))
dd <- bind_rows(lapply(split(B, sapply(B, function(b) paste(b$level, b$test))), function(g) bind_rows(lapply(pairs, function(p) {
  x <- lapply(g, function(b) list(c = b$country, d = b$est[[p[1]]] - b$est[[p[2]]], b = b$b[p[1], ] - b$b[p[2], ])); if (length(x) > 1) x <- c(x, list(list(c = "mean of countries", d = mean(sapply(x, `[[`, "d")), b = rowMeans(sapply(x, `[[`, "b")))))
  bind_rows(lapply(x, function(q) tibble(level = g[[1]]$level, test = g[[1]]$test, country = q$c, comparison = paste(p, collapse = " - "), difference = q$d, lo95 = quantile(q$b, .025), hi95 = quantile(q$b, .975)))) }))))
sg <- function(x) mutate(x, across(where(is.double), ~ signif(.x, 4))); write_csv(sg(sc), "output/tables/intl_methods_15_44_scores.csv"); write_csv(sg(dd), "output/tables/intl_methods_15_44_differences.csv")
for (l in c("unit_year", "unit_total")) { cat("\n== error,", l, "==\n"); print(as.data.frame(sc |> filter(level == l) |> mutate(error = round(error, 1)) |> select(test, country, m, error) |> pivot_wider(names_from = m, values_from = error) |> arrange(test, country)), row.names = FALSE)
  cat("\n== differences ==\n"); print(as.data.frame(dd |> filter(level == l) |> mutate(v = sprintf("%.1f (%.1f, %.1f)%s", difference, lo95, hi95, ifelse(lo95 > 0 | hi95 < 0, "*", ""))) |> select(test, country, comparison, v) |> pivot_wider(names_from = comparison, values_from = v) |> arrange(test, country)), row.names = FALSE) }

pais <- c(colombia = "Colombia", brazil = "Brasil", mexico = "México", ecuador = "Ecuador", us = "EE. UU.")
mm <- tribble(~m, ~met, ~v, "S", "Estados ocultos", 0, "A", "Estados ocultos", 1, "DN", "Directo con tendencia", 0, "DNA", "Directo con tendencia", 1, "ST", "Estados ocultos, con total", 0, "AT", "Estados ocultos, con total", 1, "B1", "Regresión, con total", 0, "B1A", "Regresión, con total", 1)
g <- sc |> filter(level == "unit_year", test %in% c("interior", "backcast")) |> inner_join(mm, by = "m") |> mutate(p = factor(pais[country], rev(pais)), met = factor(met, unique(mm$met)), t = factor(test, c("interior", "backcast"), c("Años intermedios", "Hacia atrás")), v = factor(v, 0:1, c("Con todas las edades", "Con 15–44 años"))) |>
  ggplot(aes(error, p)) + geom_line(aes(group = p), colour = "grey75", linewidth = 0.8) + geom_point(aes(colour = v), size = 2.6) + facet_grid(t ~ met) + scale_x_log10(breaks = c(5, 10, 20, 50, 100)) + scale_colour_manual(values = c("grey55", "#D55E00"), name = NULL) +
  labs(title = "Qué gana cada método al usar las edades 15–44", subtitle = "Error mediano por unidad y año de las muertes violentas de todas las edades (%), fuera de muestra. Escala logarítmica.", x = "error (%)", y = NULL) +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), plot.title.position = "plot", strip.text = element_text(face = "bold"))
ggsave("figures/09_international/intl_methods_15_44.png", g, width = 11, height = 5.2, dpi = 160, bg = "white"); say("done")
