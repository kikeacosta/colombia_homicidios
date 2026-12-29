# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 115. Does the sex ratio at ages 15-44 improve the model of 65?
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# reads the tables written by 65 (section 5b); fits nothing. compares
#   S   sex ratio of all ages (the main model until December 2026)
#   Y   15-44 where there are ages, all ages elsewhere
#   SY  both
#   SYC both, with intervals that count the deaths that the two ratios share
#       and the victims of each unit: the main model
# in the hidden blocks (by block, by unit, with and without the cells read as
# gross errors, Valle 1959 among them) and in 1966-1978 (Policia, WHO total
# and the vital statistics of Santander and Norte de Santander, 1974-1975).
#
# the intervals of the change in error come from resampling whole units,
# because the years of a unit are not independent.
#
# the last part compares the main model with homicides registered in the vital
# statistics that it does not read (scripts 120 and 121).
#
# outputs  output/tables/backcast_external_checks.csv
#          output/tables/backcast_age_scores_{block,unit}.csv
#          output/tables/backcast_age_1966-1978_{checks,police}.csv
#          output/tables/backcast_age_{1969_step,bogota_1966-1971}.csv
#          figures/08_backcast/backcast_age_{error_by_unit,1966-1978}.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
suppressPackageStartupMessages(library(tidyverse))
options(width = 200)
rd <- function(f) read_csv(paste0("output/tables/", f), show_col_types = FALSE)
show <- function(x, d = 1) print(as.data.frame(mutate(x, across(where(is.double) & !any_of("year"), ~ round(.x, d)))), row.names = FALSE)
v <- rd("homicide_backcast_age_validation_predictions.csv") |> mutate(ape = abs(hom_pred / hom_obs - 1))
lab <- rd("homicide_backcast_dept_1915-2019.csv") |> distinct(unit, unit_label)

score <- function(z) z |> summarise(n = n(), error = 100 * median(ape), rmse_log = sqrt(mean(err_log^2)), bias_log = mean(err_log),
                                    # width of the 90 % interval: upper limit over lower limit
                                    total_bias = 100 * (sum(hom_pred) / sum(hom_obs) - 1),
                                    # log density of the error (0.03: error of the observation): high if exact and with the right width
                                    log_score = mean(dnorm(err_log, 0, sqrt(sd_log_share^2 + 0.03^2), log = TRUE)),
                                    coverage = 100 * mean(covered90), width = median(hom_pred_hi90 / hom_pred_lo90), .groups = "drop")

# 1. by block ====
# "with ages": unit-years of the block that have deaths of 15-44
sets <- bind_rows(
  v |> mutate(set = "all unit-years"),
  v |> filter(has_age) |> mutate(set = "with ages 15-44"),
  v |> filter(!has_age) |> mutate(set = "without ages 15-44")
)
by_block <- bind_rows(
  sets |> filter(!gross_error) |> group_by(block, set, national, inputs, model) |> score() |> mutate(gross_errors = "left out"),
  sets |> group_by(block, set, national, inputs, model) |> score() |> mutate(gross_errors = "included")
) |> arrange(gross_errors, block, set, inputs, national, model)

# change of the median error from S to Y and SY, units resampled
set.seed(115)
boot <- function(z, m, B = 1000) {
  w <- z |> select(unit, year, model, ape, covered90) |> pivot_wider(names_from = model, values_from = c(ape, covered90))
  x <- w[[paste0("ape_", m)]]; y <- w$ape_S
  cx <- w[[paste0("covered90_", m)]]; cy <- w$covered90_SY # the coverage is compared with SY
  g <- split(seq_along(x), w$unit)
  r <- replicate(B, { i <- unlist(g[sample.int(length(g), replace = TRUE)], use.names = FALSE)
    c(median(x[i]) - median(y[i]), mean(cx[i]), mean(cx[i]) - mean(cy[i]), median(x[i]) - median(w$ape_SY[i])) })
  d <- r[1, ]
  q <- function(k, p) 100 * unname(quantile(r[k, ], p))
  tibble(model = m, change = 100 * (median(x) - median(y)), change_lo90 = 100 * quantile(d, 0.05), change_hi90 = 100 * quantile(d, 0.95),
         coverage_lo90 = q(2, 0.05), coverage_hi90 = q(2, 0.95),
         coverage_vs_SY = 100 * (mean(cx) - mean(cy)), coverage_vs_SY_lo90 = q(3, 0.05), coverage_vs_SY_hi90 = q(3, 0.95),
         error_vs_SY = 100 * (median(x) - median(w$ape_SY)), error_vs_SY_lo90 = q(4, 0.05), error_vs_SY_hi90 = q(4, 0.95),
         units_better = sum(sapply(g, function(i) median(x[i]) < median(y[i]))), units = length(g))
}
# (the block 1946-1965 repeats the next two, and where every unit-year of a
# block has ages the two sets are the same)
key <- sets |> filter(!gross_error, inputs != "N", block != "1946-1965", set == "all unit-years" | (set == "with ages 15-44" & block == "1954-1965")) |> distinct(block, set, national, inputs)
chg <- pmap_dfr(key, function(block, set, national, inputs) {
  z <- sets[sets$block == block & sets$set == set & sets$national == national & sets$inputs == inputs & !sets$gross_error, ]
  bind_rows(boot(z, "Y"), boot(z, "SY"), boot(z, "SYC")) |> mutate(block = block, set = set, national = national, inputs = inputs, gross_errors = "left out")
})
by_block <- by_block |> left_join(chg, by = c("block", "set", "national", "inputs", "model", "gross_errors"))
write_csv(by_block |> mutate(across(where(is.double), ~ signif(.x, 5))), "output/tables/backcast_age_scores_block.csv")
cat("\n== median error (%), hidden blocks, all unit-years, cells read as gross errors left out ==\n")
wide <- function(z, x) z |> mutate(m = paste(inputs, model, sep = ".")) |> select(block, set, national, m, all_of(x)) |> pivot_wider(names_from = m, values_from = all_of(x))
lo <- by_block |> filter(gross_errors == "left out", set == "all unit-years" | block == "1954-1965")
show(wide(lo, "error")); cat("\n== coverage of the 90 % interval ==\n"); show(wide(lo, "coverage")); cat("\n== rmse, log ==\n"); show(wide(lo, "rmse_log"), 2)
cat("\n== width of the interval, upper over lower ==\n"); show(wide(lo, "width"), 2)
cat("\n== log score ==\n"); show(wide(lo, "log_score"), 2); cat("\n== bias of the total (%) ==\n"); show(wide(lo, "total_bias"))
cat("\n== change in the median error against S, 90 % interval over units ==\n"); show(chg |> relocate(block, set, national, inputs))

# 2. by unit ====
per <- c("1946-1953" = "1946-1965", "1954-1965" = "1946-1965", "1979-1984" = "1979-1984", "1985-1997" = "1985-2010", "1998-2010" = "1985-2010")
u0 <- v |> filter(block != "1946-1965")
by_unit <- bind_rows(
  u0 |> filter(!gross_error) |> mutate(period = block), # each block
  u0 |> filter(!gross_error, block != "1946-1953", has_age | block != "1954-1965") |> mutate(period = ifelse(block == "1954-1965", "1958-1965 (with ages)", paste0(per[block], " (with ages)"))),
  u0 |> filter(!gross_error) |> mutate(period = "five blocks")
) |>
  group_by(period, national, inputs, unit, model) |> score() |> left_join(lab, by = "unit") |> relocate(unit_label, .after = unit)
write_csv(by_unit |> mutate(across(where(is.double), ~ signif(.x, 5))), "output/tables/backcast_age_scores_unit.csv")
cat("\n== by unit, sex ratio only: median error (coverage) ==\n")
show(by_unit |> filter(inputs %in% c("N", "S"), national == "known", period %in% c("1958-1965 (with ages)", "1979-1984", "1985-2010 (with ages)")) |>
       mutate(z = sprintf("%.0f (%.0f)", error, coverage)) |> select(period, unit, model, inputs, z) |>
       pivot_wider(names_from = c(model, inputs), values_from = z))

# Valle 1959 and the other cells read as gross errors
cat("\n== Valle del Cauca, 1958-1965 ==\n")
show(v |> filter(block == "1954-1965", unit == "valle_del_cauca", inputs == "S", national == "known", has_age) |>
       select(model, year, hom_obs, hom_pred, gross_error) |> pivot_wider(names_from = model, values_from = hom_pred), 0)
cat("\n== 1954-1965 with and without the cells read as gross errors ==\n")
show(by_block |> filter(block == "1954-1965", inputs == "S", set != "without ages 15-44") |> select(gross_errors, set, national, model, n, error, rmse_log, coverage), 2)

# 3. 1966-1978 ====
g <- rd("homicide_backcast_age_gap_readings.csv")
# registered deaths: homicide and legal intervention + undetermined intent.
# Anuario Estadistico de Santander 1974-1975, pp. 54 and 57, and de Norte de
# Santander 1974-1975, pp. 35 and 38 (read on the page; rows add up).
vit <- tribble(~unit, ~year, ~hom_vital,
               "santander", 1974, 384 + 98, "santander", 1975, 420 + 43,
               "norte_de_santander", 1974, 207 + 94, "norte_de_santander", 1975, 207 + 34)
chk <- g |> inner_join(vit, by = c("unit", "year")) |>
  mutate(dif_pct = 100 * (hom_pred / hom_vital - 1), inside90 = hom_vital >= hom_pred_lo90 & hom_vital <= hom_pred_hi90)
write_csv(chk |> mutate(across(where(is.double), ~ signif(.x, 5))), "output/tables/backcast_age_1966-1978_checks.csv")
cat("\n== Santander and Norte de Santander, 1974-1975, against the vital statistics ==\n")
show(chk |> mutate(z = sprintf("%.0f (%.0f-%.0f) %+.0f%%", hom_pred, hom_pred_lo90, hom_pred_hi90, dif_pct)) |>
       select(inputs, model, unit, year, z) |> pivot_wider(names_from = c(unit, year), values_from = z))
cat("\n== mean absolute difference ==\n"); show(chk |> summarise(mad = mean(abs(dif_pct)), inside = sum(inside90), .by = c(inputs, model)))

# the Policia against the readings that do not use it, whole country
nat <- g |> summarise(hom = sum(hom_pred), policia = sum(hom_policia), .by = c(model, inputs, year)) |> mutate(ratio = policia / hom)
cat("\n== Policia over the model without the Policia, whole country ==\n")
show(nat |> filter(inputs %in% c("N", "S", "SW")) |> mutate(m = paste(inputs, model, sep = ".")) |> select(year, m, ratio) |> pivot_wider(names_from = m, values_from = ratio), 2)
cat("\n== homicides, whole country ==\n")
who <- rd("homicide_backcast_national.csv") |> select(year, WHO = hom_who, Policia = hom_policia)
show(nat |> mutate(m = paste(inputs, model, sep = ".")) |> filter(inputs %in% c("N", "S", "SP", "SW", "SPW")) |> select(year, m, hom) |>
       pivot_wider(names_from = m, values_from = hom) |> left_join(who, by = "year") , 0)
# step of 1969 by unit: change in the log ratio Policia / reading from 1966-68 to 1969-71
pol <- g |> filter(inputs == "SW", year %in% 1966:1971) |>
  mutate(late = year >= 1969) |> summarise(r = mean(log(hom_policia / hom_pred)), .by = c(model, unit, late))
pol <- pol |> pivot_wider(names_from = late, values_from = r, names_prefix = "late_") |>
  transmute(model, unit, police_over_model_1966_68 = exp(late_FALSE), police_over_model_1969_71 = exp(late_TRUE), step = exp(late_TRUE - late_FALSE))
write_csv(pol |> mutate(across(where(is.double), ~ signif(.x, 4))), "output/tables/backcast_age_1966-1978_police.csv")
cat("\n== step of the Policia in 1969, by unit ==\n"); show(pol |> pivot_wider(names_from = model, values_from = -c(model, unit)), 2)
cat("\n== 1966-78, mean sd of the log share by inputs ==\n")
show(g |> summarise(sd = mean(sd_log_share), .by = c(model, inputs)) |> pivot_wider(names_from = model, values_from = sd), 3)

# could the homicides of the whole country have fallen in 1969 as much as the
# Policia says (-37 %)? this uses only deaths by sex at 15-44: from the
# violent share of 1968 (WHO), the ratio men / women that 1969 would have if
# the homicides had followed the Policia and the non-violent ratio had not
# changed, against the observed one
y <- rd("deaths_15_44_unit_year_1923-2019.csv") |> summarise(m = sum(dm_15_44), f = sum(df_15_44), .by = year)
a <- rd("homicide_share_15_44_national.csv") |> select(year, vm = hom_male_15_44, vf = hom_female_15_44)
z68 <- y |> left_join(a, by = "year") |> filter(year == 1968)
z69 <- y |> filter(year == 1969)
r0 <- (z68$m - z68$vm) / (z68$f - z68$vf) # non-violent ratio in 1968
fall <- with(who, Policia[year == 1969] / Policia[year == 1968])
nv <- z69$m + z69$f - fall * (z68$vm + z68$vf)
step69 <- tibble(ratio_1968 = z68$m / z68$f, ratio_1969 = z69$m / z69$f, policia_1969_over_1968 = fall, nonviolent_ratio_1968 = r0,
                 ratio_1969_if_policia = (nv * r0 / (1 + r0) + fall * z68$vm) / (nv / (1 + r0) + fall * z68$vf),
                 nonviolent_ratio_1969_needed = (z69$m - fall * z68$vm) / (z69$f - fall * z68$vf))
write_csv(step69 |> mutate(across(everything(), ~ signif(.x, 4))), "output/tables/backcast_age_1969_step.csv")
cat("\n== the step of 1969 and the national ratio men / women at 15-44 ==\n"); show(step69, 3)

# national vital statistics of 1973 and 1978, which the model does not use
# (causes 148 + 149, DANE 1970-1978, cuadro 6; 1978 is an incomplete year)
n7378 <- read_csv("data_input/historical/dane_defunciones_1970_1978_cuadro06_causas_edad_1973_1978.csv", show_col_types = FALSE) |>
  filter(cause_code %in% c("148", "149"), age == "all", year %in% c(1973, 1978)) |> summarise(vital = sum(total), .by = year)
cat("\n== whole country, 1973 and 1978, against the vital statistics ==\n")
show(nat |> filter(inputs %in% c("SW", "SPW")) |> inner_join(n7378, by = "year") |> transmute(year, inputs, model, hom, vital, policia, dif_pct = 100 * (hom / vital - 1)))
# Bogota: vital statistics (Anuario Estadistico de Bogota 1970-1971, p. 49 of
# the volume; undetermined intent is a separate cause only from 1968)
# against the Policia
bog <- tibble(year = 1966:1971, homicide = c(327, 334, 212, 202, 312, 356), undetermined = c(NA, NA, 190, 282, 283, 307)) |>
  mutate(vital = homicide + coalesce(undetermined, 0),
         policia = unlist(readxl::read_excel("data_input/historical/Homicidio 1962-2002 por depto de Polic\u00eda_v1.xlsx", sheet = "Tabla_ancha") |>
                            filter(grepl("Bogot", Jurisdiccion)) |> select(all_of(as.character(1966:1971)))))
stopifnot(!anyNA(bog$policia), nrow(bog) == 6)
write_csv(bog, "output/tables/backcast_age_bogota_1966-1971.csv")
cat("\n== Bogota, 1966-1971 ==\n"); show(bog, 0)

# 4. homicides that the model does not read ====
# a part of the unit (Bogota, Risaralda) or of the convention (Valle 1977:
# code 148 alone) gives a lower limit, not a value to match
h <- "data_input/historical/"
ann <- read_csv(paste0(h, "dane_anuarios_dept_homicidios_1966_1977.csv"), show_col_types = FALSE) |>
  filter(causa %in% c("148", "149")) |> rename(year = anio) |> summarise(vital = sum(total), .by = c(unidad, year))
new <- read_csv(paste0(h, "dane_homicidios_1950_1961_nuevos.csv"), show_col_types = FALSE) |>
  filter(nivel == "departamental") |> transmute(unidad, year = anio, vital = total)
where <- c("Bogot\u00e1" = "cundinamarca", "Risaralda" = "caldas", "Santander" = "santander", "Norte de Santander" = "norte_de_santander",
           "Valle del Cauca" = "valle_del_cauca", "Tolima" = "tolima")
ext <- bind_rows(new, ann) |>
  mutate(unit = unname(where[unidad]), covers = ifelse(unidad %in% c("Bogot\u00e1", "Risaralda") | (unidad == "Valle del Cauca" & year == 1977), "part", "whole")) |>
  left_join(rd("homicide_backcast_dept_1915-2019.csv") |> select(unit, year, hom_est, hom_lo90, hom_hi90, hom_policia, hom_anuario_read = hom_anuario), by = c("unit", "year")) |>
  left_join(rd("homicide_backcast_age_dept_1915-2019.csv") |> filter(model == "S") |> select(unit, year, hom_est_S = hom_est), by = c("unit", "year")) |>
  mutate(dif_pct = ifelse(covers == "whole", 100 * (hom_est / vital - 1), NA), inside90 = ifelse(covers == "whole", vital >= hom_lo90 & vital <= hom_hi90, vital <= hom_hi90))
stopifnot(!anyNA(ext$unit), !anyNA(ext$hom_est), nrow(ext) == 14)
write_csv(ext |> mutate(across(where(is.double) & !any_of("year"), ~ signif(.x, 5))), "output/tables/backcast_external_checks.csv")
cat("\n== homicides that the model does not read ==\n"); show(ext, 0)

# 5. figures ====
base <- theme_minimal(base_size = 10) +
  theme(panel.grid.minor = element_blank(), panel.grid.major = element_line(colour = "grey92", linewidth = 0.3), legend.position = "top",
        legend.title = element_blank(), strip.text = element_text(face = "bold", hjust = 0), plot.title = element_text(face = "bold"),
        plot.title.position = "plot", plot.caption = element_text(colour = "grey40", hjust = 0))
mod_lab <- c(S = "Todas las edades (modelo anterior)", SYC = "Todas las edades + 15-44 años")
mod_col <- c("Todas las edades (modelo anterior)" = "#2a78d6", "Todas las edades + 15-44 años" = "#eb6834")
per_lab <- c("1958-1965 (with ages)" = "1958-1965 (años con edad)", "1979-1984" = "1979-1984", "1985-2010 (with ages)" = "1985-2010")
f1 <- by_unit |> filter(inputs == "S", national == "known", model %in% names(mod_lab), period %in% names(per_lab)) |>
  mutate(modelo = factor(mod_lab[model], mod_lab), periodo = factor(per_lab[period], per_lab))
ord <- f1 |> filter(period == "1958-1965 (with ages)", model == "S") |> arrange(error) |> pull(unit_label)
p1 <- ggplot(f1 |> mutate(unit_label = factor(unit_label, ord)), aes(error, unit_label)) +
  geom_line(aes(group = unit_label), colour = "grey75", linewidth = 0.8) +
  geom_point(aes(colour = modelo, shape = modelo), size = 2.4) +
  scale_colour_manual(values = mod_col) + scale_shape_manual(values = c(16, 17)) +
  scale_x_continuous(limits = c(0, NA), labels = \(x) paste0(x, " %")) + facet_wrap(~periodo, scales = "free_x") +
  labs(title = "Error al predecir homicidios ocultos, por unidad, con y sin la edad de las defunciones",
       subtitle = "Error absoluto mediano de los años ocultos. Unidades ordenadas por el error del modelo anterior en 1958-1965. La escala cambia entre paneles.",
       x = NULL, y = NULL,
       caption = "Predicción con la razón de sexos de las defunciones, sin homicidios ni Policía en el bloque. Sin las celdas de los anuarios leídas como error (Valle 1959).") + base
ggsave("figures/08_backcast/backcast_age_error_by_unit.png", p1, w = 11, h = 5.6, bg = "white", dpi = 160)

lin <- c(S = "Todas las edades, con Policía (modelo anterior)", SYC = "Todas las edades + 15-44, con Policía", SYw = "Todas las edades + 15-44, sin Policía")
g2 <- g |> filter((model %in% c("S", "SYC") & inputs == "SPW") | (model == "SYC" & inputs == "SW")) |>
  mutate(linea = factor(lin[ifelse(inputs == "SW", "SYw", model)], lin))
two <- c(santander = "Santander", norte_de_santander = "Norte de Santander")
f2 <- bind_rows(g2 |> summarise(hom_pred = sum(hom_pred), .by = c(linea, year)) |> mutate(panel = "Colombia"),
                g2 |> filter(unit %in% names(two)) |> transmute(linea, year, hom_pred, hom_pred_lo90, hom_pred_hi90, panel = two[unit]))
pt <- bind_rows(who |> filter(year %in% 1966:1978) |> transmute(year, panel = "Colombia", `Estadísticas vitales` = WHO, `Policía` = Policia),
                g |> filter(unit %in% names(two), model == "S", inputs == "S") |> left_join(vit, by = c("unit", "year")) |>
                  transmute(year, panel = two[unit], `Estadísticas vitales` = hom_vital, `Policía` = hom_policia)) |>
  pivot_longer(-c(year, panel), names_to = "fuente", values_to = "n") |> filter(!is.na(n))
lev <- c("Colombia", unname(two))
p2 <- ggplot(f2 |> mutate(panel = factor(panel, lev)), aes(year)) +
  geom_ribbon(data = \(d) d |> filter(linea == lin[["SYC"]], !is.na(hom_pred_lo90)), aes(ymin = hom_pred_lo90, ymax = hom_pred_hi90), fill = "#eb6834", alpha = 0.15) +
  geom_line(aes(y = hom_pred, colour = linea, linetype = linea), linewidth = 0.7) +
  geom_point(data = pt |> mutate(panel = factor(panel, lev)), aes(y = n, shape = fuente), size = 1.9, colour = "grey15") +
  scale_colour_manual(values = c("#2a78d6", "#eb6834", "#eb6834")) + scale_linetype_manual(values = c("solid", "solid", "22")) +
  scale_shape_manual(values = c("Estadísticas vitales" = 16, "Policía" = 2)) + scale_y_continuous(limits = c(0, NA), labels = scales::label_number(big.mark = ".", decimal.mark = ",")) +
  scale_x_continuous(breaks = seq(1966, 1978, 3)) + facet_wrap(~panel, scales = "free_y") +
  guides(colour = guide_legend(nrow = 3), linetype = guide_legend(nrow = 3), shape = guide_legend(nrow = 2)) +
  labs(title = "Homicidios registrados en 1966-1978: estimaciones, Policía y estadísticas vitales",
       subtitle = "Las tres estimaciones usan el total nacional de la OMS. Banda: intervalo de 90 % del modelo principal (línea naranja continua).", x = NULL, y = NULL,
       caption = "Estadísticas vitales: OMS para Colombia; anuarios de Santander y de Norte de Santander 1974-1975 (homicidio, intervención legal e intención ignorada).") + base
ggsave("figures/08_backcast/backcast_age_1966-1978.png", p2, w = 11, h = 5, bg = "white", dpi = 160)
