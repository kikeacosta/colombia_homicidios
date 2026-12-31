# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 124. One rule for the under-registration of violent deaths: comparison of
#      the options, 1950-2023
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# Until 2026-12-29, 42 and 67 took violent deaths from registered to total with
# different rules. This script splits the difference between the two national
# series into its parts, collects the evidence on each rule and computes what
# each option does to the violent deaths, the rates and the life expectancy.
# The user chose "combinada" (option C) that day and 30, 42, 47, 50 and 53
# apply it through 48. The previous rule (actual_42) is therefore rebuilt here
# from the registered deaths, the MSE and the external counts, and the script
# stops if 42 and 47 do not give back "combinada". Run it after 42.
#
# options (V = registered violent deaths of 40: homicide, undetermined intent
# and legal intervention, by year, sex and age; f = national factor of 67,
# sum(H C^-theta) / sum(H) over the 15 units, 1 from 1998)
#   registro    V, nothing added (reference)
#   actual_42   (the rule before 2026-12-29) V + MSE homicides above V + disappearances (1985-2018) + the
#               floors of 47 (Policia; Romero-Prieto and Meisel-Roca, RM,
#               here without the suicides of their figure in every option)
#   regla_67    V x f and nothing else
#   combinada   max(V x f, MSE homicides) by year, sex and age +
#               disappearances, and the floors of 47 as floors of the result:
#               each death is added once
# contrasts, not proposed
#   suma                 V x f + everything 42 adds (counts deaths twice)
#   combinada_t_lo/_hi   combinada with the ends of the 95 % interval of theta
#   combinada_sin_rm     combinada without the floor of RM
#   theta_1              V / C, violent deaths missed like any other
#   combinada_theta_1    combinada with theta = 1
# Armero (1985) is a disaster, not violence: it stays in e0 in every option but
# is not in the violent deaths. f is the same for every sex and age. Rates and
# e0 use the WPP population of 42; the life table is that of 42. Under five the
# total is that of 42 (it includes crisis).
#
# inputs   output/tables/: mortality_adjusted_components_1950-2023.csv and
#          mortality_adjusted_summary.csv (42), deaths_components_registered_
#          1950-2023.csv (40), deaths_expected_wpp_mse_1950-2023.csv (27),
#          crisis_deaths_1950-2023.csv (47), homicide_total_dept_1950-2019.csv
#          and homicide_total_national_1950-2019.csv (67),
#          homicide_underreg_theta.csv (67), completeness_ggb.csv (10),
#          completeness_ddm.csv (18), completeness_empirical_dept_1985-2023.csv
#          (33), mse_departments_1985-2018.csv (51),
#          dept_violent_deaths_series_1923-2023.csv (53)
#          output/deaths_pop_munic_1985_2023.csv.gz (11)
#          Policia 1962-2002 (xlsx) and romero_meisel_2019 (csv)
# outputs  output/tables/violent_underreg_options.csv    options by year and period
#          output/tables/violent_underreg_evidence.csv   decomposition, evidence, units
#          output/tables/violent_underreg_option_c_steps.csv   option C (chosen on 2026-12-29), step by step by year
#          figures/06_components/violent_underreg_options.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls())
source("code/48_violent_rule.R")
source("code/00_setup.R")
set.seed(124)
tb <- function(f, ...) read_csv(file.path("output/tables", f), show_col_types = FALSE, ...)
show <- function(title, x, d = 2) { cat("\n==", title, "==\n"); print(as.data.frame(x |> mutate(across(where(is.double), ~ round(.x, d)))), row.names = FALSE) }
norm_name <- function(x) gsub("[ _]+", "_", trimws(tolower(stringi::stri_trans_general(x, "Latin-ASCII"))))
breaks <- c(1949, 1961, 1968, 1977, 1984, 1997, 2018, 2023)
per_of <- function(y) cut(y, breaks, labels = paste0(head(breaks, -1) + 1, "-", breaks[-1])) |> as.character()

# ---- inputs, by year, sex and age --------------------------------------------
a42 <- tb("mortality_adjusted_components_1950-2023.csv")
d <- a42 |> select(year, sex, age, pop, mx_natural, mx_other_external, mx_violent, mx_crisis, mx_total) |>
  left_join(tb("deaths_components_registered_1950-2023.csv") |> select(year, sex, age, v = violent), by = c("year", "sex", "age")) |>
  left_join(tb("deaths_expected_wpp_mse_1950-2023.csv") |> select(year, sex, age, mse_hom, hom_excess, dsp), by = c("year", "sex", "age")) |>
  left_join(tb("crisis_deaths_1950-2023.csv") |> transmute(year, sex, age, extra47 = police + violencia, armero, crisis), by = c("year", "sex", "age"))
stopifnot(!anyNA(d), max(abs(d$crisis - d$extra47 - d$armero)) < 1e-6)
u67 <- tb("homicide_total_dept_1950-2019.csv")
n67 <- tb("homicide_total_national_1950-2019.csv")
f_pol <- list.files("data_input/historical", pattern = "^Homicidio 1962-2002.*xlsx$", full.names = TRUE)
pol_raw <- read_excel(f_pol[1], sheet = 1) |> pivot_longer(-Jurisdiccion, names_to = "year", values_to = "n") |> mutate(year = as.integer(year))
floors <- tibble(year = 1950:2023) |>
  left_join(pol_raw |> filter(Jurisdiccion == "TOTAL") |> select(year, pol = n), by = "year") |>
  left_join(violent_rm_floor() |> select(year, rm), by = "year") |>
  mutate(across(c(pol, rm), ~ replace_na(.x, 0)))
# the floors as 47 applied them under the previous rule (over V + MSE)
d <- d |> left_join(floors, by = "year") |> mutate(t0 = sum(v + hom_excess + dsp), police = pmax(pol - t0, 0) * v / sum(v), violencia = pmax(rm - pmax(t0, pol), 0) * v / sum(v), .by = year) |>
  select(-pol, -rm, -t0)

# ---- theta: estimate of 67 and its error -------------------------------------
# 67 averages three slopes, one per completeness measure, on the same 23
# departments, so their errors are not independent: departments are resampled
# and the average recomputed. Two definitions of the registered deaths.
th67 <- tb("homicide_underreg_theta.csv")
theta67 <- th67 |> filter(level == "department", per == "1985-1997") |> pull(slope) |> mean()
# theta actually behind the published factor of 67
fac <- function(theta) u67 |> summarise(f = sum(hom_reg * if_else(year <= 1997, completeness_index, 1)^(-theta)) / sum(hom_reg), .by = year)
fac0 <- function(theta) { r <- fac(theta); setNames(r$f, r$year)[as.character(1950:2023)] |> replace_na(1) |> unname() }
stopifnot(max(abs(fac(theta67)$f - n67$factor_central[match(fac(theta67)$year, n67$year)])) < 1e-8)

pol_code <- c(antioquia = "05", uraba = "05", metropolitana_medellin = "05", atlantico = "08", bolivar = "13", boyaca = "15",
              caldas = "17", caqueta = "18", cauca = "19", cesar = "20", cordoba = "23", cundinamarca = "25",
              metropolitana_bogota = "25", choco = "27", huila = "41", guajira = "44", magdalena = "47", meta = "50",
              narino = "52", norte_de_santander = "54", quindio = "63", risaralda = "66", santander = "68", sucre = "70",
              tolima = "73", valle = "76", metropolitana_cali = "76")   # as in 67: Bogota with Cundinamarca, no territories
pool <- function(cod) { cod <- sprintf("%02d", as.integer(cod)); if_else(cod == "11", "25", cod) }
per_t <- function(y) if_else(y <= 1997, "1985-1997", "1998-2002")
pold <- pol_raw |> mutate(cod = unname(pol_code[norm_name(Jurisdiccion)])) |> filter(!is.na(cod), year >= 1985) |>
  summarise(pol = sum(n, na.rm = TRUE), .by = c(cod, year))
mun <- read_csv("output/deaths_pop_munic_1985_2023.csv.gz", show_col_types = FALSE)
evd <- mun |> mutate(cod = pool(cod_dpto)) |>
  summarise(viol = sum(dx_homicide + dx_undetermined + dx_legal), hom = sum(dx_homicide), .by = c(cod, year))
cmp <- bind_rows(
  tb("completeness_ggb.csv") |> filter(sex == "m", period %in% c("1985-1995", "1995-2005")) |>
    transmute(measure = "GGB (10)", cod = pool(cod_dpto), per = if_else(period == "1985-1995", "1985-1997", "1998-2002"), completeness),
  tb("completeness_ddm.csv") |> filter(sex == "m", window %in% c("1985-1993", "1993-2005")) |>
    transmute(measure = "DDM (18)", cod = pool(cod), per = if_else(window == "1985-1993", "1985-1997", "1998-2002"), completeness = ggbseg),
  tb("completeness_empirical_dept_1985-2023.csv") |>
    filter(sex == "m", variant == "non_violent", model == 1, q5_source == "DANE-ENDS", year <= 2002, !is.na(suppressWarnings(as.integer(cod)))) |>
    transmute(measure = "Adair-Lopez (33)", cod = pool(cod), per = per_t(year), completeness)) |>
  summarise(x = -log(pmin(mean(completeness), 1)), .by = c(measure, cod, per))
wide <- cmp |> pivot_wider(names_from = measure, values_from = x)
meas <- unique(cmp$measure)
slope <- function(y, X) { yc <- y - mean(y); Xc <- X - rep(colMeans(X), each = nrow(X)); mean(colSums(Xc * yc) / colSums(Xc^2)) }   # X: matrix, one column per measure
boot <- function(dat, B = 4000) {
  y <- dat$y; X <- as.matrix(dat[meas]); n <- length(y)
  b <- replicate(B, { i <- sample(n, replace = TRUE); slope(y[i], X[i, , drop = FALSE]) })
  jk <- vapply(seq_len(n), function(i) slope(y[-i], X[-i, , drop = FALSE]), 0)
  tibble(n = n, theta = slope(y, X), se = sd(b), lo = quantile(b, .025), hi = quantile(b, .975), jk_min = min(jk), jk_max = max(jk))
}
pe <- inner_join(pold, evd, by = c("cod", "year")) |> mutate(per = per_t(year)) |>
  summarise(across(c(pol, viol, hom), sum), .by = c(cod, per)) |> inner_join(wide, by = c("cod", "per"))
# the same regression with the conflict deaths the MSE finds outside the
# registry, instead of the Policia: log((V + added) / V) on -log(completeness)
msd <- tb("mse_departments_1985-2018.csv", col_types = cols(cod = "c")) |> filter(cod != "9X") |> mutate(cod = pool(cod)) |>
  summarise(hx = sum(hom_excess), dsp = sum(dsp), .by = c(cod, year)) |>
  inner_join(evd, by = c("cod", "year")) |> filter(year <= 2002) |> mutate(per = per_t(year)) |>
  summarise(across(c(hx, dsp, viol), sum), .by = c(cod, per)) |> inner_join(wide, by = c("cod", "per")) |> semi_join(pe, by = "cod")
test <- function(dat, y, name) dat |> mutate(y = {{ y }}) |> group_by(per) |> group_modify(~ boot(.x)) |> ungroup() |> mutate(item = name, .before = 1)
theta_ev <- bind_rows(
  test(pe, log(pol / viol), "Policía / EEVV (homicidio + indeterminada + legal), como en 67"),
  test(pe, log(pol / hom), "Policía / EEVV (solo homicidio)"),
  test(msd, log((viol + hx + dsp) / viol), "(EEVV + faltantes del MSE) / EEVV"))
show("theta: slope on -log(completeness), mean of three measures, departments resampled", theta_ev, 3)
main <- theta_ev |> filter(per == "1985-1997") |> slice(1)
stopifnot(abs(main$theta - theta67) < 1e-6)
theta_lo <- main$lo; theta_hi <- main$hi

# the jump of 1998, with the Policia as yardstick: EEVV / Policia before and
# after in departments with poor and good registration
jump <- inner_join(pold, evd, by = c("cod", "year")) |> filter(year %in% 1995:2000) |>
  inner_join(wide |> filter(per == "1985-1997") |> transmute(cod, c = exp(-rowMeans(pick(all_of(meas))))), by = "cod") |>
  mutate(grupo = if_else(c < 0.7, "completitud < 0,7", "completitud >= 0,7"), side = if_else(year <= 1997, "a", "b")) |>
  summarise(cc = weighted.mean(c, viol), n = n_distinct(cod), across(c(pol, viol), sum), .by = c(grupo, side)) |>
  pivot_wider(names_from = side, values_from = c(pol, viol, cc, n)) |>
  transmute(grupo, departamentos = n_a, c = cc_a, eevv = viol_b / viol_a, policia = pol_b / pol_a, relativo = eevv / policia,
            esperado_theta = c^(-theta67), esperado_theta1 = 1 / c) |>
  mutate(theta_implicita = log(max(relativo) / min(relativo)) / log(max(c) / min(c)))   # poor against good registration
show("1995-97 to 1998-2000: change of the EEVV and of the Policia", jump)

# ---- options -----------------------------------------------------------------
option <- function(theta, mse = "max", floor_rm = TRUE, floor_pol = TRUE) {
  f <- tibble(year = 1950:2023, f = fac0(theta))
  x <- d |> left_join(f, by = "year") |>
    mutate(base = switch(mse, none = v * f, max = pmax(v * f, v + hom_excess) + dsp, sum = v * f + hom_excess + dsp))
  x |> left_join(floors, by = "year") |>
    mutate(tot = sum(base), fl = pmax(if (floor_pol) pol else 0, if (floor_rm) rm else 0),
           extra = pmax(fl - tot, 0) * v / sum(v), .by = year) |>
    transmute(year, sex, age, base, extra)
}
opts <- list(
  registro = option(0, "none", FALSE, FALSE), actual_42 = option(0), regla_67 = option(theta67, "none", FALSE, FALSE), combinada = option(theta67),
  suma = option(theta67, "sum", FALSE, FALSE) |> left_join(d |> select(year, sex, age, police, violencia), by = c("year", "sex", "age")) |>
    mutate(extra = police + violencia) |> select(-police, -violencia),
  combinada_t_lo = option(theta_lo), combinada_t_hi = option(theta_hi), combinada_sin_rm = option(theta67, floor_rm = FALSE),
  theta_1 = option(1, "none", FALSE, FALSE), combinada_theta_1 = option(1))
# the option chosen has to give back 42 + 47, cell by cell
chk <- opts$combinada |> left_join(d, by = c("year", "sex", "age"))
stopifnot(max(abs(chk$base - chk$mx_violent * chk$pop)) < 1e-6 * max(chk$pop), max(abs(chk$extra - chk$extra47)) < 1e-6)
cat("\n42 and 47 apply option C: violent and crisis deaths equal by year, sex and age\n")

src42 <- parse("code/42_mortality_components_adjusted.R")   # the life table of 42, not a copy
for (e in src42) if (is.call(e) && identical(e[[1]], as.name("<-")) && identical(e[[2]], as.name("lifetable"))) eval(e)
e0_of <- function(x) x |> arrange(year, sex, age) |> summarise(e0 = lifetable(age, mx, first(sex))$ex[1], .by = c(year, sex)) |>
  pivot_wider(names_from = sex, values_from = e0, names_prefix = "e0_")
annual <- imap_dfr(opts, function(o, nm) {
  x <- d |> left_join(o, by = c("year", "sex", "age")) |>
    mutate(mx = if_else(age < 5, mx_total - mx_crisis, mx_natural + mx_other_external + base / pop) + (extra + armero) / pop, dv = base + extra)
  x |> summarise(muertes = sum(dv), hombres = sum(dv[sex == "m"]), mujeres = sum(dv[sex == "f"]), pop = sum(pop), pop_m = sum(pop[sex == "m"]), pop_f = sum(pop[sex == "f"]), .by = year) |>
    left_join(e0_of(x), by = "year") |> mutate(opcion = nm, .before = 1)
})
s42 <- tb("mortality_adjusted_summary.csv") |> filter(series == "Ajustada por componentes") |> select(year, sex, e0) |> pivot_wider(names_from = sex, values_from = e0)
z <- annual |> filter(opcion == "combinada") |> left_join(s42, by = "year")
stopifnot(max(abs(z$e0_m - z$m), abs(z$e0_f - z$f)) < 1e-6)
agg <- function(x) x |> summarise(across(c(muertes, hombres, mujeres, pop, pop_m, pop_f), sum), across(c(e0_m, e0_f), mean), .by = c(opcion, periodo)) |>
  mutate(tasa = 1e5 * muertes / pop, tasa_m = 1e5 * hombres / pop_m, tasa_f = 1e5 * mujeres / pop_f)
fin <- function(x) x |> mutate(ref = muertes[opcion == "actual_42"], rm_ = e0_m[opcion == "actual_42"], rf_ = e0_f[opcion == "actual_42"], .by = periodo) |>
  transmute(periodo, opcion, muertes, hombres, mujeres, tasa, tasa_m, tasa_f, e0_m, e0_f,
            cambio_pct_vs_42 = 100 * (muertes / ref - 1), cambio_e0_m = e0_m - rm_, cambio_e0_f = e0_f - rf_)
by_per <- annual |> mutate(periodo = per_of(year)) |> agg() |> fin()
by_year <- annual |> mutate(periodo = as.character(year)) |> agg() |> fin()
write_csv(bind_rows(by_per |> mutate(nivel = "periodo", .before = 1), by_year |> mutate(nivel = "año", .before = 1)) |> mutate(across(where(is.double), ~ round(.x, 4))),
          "output/tables/violent_underreg_options.csv")
for (v in c("muertes", "tasa", "e0_m", "e0_f", "cambio_pct_vs_42", "cambio_e0_m", "cambio_e0_f"))
  show(v, by_per |> select(periodo, opcion, all_of(v)) |> pivot_wider(names_from = periodo, values_from = all_of(v)), if (v == "muertes") 0 else if (grepl("e0", v)) 2 else 1)
pk <- function(o) by_year |> filter(opcion == o) |> slice_max(abs(cambio_e0_m), n = 3) |> select(periodo, opcion, cambio_pct_vs_42, cambio_e0_m, cambio_e0_f)
show("years with the largest change in e0 of men against 42", bind_rows(pk("registro"), pk("regla_67"), pk("combinada")))
show("combinada against 42, by year (only where it changes)", by_year |> filter(opcion == "combinada", abs(cambio_pct_vs_42) > 0.05) |> select(periodo, muertes, cambio_pct_vs_42, cambio_e0_m, cambio_e0_f))

# ---- option C step by step, by year ------------------------------------------
steps <- d |> left_join(tibble(year = 1950:2023, factor_theta = fac0(theta67)), by = "year") |>
  mutate(s1 = v * factor_theta, s2 = pmax(s1, v + hom_excess)) |>
  summarise(registradas = sum(v), factor_theta = first(factor_theta), suma_theta = sum(s1 - v), homicidios_conflicto_mse = sum(mse_hom),
            suma_conflicto = sum(s2 - s1), desapariciones = sum(dsp), .by = year) |>
  mutate(antes_del_piso = registradas + suma_theta + suma_conflicto + desapariciones) |> left_join(floors, by = "year") |>
  mutate(suma_piso = pmax(pmax(pol, rm) - antes_del_piso, 0), total_c = antes_del_piso + suma_piso,
         piso_que_actua = case_when(suma_piso == 0 ~ "ninguno", rm >= pol ~ "Romero-Meisel", TRUE ~ "Policía"),
         policia = na_if(pol, 0), romero_meisel = na_if(rm, 0)) |>
  left_join(annual |> filter(opcion == "actual_42") |> select(year, total_actual = muertes), by = "year")
stopifnot(max(abs(steps$total_c - annual$muertes[annual$opcion == "combinada"])) < 1e-6)
steps <- steps |> select(year, registradas, factor_theta, suma_theta, homicidios_conflicto_mse, suma_conflicto, desapariciones, antes_del_piso,
                         policia, romero_meisel, piso_que_actua, suma_piso, total_c, total_actual)
write_csv(steps |> mutate(across(where(is.double), ~ round(.x, 4))), "output/tables/violent_underreg_option_c_steps.csv")
show("option C step by step", steps |> filter(year %in% c(1958, 1967, 1975, 1980, 1983, 1990, 1997, 2002, 2020)), 3)
show("years in which each floor acts", steps |> summarise(anios = paste(year, collapse = " "), .by = piso_que_actua))
show("cells where the conflict homicides exceed V x f", d |> left_join(tibble(year = 1950:2023, f = fac0(theta67)), by = "year") |> filter(year %in% c(1990, 2002), v + hom_excess > v * f) |>
       transmute(year, sex, age, v, vf = v * f, mse_hom, dsp), 1)

# ---- difference between the two national series, split exactly ---------------
dec <- d |> summarise(across(c(v, hom_excess, dsp, police, violencia), sum), pop42 = sum(pop), .by = year) |>
  inner_join(n67 |> select(year, pop67 = pop, hom_reg, central = hom_total_central), by = "year") |>
  mutate(serie_42 = v + hom_excess + dsp + police + violencia)
dec_p <- function(x) x |> summarise(across(-year, sum), .by = periodo) |>
  mutate(theta = hom_reg - central, base = v - hom_reg, difp = 100 * (serie_42 / central - 1), across(c(theta, base, hom_excess, dsp, police, violencia), ~ 100 * .x / central),
         tasa_42 = 1e5 * serie_42 / pop42, tasa_67 = 1e5 * central / pop67, factor_67 = 100 * (central / hom_reg - 1)) |>
  select(periodo, serie_42, serie_67 = central, factor_67, dif_pct = difp, criterio_theta = theta, faltan_homicidios_mse = hom_excess, desapariciones = dsp,
         piso_policia = police, piso_rm = violencia, base_registrada = base, tasa_42, tasa_67)
dec_t <- bind_rows(dec_p(dec |> mutate(periodo = per_of(year))) |> mutate(periodo = sub("2023", "2019", periodo)), dec_p(dec |> mutate(periodo = as.character(year))))
stopifnot(with(dec_t, max(abs(dif_pct - criterio_theta - faltan_homicidios_mse - desapariciones - piso_policia - piso_rm - base_registrada))) < 1e-8)
show("42 (with 47) against 67 central, % of the series of 67", dec_t |> filter(grepl("-", periodo)), 1)
yr <- dec_t |> filter(!grepl("-", periodo))
cat(sprintf("\nfactor of 67, range 1950-1997: %.1f %% to %.1f %%; difference of the two published series, range by year: %.1f %% to %.1f %% (1950-1997), %.1f %% to %.1f %% (1998-2018)\n",
            min(yr$factor_67[yr$periodo <= 1997]), max(yr$factor_67[yr$periodo <= 1997]), min(yr$dif_pct[yr$periodo <= 1997]), max(yr$dif_pct[yr$periodo <= 1997]),
            min(yr$dif_pct[yr$periodo %in% 1998:2018]), max(yr$dif_pct[yr$periodo %in% 1998:2018])))

# theta that the national floors would need, by period: log(floor / V) / log(factor with theta 1)
imp <- d |> summarise(v = sum(v), .by = year) |> left_join(floors, by = "year") |> mutate(vf1 = v * fac0(1)[year - 1949], periodo = per_of(year)) |>
  filter(year <= 1997) |>
  summarise(pol_v = if (all(pol > 0)) sum(pol) / sum(v) else sum(pol[pol > 0]) / sum(v[pol > 0]), rm_v = sum(rm[rm > 0]) / sum(v[rm > 0]), f1 = sum(vf1) / sum(v), f = NA, .by = periodo) |>
  mutate(rm_v = if_else(is.finite(rm_v), rm_v, NA)) |> select(-f)
show("national counts over the registered violent deaths, and factor with theta = 1", imp, 3)
rmc <- a42 |> filter(year <= 1969, age >= 5) |> summarise(inv_c = sum(mx_natural * pop) / sum(mx_natural * pop * completeness_natural), .by = year) |>
  left_join(floors, by = "year") |> left_join(d |> summarise(v = sum(v), .by = year), by = "year") |> mutate(rm_v = rm / v, implicit_c = v / rm)
show("RM / registered against 1 / completeness of 42 at ages 5+", rmc |> select(year, inv_c, rm_v))

# registered violent deaths of the EEVV by intent
intent <- mun |> summarise(across(c(dx_homicide, dx_undetermined, dx_legal), sum), .by = year) |> mutate(periodo = case_when(year <= 1997 ~ "1985-1997", year <= 2002 ~ "1998-2002", TRUE ~ "2003-2018")) |>
  filter(year <= 2018) |> summarise(across(starts_with("dx"), sum), .by = periodo) |> mutate(t = dx_homicide + dx_undetermined + dx_legal, across(starts_with("dx"), ~ 100 * .x / t)) |> select(-t)
show("EEVV violent deaths by intent, %", intent, 1)
mse_n <- d |> filter(year %in% 1985:2018) |> mutate(periodo = if_else(year <= 1997, "1985-1997", "1998-2018")) |> summarise(across(c(v, mse_hom, hom_excess, dsp), sum), .by = periodo) |>
  mutate(conflicto_sobre_registradas = 100 * mse_hom / v)
show("MSE against the registry", mse_n, 0)
# 67 takes mx_total - mx_violent of 42 as non-violent: the crisis deaths of 47 are inside. effect on the national completeness it uses
leak <- a42 |> filter(year <= 1997) |> mutate(n1 = mx_total - mx_violent, n0 = n1 - mx_crisis) |>
  summarise(con = sum(n1 * pop) / sum(n1 * pop / completeness_natural), sin = sum(n0 * pop) / sum(n0 * pop / completeness_natural), extra_pct = 100 * (sum(n1 * pop) / sum(n0 * pop) - 1), .by = year)
show("67: expected non-violent deaths with the crisis deaths inside", leak |> slice_max(extra_pct, n = 4), 4)

# ---- by unit, 1985-1997: where the choice matters ----------------------------
cod_unit <- c("05" = "antioquia", "08" = "atlantico", "13" = "bolivar", "23" = "bolivar", "70" = "bolivar", "15" = "boyaca", "17" = "caldas", "63" = "caldas",
              "66" = "caldas", "19" = "cauca", "11" = "cundinamarca", "25" = "cundinamarca", "41" = "huila", "47" = "magdalena", "20" = "magdalena", "52" = "narino",
              "54" = "norte_de_santander", "68" = "santander", "73" = "tolima", "76" = "valle_del_cauca")   # the others: territorios (65, 67)
unit_of <- function(cod) coalesce(unname(cod_unit[cod]), "territorios")
s53 <- tb("dept_violent_deaths_series_1923-2023.csv", col_types = cols(cod = "c")) |> filter(year %in% 1985:1997, cod != "TN") |>
  mutate(unit = unit_of(cod)) |> summarise(registradas = sum(violent_registered, na.rm = TRUE), serie_53 = sum(level, na.rm = TRUE), .by = c(unit, year))
m51 <- tb("mse_departments_1985-2018.csv", col_types = cols(cod = "c")) |> filter(year <= 1997) |> mutate(unit = unit_of(cod)) |>
  summarise(hx = sum(hom_excess), dsp = sum(dsp), .by = c(unit, year))
units <- u67 |> filter(year %in% 1985:1997) |> select(unit, unit_label, year, completeness_index) |> left_join(s53, by = c("unit", "year")) |> left_join(m51, by = c("unit", "year")) |>
  mutate(regla_67 = registradas * completeness_index^(-theta67), actual = registradas + hx + dsp, combinada = pmax(regla_67, registradas + hx) + dsp) |>
  summarise(completitud = mean(completeness_index), across(c(registradas, serie_53, actual, regla_67, combinada), sum), .by = c(unit, unit_label)) |>
  mutate(x_actual = actual / registradas, x_serie_53 = serie_53 / registradas, x_67 = regla_67 / registradas, x_combinada = combinada / registradas) |> arrange(completitud)
show("1985-1997 by unit: total over registered", units |> select(unit_label, completitud, registradas, starts_with("x_")))

# how much each unit depends on theta and on the version of the completeness index
alt <- tb("homicide_underreg_completeness_index.csv") |> filter(year %in% 1985:1997) |>
  select(unit, year, ci = completeness_index, ci_n = completeness_index_no_level, ci_c = completeness_index_level_census1973) |>
  left_join(s53, by = c("unit", "year")) |> left_join(m51, by = c("unit", "year"))
cx <- function(x, ci, th) sum(pmax(x$registradas * ci^(-th), x$registradas + x$hx) + x$dsp) / sum(x$registradas)
rob <- alt |> group_by(unit) |> group_modify(~ tibble(c_central = cx(.x, .x$ci, theta67), c_theta_lo = cx(.x, .x$ci, theta_lo), c_theta_hi = cx(.x, .x$ci, theta_hi),
                                                       c_indice_sin_nivel = cx(.x, .x$ci_n, theta67), c_indice_censo1973 = cx(.x, .x$ci_c, theta67))) |> ungroup() |>
  left_join(distinct(units, unit, unit_label), by = "unit") |> arrange(-c_central)
show("option C by unit, 1985-1997, over registered: theta interval and versions of the index", rob |> select(unit_label, starts_with("c_")))

# ---- evidence table (long) ---------------------------------------------------
ev <- bind_rows(
  dec_t |> pivot_longer(-periodo, names_to = "medida", values_to = "valor") |> mutate(bloque = "descomposicion 42 y 67", item = "nacional"),
  theta_ev |> select(item, periodo = per, theta, se, lo, hi, jk_min, jk_max) |> pivot_longer(-c(item, periodo), names_to = "medida", values_to = "valor") |> mutate(bloque = "theta"),
  jump |> pivot_longer(-grupo, names_to = "medida", values_to = "valor") |> rename(item = grupo) |> mutate(bloque = "salto de 1998", periodo = "1995-97 a 1998-2000"),
  imp |> pivot_longer(-periodo, names_to = "medida", values_to = "valor") |> mutate(bloque = "conteos nacionales / registradas", item = "nacional"),
  rmc |> transmute(periodo = as.character(year), inv_c, rm_v) |> pivot_longer(-periodo, names_to = "medida", values_to = "valor") |> mutate(bloque = "Romero-Meisel y completitud", item = "nacional"),
  intent |> pivot_longer(-periodo, names_to = "medida", values_to = "valor") |> mutate(bloque = "intencion en EEVV (%)", item = "nacional"),
  mse_n |> pivot_longer(-periodo, names_to = "medida", values_to = "valor") |> mutate(bloque = "MSE", item = "nacional"),
  units |> select(-unit) |> pivot_longer(-unit_label, names_to = "medida", values_to = "valor") |> rename(item = unit_label) |> mutate(bloque = "unidades", periodo = "1985-1997"),
  rob |> select(-unit) |> pivot_longer(-unit_label, names_to = "medida", values_to = "valor") |> rename(item = unit_label) |> mutate(bloque = "robustez de C por unidad", periodo = "1985-1997"))
write_csv(ev |> filter(!is.na(valor)) |> transmute(bloque, periodo, item, medida, valor = round(valor, 4)), "output/tables/violent_underreg_evidence.csv")

# ---- figure ------------------------------------------------------------------
lab <- c(registro = "Solo lo registrado", actual_42 = "A. Regla anterior del 42", regla_67 = "B. Regla del 67 en todo", combinada = "C. Combinada")
cols <- setNames(c("#8a8983", "#257de0", "#f47230", "#00b894"), lab)
p_dat <- by_year |> filter(opcion %in% names(lab)) |> mutate(year = as.integer(periodo), op = factor(lab[opcion], lab))
base <- theme_minimal(base_size = 11) + theme(panel.grid.minor = element_blank(), panel.grid.major = element_line(colour = "grey92", linewidth = 0.3), legend.position = "top",
                                              legend.title = element_blank(), plot.title = element_text(face = "bold", size = 12), plot.subtitle = element_text(colour = "grey35", size = 9.5))
p1 <- ggplot(p_dat, aes(year, tasa, colour = op, linetype = op)) + geom_line(linewidth = 0.8) + scale_colour_manual(values = cols) +
  scale_linetype_manual(values = setNames(c("solid", "solid", "solid", "22"), lab)) + scale_y_continuous(limits = c(0, NA)) + scale_x_continuous(breaks = seq(1950, 2020, 10)) +
  labs(title = "a. Muertes violentas por 100.000 habitantes", subtitle = "Donde la línea verde punteada va sobre la azul, las opciones A y C dan lo mismo", x = NULL, y = NULL) + base
p2 <- p_dat |> filter(opcion != "actual_42") |> ggplot(aes(year, cambio_e0_m, colour = op)) + geom_hline(yintercept = 0, colour = "#257de0", linewidth = 0.5) +
  geom_line(linewidth = 0.8) + scale_colour_manual(values = cols, guide = "none") + scale_x_continuous(breaks = seq(1950, 2020, 10)) + scale_y_continuous(labels = scales::label_number(decimal.mark = ",")) +
  labs(title = "b. Esperanza de vida de los hombres: diferencia con la regla anterior, en años", subtitle = "Cero (línea azul) es la regla anterior del 42; por encima, vida más larga porque se cuentan menos muertes", x = NULL, y = NULL) + base
ggsave("figures/06_components/violent_underreg_options.png", ggpubr::ggarrange(p1, p2, ncol = 1, heights = c(1.25, 1)), width = 10, height = 8.5, dpi = 150, bg = "white")
cat("\nwritten: output/tables/violent_underreg_options.csv, violent_underreg_evidence.csv, figures/06_components/violent_underreg_options.png\n")
