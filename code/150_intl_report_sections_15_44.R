# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 150. The sections of the international report that still used the earlier
#      version (parameters from all the data, sex ratio of all ages), done
#      again fully out of sample and with the version from the ages 15-44
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 6.2  error by unit against the weight of the violent deaths (figure of 72)
# 6.3  error by block (table of 72)
# 6.4  the year 2015 by unit (figure of 125, with A instead of S)
# 6.5  the year of the largest change of each country (90): the regression and
#      the direct estimator had never been run out of sample there. They are
#      fitted here, with the functions of 125; A comes from 147
# 6.6  observed and estimated by unit (figures of 72 and 75)
# Names as in 125 and 147: N nothing in the block, S sex ratio of all ages, A
# from the ages 15-44, D and DN direct estimator without and with the national
# drift, B1 regression; ST, AT and B1 use the national total of the hidden year.
# The earlier figures stay under their names (the summary of 2026-11-25 uses them).
#
# inputs   data_inter/intl_datasets.rds (72), output/tables: intl_three_methods_oos_predictions.csv (125),
#          intl_ages_15_44_predictions.csv, intl_ages_15_44_coverage.csv (147), intl_out_of_sample_dynamic_years.csv (116)
# outputs  output/tables/intl_oos_scores_units.csv, intl_oos_scores_blocks.csv, intl_dynamic_years_oos_predictions.csv (also for 89),
#          intl_dynamic_years_oos_scores.csv
#          figures/09_international/: intl_error_by_violent_share_oos.png, intl_holdout_2015_15_44.png, intl_dynamic_years_oos.png,
#          intl_dynamic_years_over_time_oos.png, intl_dynamic_years_top_unit_oos.png, <country>_predictive_check_oos.png,
#          brazil_top4_observed_predicted_oos.png
# time     about 1 minute
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressPackageStartupMessages(library(tidyverse)); options(width = 200)
source("code/70_intl_model_functions.R")
take <- function(file, names) { for (e in parse(file, encoding = "UTF-8")) if (is.call(e) && identical(e[[1]], as.name("<-")) && any(all.vars(e[[2]])[1] %in% names)) eval(e, globalenv()); stopifnot(all(sapply(names, exists))) }
take("code/125_intl_three_methods_out_of_sample.R", c("io", "cfg", "dats", "direct_visible", "simple_visible", "run_job"))
rc <- function(f) read_csv(paste0("output/tables/", f, ".csv"), show_col_types = FALSE, col_types = cols(unit = "c"))
sg <- function(x) mutate(x, across(where(is.double), ~ signif(.x, 5))); show <- function(x, k = 0) print(as.data.frame(x |> mutate(across(where(is.double), ~ round(.x, k)))), row.names = FALSE)
err <- function(p, o) 100 * median(abs(p / o - 1))
pick <- tribble(~country, ~year, ~from, ~to, "colombia", 1991, 1986, 1996, "mexico", 2011, 2006, 2016, "brazil", 2014, 2009, 2019, "us", 1991, 1986, 1996, "ecuador", 2023, 2018, 2024)
pais <- c(colombia = "Colombia", brazil = "Brasil", mexico = "México", ecuador = "Ecuador", us = "EE. UU.")
num <- function(x, k = 1) format(round(x, k), decimal.mark = ",", trim = TRUE)

# ---- predictions: all the methods in the dynamic years ----
jobs <- lapply(seq_len(nrow(pick)), function(i) with(pick[i, ], list(nm = paste(country, "all"), test = "dynamic year", block = setNames(list(from:to), paste(from, to, sep = "-")))))
bj <- jobs[[3]]; bj$dat <- dats[["brazil all"]]$dat; bj$test <- "check"     # units shuffled within each hidden year: nothing may change
set.seed(150); bj$dat <- bj$dat |> mutate(o = if (year[1] %in% bj$block[[1]]) sample(n()) else seq_len(n()), h = h[o], hm = hm[o], hf = hf[o], .by = year) |> select(-o); jobs <- c(jobs, list(bj))
cl <- parallel::makeCluster(6); parallel::clusterExport(cl, c("dats", "run_job", "direct_visible", "simple_visible"))
invisible(parallel::clusterEvalQ(cl, { suppressPackageStartupMessages({ library(dplyr); library(tidyr) }); source("code/70_intl_model_functions.R") }))
dy <- bind_rows(parallel::parLapplyLB(cl, jobs, run_job, chunk.size = 1)); parallel::stopCluster(cl)
k4 <- c("country", "block", "unit", "year")
ck <- inner_join(filter(dy, test == "check") |> select(all_of(k4), m, x = hom_pred), filter(dy, test != "check") |> select(all_of(k4), m, hom_pred), by = c(k4, "m"))
cat("check of leaks, largest change:", signif(max(abs(ck$x / ck$hom_pred - 1)), 2), "\n"); stopifnot(nrow(ck) > 0, max(abs(ck$x / ck$hom_pred - 1)) < 1e-6)
cat("regressions:\n"); print(as.data.frame(dy |> filter(m == "B1", test != "check") |> distinct(country, note)))
p147 <- rc("intl_ages_15_44_predictions")
dy <- bind_rows(filter(dy, test != "check") |> select(all_of(k4), m, unit_label, d, hom_obs, hom_pred),
                p147 |> filter(test == "dynamic year") |> pivot_longer(c(A, AT), names_to = "m", values_to = "hom_pred") |> select(all_of(k4), m, hom_pred) |> left_join(filter(dy, test != "check", m == "S") |> select(all_of(k4), unit_label, d, hom_obs), by = k4)) |> filter(hom_obs > 0)
stopifnot(!anyNA(dy$hom_pred), n_distinct(count(dy, m)$n) == 1)
write_csv(sg(dy), "output/tables/intl_dynamic_years_oos_predictions.csv")
y1 <- dy |> semi_join(pick, by = c("country", "year"))
sy <- y1 |> summarise(error = err(hom_pred, hom_obs), national = 100 * (sum(hom_pred) / sum(hom_obs) - 1), share = 100 * sum(hom_obs) / sum(d), units = n(), .by = c(country, year, m))
o116 <- read_csv("output/tables/intl_out_of_sample_dynamic_years.csv", show_col_types = FALSE) |> mutate(m = sub(":.*", "", model)) |> select(country, m, e116 = error)
z <- inner_join(sy, o116, by = c("country", "m")); cat("N, S and ST against 116, largest difference in points:", signif(max(abs(z$error - z$e116)), 2), "\n"); stopifnot(nrow(z) == 15, max(abs(z$error - z$e116)) < 0.1)
write_csv(sg(sy), "output/tables/intl_dynamic_years_oos_scores.csv")
cat("\n== 6.5, year of the largest change: median error (%) ==\n"); show(sy |> select(country, year, share, m, error) |> mutate(share = round(share)) |> pivot_wider(names_from = m, values_from = error))
cat("national total (%):\n"); show(sy |> select(country, m, national) |> pivot_wider(names_from = m, values_from = national))
cat("whole hidden block, median error (%):\n"); show(dy |> summarise(e = err(hom_pred, hom_obs), .by = c(country, m)) |> pivot_wider(names_from = m, values_from = e))

# ---- predictions of the blocks: 125, and A and AT of 147 ----
p125 <- rc("intl_three_methods_oos_predictions")
P <- bind_rows(p125 |> select(ages, test, all_of(k4), unit_label, m, d, hom_obs, hom_pred),
               p147 |> filter(test %in% c("interior", "backcast", "forward", "common block")) |> pivot_longer(c(A, AT), names_to = "m", values_to = "hom_pred") |> mutate(ages = "all") |> select(ages, test, all_of(k4), m, hom_pred) |>   # d and the observed from 125: those of 147 are rounded
                 left_join(p125 |> filter(ages == "all", m == "S") |> select(test, all_of(k4), unit_label, d, hom_obs), by = c("test", k4)))
stopifnot(!anyNA(P$hom_obs), nrow(filter(P, m == "A")) == nrow(filter(P, m == "S", ages == "all")))
B <- P |> summarise(error = err(hom_pred, hom_obs), share = 100 * sum(hom_obs) / sum(d), .by = c(country, ages, test, block, m))
write_csv(sg(B), "output/tables/intl_oos_scores_blocks.csv")
cat("\n== 6.3, error by block (%) ==\n"); show(B |> filter(m %in% c("N", "S", "A", "ST", "AT")) |> mutate(share = num(share, 0)) |> pivot_wider(names_from = m, values_from = error) |> arrange(country, ages, test, block))

# ---- 6.2 error by unit ----
U <- P |> filter(test != "common block", m %in% c("N", "S", "A")) |> summarise(error = err(hom_pred, hom_obs), share = 100 * sum(hom_obs) / sum(d), cells = n(), .by = c(country, ages, unit, unit_label, m))
write_csv(sg(U), "output/tables/intl_oos_scores_units.csv")
grp <- function(x) cut(x, c(0, 2, 5, 10, 100), labels = c("<2", "2-5", "5-10", ">10"), right = FALSE)
cat("\n== 6.2, units by weight of the violent deaths, all ages: median of the units' errors, and % of units where A is better than N ==\n")
show(U |> filter(ages == "all") |> pivot_wider(names_from = m, values_from = error) |> mutate(g = grp(share)) |> summarise(units = n(), countries = n_distinct(country), A_better = 100 * mean(A < N), S_better = 100 * mean(S < N), N = median(N), S = median(S), A = median(A), .by = g) |> arrange(g))
show(U |> filter(ages != "all") |> pivot_wider(names_from = m, values_from = error) |> mutate(g = cut(share, c(0, 10, 20, 30, 100), right = FALSE)) |> summarise(units = n(), S_better = 100 * mean(S < N), N = median(N), S = median(S), .by = g) |> arrange(g))

# ---- figures ----
ink <- "#1f1f1e"
base <- theme_minimal(base_size = 10) + theme(panel.grid.minor = element_blank(), plot.title = element_text(face = "bold", size = 13), plot.title.position = "plot", strip.text = element_text(face = "bold"), strip.text.y = element_text(angle = 0, hjust = 0))
gf <- function(f, g, w, h) ggsave(paste0("figures/09_international/", f, ".png"), g, width = w, height = h, bg = "white", dpi = 160)
lb <- c("Sin pistas del bloque", "Modelo principal")
fu <- U |> filter((ages == "all" & m %in% c("N", "A")) | (ages != "all" & m %in% c("N", "S"))) |> mutate(modelo = factor(ifelse(m == "N", lb[1], lb[2]), lb), pais = factor(pais[country], pais), panel = factor(ifelse(ages == "all", "Muertes de todas las edades (modelo A)", "Muertes de 15 a 44 años (modelo S)"), c("Muertes de todas las edades (modelo A)", "Muertes de 15 a 44 años (modelo S)")))
cat("units beyond 100 % of error, drawn at 100:", sum(fu$error > 100), "\n")
gf("intl_error_by_violent_share_oos", ggplot(fu, aes(share, pmin(error, 100), colour = pais)) + geom_line(aes(group = paste(country, unit)), alpha = 0.35, linewidth = 0.4) + geom_point(aes(shape = modelo), size = 2, alpha = 0.9) +
  scale_x_log10(labels = scales::label_number(drop0trailing = TRUE, decimal.mark = ",")) + scale_shape_manual(values = setNames(c(1, 16), lb), name = NULL) + facet_wrap(~panel, scales = "free_x") +
  scale_colour_manual(values = c("Brasil" = "#1baf7a", "Colombia" = "#eb6834", "México" = "#2a78d6", "EE. UU." = "#8a5cc2", "Ecuador" = "#d6a02a"), name = NULL) +
  labs(title = "El error según el peso de las muertes violentas", subtitle = "Una línea por estado o departamento: error mediano en los años ocultos, sin pistas (hueco) y con el modelo (lleno). Fuera de muestra.", x = "muertes violentas como % de las defunciones (escala logarítmica)", y = "error mediano (%)") + base + theme(legend.position = "top"), 11, 5.8)

met <- c(N = "Sin pistas\n(interpolación)", A = "1. Estados ocultos\n(por las edades 15–44)", B1 = "2. Regresión simple\n(+ total nacional)", D = "3. Directo\n(estimador de España)"); mc <- c("grey50", "#2a78d6", "#1baf7a", "#eb6834")
scatter <- function(x, rows, tit, sub, nat = FALSE) { x <- x |> mutate(fila = factor(rows[country], rows), metodo = factor(met[m], met), hom_pred = pmax(hom_pred, 1))
  l <- x |> summarise(txt = paste0("error mediano ", round(err(hom_pred, hom_obs)), " %", if (nat) { v <- round(100 * (sum(hom_pred) / sum(hom_obs) - 1)); paste0("\ntotal nacional ", if (v > 0) "+", v, " %") }), .by = c(fila, metodo))
  ggplot(x, aes(hom_obs, hom_pred)) + geom_abline(slope = 1, intercept = 0, colour = "grey55", linetype = "22") + geom_point(aes(colour = metodo), size = 1.6, alpha = 0.8, show.legend = FALSE) +
    geom_text(data = l, aes(x = 0, y = Inf, label = txt), hjust = -0.05, vjust = 1.25, size = 2.9, colour = "grey20", lineheight = 0.9) + scale_x_log10(labels = scales::label_number(big.mark = ".", decimal.mark = ",")) + scale_y_log10(labels = scales::label_number(big.mark = ".", decimal.mark = ","), expand = expansion(mult = c(0.05, 0.22))) +
    scale_colour_manual(values = mc) + facet_grid(fila ~ metodo, scales = "free") + labs(title = tit, subtitle = sub, x = "muertes violentas registradas", y = "muertes violentas estimadas") + base }
f15 <- P |> filter(test == "common block", ages == "all", year == 2015, m %in% names(met)); sh <- B |> filter(test == "common block", ages == "all", m == "A")
cat("\n== 2015 (6.4) ==\n"); show(f15 |> bind_rows(P |> filter(test == "common block", ages == "all", year == 2015, m == "S")) |> summarise(e = err(hom_pred, hom_obs), .by = c(country, m)) |> pivot_wider(names_from = m, values_from = e))
gf("intl_holdout_2015_15_44", scatter(f15, setNames(paste0(pais, "\n(", num(sh$share[match(names(pais), sh$country)]), " % violentas)"), names(pais)), "¿Qué tan bien estima cada método un año que no vio? Estados o departamentos, 2015",
  "Se ocultaron las muertes violentas de 2011–2018 y todo se estimó sin ellas; cada punto es una unidad en 2015.\nSobre la línea punteada, la estimación es exacta. Muertes de todas las edades. Escalas logarítmicas; lo menor de 1 se dibuja en 1."), 13, 12)
s2 <- sy |> filter(m == "A"); rw <- setNames(with(pick, paste0(pais[country], ", ", year, "\n(", ifelse(country == "ecuador", "pronóstico:\n", ""), "ocultos ", from, "–", to, ")\n", num(s2$share[match(country, s2$country)]), " % violentas")), pick$country)
gf("intl_dynamic_years_oos", scatter(y1 |> filter(m %in% names(met)), rw, "¿Capta cada método el año de mayor cambio de cada país sin haberlo visto?",
  "Cada punto es un estado, departamento o provincia. Las muertes violentas de los años ocultos no entran en el cálculo, salvo el total nacional en la regresión.\nSobre la línea punteada, la estimación es exacta. Todas las edades. Escalas logarítmicas; lo menor de 1 se dibuja en 1.", TRUE), 13, 12.5)

mcol <- c(Registradas = "black", N = "grey55", A = "#2a78d6", B1 = "#1baf7a", D = "#eb6834"); mlab <- c(Registradas = "Registradas", N = "Sin pistas", A = "1. Estados ocultos, por 15–44", B1 = "2. Regresión simple (+ total nacional)", D = "3. Directo")
obs <- bind_rows(lapply(pick$country, function(cc) dats[[paste(cc, "all")]]$dat |> mutate(unit = as.character(unit), country = cc))) |> left_join(pick |> select(country, from, to), by = "country") |> filter(year >= from - 8, year <= to + 6)
d4 <- dy |> filter(m %in% names(met))
bands <- function(lev) list(geom_rect(data = pick |> mutate(pais = factor(lev[country], lev)), aes(xmin = from - 0.5, xmax = to + 0.5, ymin = -Inf, ymax = Inf), fill = "grey93"), geom_vline(data = pick |> mutate(pais = factor(lev[country], lev)), aes(xintercept = year), colour = "grey40", linetype = "13", linewidth = 0.3))
cols <- scale_colour_manual(values = mcol, labels = mlab, breaks = names(mlab), limits = names(mlab), name = NULL); lev <- setNames(with(pick, paste0(pais[country], ifelse(country == "ecuador", " (pronóstico desde 2017)", paste0(" (ocultos ", from, "–", to, ")")))), pick$country)
on <- obs |> summarise(h = sum(h), .by = c(country, year)) |> mutate(pais = factor(lev[country], lev)); nm <- d4 |> summarise(h = sum(hom_pred), e = err(hom_pred, hom_obs), .by = c(country, year, m)) |> mutate(pais = factor(lev[country], lev))
t1 <- ggplot() + bands(lev) + geom_line(data = filter(nm, m == "B1"), aes(year, h / 1000, colour = m), linewidth = 3, alpha = 0.45) + geom_line(data = on, aes(year, h / 1000, colour = "Registradas"), linewidth = 0.9) + geom_point(data = on, aes(year, h / 1000, colour = "Registradas"), size = 1.2) +
  geom_line(data = filter(nm, m != "B1"), aes(year, h / 1000, colour = m, linetype = m), linewidth = 0.8) + cols + scale_linetype_manual(values = c(N = "22", A = "solid", D = "solid"), guide = "none") + facet_wrap(~pais, nrow = 1, scales = "free") + expand_limits(y = 0) +
  labs(title = "Muertes violentas por año: registradas y estimadas sin ver los años sombreados", subtitle = "Arriba: total nacional (miles). Abajo: error mediano por estado o departamento (%). Línea vertical: año de mayor cambio.\nLa regresión (franja verde) recibe el total nacional: arriba coincide con lo registrado por construcción. Todas las edades, fuera de muestra.", x = NULL, y = "miles de muertes violentas") + base + theme(legend.position = "bottom")
t2 <- ggplot(nm, aes(year, pmin(e, 100), colour = m)) + geom_line(linewidth = 0.8) + geom_point(size = 1) + cols + facet_wrap(~pais, nrow = 1, scales = "free_x") + scale_x_continuous(breaks = function(x) seq(ceiling(x[1] / 2) * 2, floor(x[2]), by = 2)) +
  labs(x = NULL, y = "error mediano por unidad (%)", caption = "Errores mayores de 100 % se dibujan en 100.") + base + theme(legend.position = "none", strip.text = element_blank())
gf("intl_dynamic_years_over_time_oos", patchwork::wrap_plots(t1, t2, ncol = 1, heights = c(1.25, 1)), 16, 8.5)

top <- dy |> filter(m == "A") |> summarise(h = sum(hom_obs), d = sum(d), unit_label = first(unit_label), .by = c(country, unit)) |> filter(d >= median(d), .by = country) |> slice_max(h / d, n = 1, by = country) |> left_join(pick, by = "country"); top <- top[match(pick$country, top$country), ]
l3 <- setNames(with(top, paste0(unit_label, " (", pais[country], ")\n", ifelse(country == "ecuador", "pronóstico desde 2017", paste0("ocultos ", from, "–", to)), "; ", num(100 * h / d), " % violentas")), top$country)
ot <- obs |> semi_join(top, by = c("country", "unit")) |> mutate(pais = factor(l3[country], l3)); et <- d4 |> semi_join(top, by = c("country", "unit")) |> mutate(pais = factor(l3[country], l3))
tx <- et |> semi_join(pick, by = c("country", "year")) |> mutate(e = 100 * (hom_pred / hom_obs - 1), t = paste0(c(N = "Sin pistas", A = "1", B1 = "2", D = "3")[m], ": ", ifelse(round(e) > 0, "+", ""), round(e), " %")) |> arrange(match(m, names(met))) |> summarise(t = paste0("Error en el año de mayor cambio\n", paste(t, collapse = "\n")), .by = pais)
cat("\n== most violent unit ==\n"); cat(paste(tx$pais, tx$t, sep = " | "), sep = "\n\n")
gf("intl_dynamic_years_top_unit_oos", ggplot() + bands(l3) + geom_line(data = ot, aes(year, h, colour = "Registradas"), linewidth = 0.9) + geom_point(data = ot, aes(year, h, colour = "Registradas"), size = 1.2) + geom_line(data = et, aes(year, hom_pred, colour = m, linetype = m), linewidth = 0.8) +
  geom_text(data = tx, aes(x = -Inf, y = Inf, label = t), hjust = -0.05, vjust = 1.1, size = 2.7, colour = "grey20", lineheight = 0.95) + cols + scale_linetype_manual(values = c(N = "22", A = "solid", B1 = "solid", D = "solid"), guide = "none") + scale_y_continuous(expand = expansion(mult = c(0.02, 0.3))) + facet_wrap(~pais, nrow = 1, scales = "free") + expand_limits(y = 0) +
  labs(title = "La unidad más violenta de cada país: registradas y estimadas sin ver los años sombreados", subtitle = "La de mayor proporción de muertes violentas en los años ocultos, entre las de tamaño mediano o mayor.\nLínea vertical: año de mayor cambio. Todas las edades, fuera de muestra.", x = NULL, y = "muertes violentas") + base + theme(legend.position = "bottom"), 16, 6)

# ---- 6.6 observed and estimated by unit: A, its 90 % interval as in 147, and the regression ----
sdl <- p147 |> filter(test %in% c("interior", "forward")) |> select(test, all_of(k4), sd_log); stopifnot(!anyNA(sdl$sd_log))
ll <- c(N = "Sin pistas del bloque", A = "Estados ocultos, por 15–44 años", B1 = "Regresión simple (+ total nacional)")
Q <- P |> filter(ages == "all", test %in% c("interior", "forward"), m %in% names(ll)) |> left_join(sdl, by = c("test", k4)) |> mutate(line = factor(ll[m], ll), h = intl_z90 * sqrt(sd_log^2 + intl_s_e^2 + 1 / hom_pred))
cat("\n== 6.6, share of the observed inside the band drawn ==\n"); show(Q |> filter(m == "A") |> summarise(inside = 100 * mean(abs(log(hom_obs / hom_pred)) <= h), .by = c(test, country)))
check_fig <- function(cc, u, pct, ncol, tit) { md <- dats[[paste(cc, "all")]]$dat |> mutate(unit = as.character(unit)) |> filter(unit %in% u); lv <- md$unit_label[match(u, md$unit)]; s <- if (pct) 100 else 1
  q <- Q |> filter(country == cc, unit %in% u) |> mutate(unit_label = factor(unit_label, lv), dv = if (pct) d else 1); md <- md |> mutate(unit_label = factor(unit_label, lv), dv = if (pct) d else 1)
  r <- q |> distinct(block) |> mutate(x0 = as.numeric(substr(block, 1, 4)) - 0.4, x1 = as.numeric(substr(block, 6, 9)) + 0.4); cl <- setNames(c("grey45", "#2a78d6", "#1baf7a"), ll)
  g <- ggplot() + geom_rect(data = r, aes(xmin = x0, xmax = x1, ymin = if (pct) 0 else -Inf, ymax = Inf), fill = "grey94") + geom_ribbon(data = filter(q, m == "A"), aes(year, ymin = s * hom_pred * exp(-h) / dv, ymax = s * hom_pred * exp(h) / dv, group = block), fill = "#2a78d6", alpha = 0.15) +
    geom_line(data = md, aes(year, s * .data$h / dv), colour = ink, linewidth = 0.35) + geom_point(data = md, aes(year, s * .data$h / dv), colour = ink, size = 1.1) + geom_line(data = q, aes(year, s * hom_pred / dv, colour = line, linetype = line, group = interaction(block, line)), linewidth = 0.65) +
    scale_colour_manual(values = cl, name = NULL) + scale_linetype_manual(values = setNames(c("22", "solid", "solid"), ll), name = NULL) + facet_wrap(~unit_label, ncol = ncol, scales = "free_y") +
    labs(title = tit, subtitle = paste0(if (pct) "Muertes violentas como % de las defunciones, escala logarítmica. " else "Muertes violentas por año. ", "Todas las edades, fuera de muestra. Negro: registrado.\nFranjas grises: años ocultos, cada una por separado. Banda azul: intervalo del 90 % de la estimación por 15–44 años."), x = NULL, y = NULL) + base + theme(legend.position = "top")
  if (pct) g + scale_y_log10(labels = scales::label_number(drop0trailing = TRUE, decimal.mark = ",")) else g + expand_limits(y = 0) + scale_y_continuous(labels = scales::label_number(big.mark = ".", decimal.mark = ",")) }
for (cc in names(pais)) gf(paste0(cc, "_predictive_check_oos"), check_fig(cc, as.character(cfg[[cc]]$fig_units), TRUE, 3, paste0(pais[[cc]], ": muertes violentas registradas y estimadas en los años ocultos")), 12, 7.5)
u4 <- dats[["brazil all"]]$dat |> summarise(s = sum(h) / sum(d), .by = unit) |> slice_max(s, n = 4) |> pull(unit) |> as.character()
gf("brazil_top4_observed_predicted_oos", check_fig("brazil", u4, FALSE, 2, "Brasil: los cuatro estados con mayor proporción de muertes violentas"), 11, 7)
cat("done\n")
