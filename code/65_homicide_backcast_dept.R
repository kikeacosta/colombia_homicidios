# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 65. Departmental homicides from the sex ratio of all-cause deaths,
#     1915-2019: prototype state-space model
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# PROTOTYPE. Question: how much can the sex ratio of registered deaths say
# about departmental homicides before 1979, alone and next to the other
# sources (anuarios 1923-1965, Policia 1962-2002)?
#
# units    15 stable units, so that departments created after 1950 do not
#          break the series: Bolivar + Cordoba + Sucre, Caldas + Quindio +
#          Risaralda, Cundinamarca + Bogota, Magdalena + Cesar, and
#          "territorios" (intendencias and comisarias plus Choco, Meta,
#          Caqueta and La Guajira, which are inside that row of the anuarios
#          before they became departments).
#
# model    per unit, three latent states by year:
#            eta   logit of the share of homicides in registered deaths,
#                  log(homicides / other deaths) (random walk; `link` below)
#            u     log non-violent sex ratio of deaths, as a deviation from
#                  the national one (random walk, slow)
#            beta  log bias of the Policia count against the vital-statistics
#                  concept (slow random walk: the bias against EEVV differs
#                  by department between 1979-84 and 1985-97)
#          and four observations, any of which can be missing:
#            log(Dm / Df)       = g(rho_t + u, eta) + e   accounting identity:
#                                 non-violent deaths with sex ratio
#                                 exp(rho_t + u) plus homicides, 90 % male
#            logit(H_anuario / D) = eta + e               (e with gross errors)
#            logit(H_eevv / D)    = eta + e               (1979-2019, near exact)
#            logit(H_policia / D) = eta + beta + e        (1962-1997)
#          plus one national observation that links the units:
#            logit(V_nat / D_nat) = logit(sum_d w_d invlogit(eta_d)) + e   (1950, 1966-1977)
#          1950 is the total printed in the yearbook of 1951-52: there is no
#          table by department for that year.
#          the WHO series is the national vital statistics by cause. in
#          1953-65 it is the sum of the anuario counts already in the model,
#          so it is used only in 1966-1977 (nine years with cause detail),
#          where the Policia is the only departmental source and has a break
#          in 1969 that the WHO series does not show.
#          rho_t is the national non-violent log sex ratio, computed from the
#          panel and the national share of violent deaths (anuarios, WHO
#          1953-77, EEVV). Joint extended Kalman filter and RTS smoother, written
#          here in base R; nine standard deviations and two probabilities by
#          maximum likelihood (the sds of eta, of u and of the sex-ratio
#          error differ before and from 1979: the sex ratio is much noisier
#          as a signal in the anuario years).
#          an anuario cell is read as one of three cases: a regular
#          observation, a gross error (e.g. Valle del Cauca 1959, 52
#          homicides between 1,479 and 855) or a jump of the level since the
#          year before (the start of La Violencia). without this, a few bad
#          cells inflate the error of all the others and the peaks are
#          flattened. a transitory white-noise part of eta was tried instead
#          and its variance was estimated at zero.
#
# counts of a part of a unit  Bogota (1934-35, 1937, 1941-45, 1950, 1966-71) and
#          Risaralda (1972) have homicides in yearbooks of their own, in years
#          when the rest of their unit has none. the count is divided by the
#          share of the part in the homicides of the unit, which is known in
#          other years and follows a random walk (logit scale) in between; the
#          uncertainty of the share goes into the variance of the cell. the
#          errors of the share in consecutive years are almost the same error,
#          so their variance is multiplied by the number of years in the run.
#          these cells inform the model but are never used as truth in the
#          validation. Santander and Norte de Santander 1974-75 are whole units.
#
# ages 15-44  since December 2026 the model also reads the sex ratio of the
#          deaths at ages 15-44 (panel of 114: 1923-31, 1943-44 and from
#          1957), with the same identity:
#            log(Dm / Df)[15-44] = g(rho_y_t + u_y, k eta) + e
#          k turns the share of homicides in all deaths into their share in
#          the deaths of 15-44: the part of the victims that are 15-44 (a,
#          national, by year) times all deaths over deaths of 15-44 (unit and
#          year). u_y is a fourth state, the deviation of the non-violent
#          ratio of 15-44 from the national one. the two ratios are treated
#          together:
#            - the deaths of 15-44 are part of all deaths, so the sampling
#              errors of the two ratios have covariance 1/Dm + 1/Df;
#            - the steps of u and u_y are correlated (r_u, estimated);
#            - the victims of a unit are not the national ones: two more
#              states, the log share aged 15-44 and the logit share of men as
#              deviations from the national values, stationary, with the sds
#              and the persistence measured in the microdata of 1980-2019
#              (114), not fitted.
#          this is the variant SYC of section 5b, and the main outputs are its
#          own. it is compared there with
#            S    all ages only (the main model until December 2026)
#            Y    15-44 where there are ages, all ages where there are none
#                 (1915-22, 1932-42, 1945-56)
#            SY   both ratios, taken as independent
#          in tables of their own (homicide_backcast_age_*), read by 115.
#
# validation  blocks of years in which the homicide counts are hidden and
#          predicted back: 1946-65 whole, 1946-53 and 1954-65 (anuarios as
#          truth), 1979-84, 1985-97
#          and 1998-2010 (EEVV as truth). Inside the block the model gets
#          nothing (N), the sex ratio (S), the Policia (P) or both (SP).
#          Two more variants also get the NATIONAL TOTAL of the hidden
#          homicides of each year (T, and ST with the sex ratio), as the WHO
#          constraint does in 1966-1977: they are the fair counterpart of a
#          model that distributes a known national total (69). Their
#          smoothed estimates add up to 1-25 % more than the total given
#          (the total is a sum of exponentials, linearised by the filter);
#          69 rescales them before comparing.
#          (a variant without the national offset rho_t was dropped: it
#          predicted the same and fitted worse, log-likelihood about 90 lower.)
#          Parameters are the full-data estimates (not re-estimated per block).
#          anuario cells flagged as gross errors in the full fit are left
#          out of the scores.
#
# intervals  wider than those of the smoother in the years without a count of the
#          whole unit (December 2026). the smoother takes the speed of change of
#          eta as known, and in the hidden blocks the 90 % intervals held too few
#          of the counts (80 % in 1979-84). intl_widen() of 70, calibrated in 117
#          with five countries (b = 0.104, logit scale, national total known),
#          adds b^2 k to the variance of eta: k = 1 / (1 / kb + 1 / ka), kb and ka
#          the years to the nearest known year of the unit before and after. it
#          is done in run_model(), so every table and figure has the same rule.
#          the estimates do not change. tested by unit and block in 123.
#            - known: a count of the whole unit (anuario not read as a gross
#              error, or EEVV). there k = 0 and nothing changes
#            - not known: the Policia (its bias moves), a national total and the
#              count of a part of the unit. the variance of a part (q_part)
#              covers how its share moves, not the walk of the whole unit, and
#              the years it fills are not tested as truth
#            - a wider interval does not correct a bias: 1946-1948 are still
#              badly covered
#            - the limits are of each unit-year: they cannot be added up to
#              national limits
#
# caveats  - the target is homicides among REGISTERED deaths; deaths that
#            were never registered are outside the model
#          - 1979-2019 "homicide" is dx_v (homicide + undetermined intent +
#            legal intervention), the convention of the municipal model
#          - population is the enumerated census interpolated log-linearly
#            (1928 dropped) up to the DANE projection of 1985, so rates carry
#            the census omission
#          - the EKF linearises the sex-ratio equation on the log scale;
#            where homicides are below ~2 % of deaths the sex ratio only
#            gives an upper bound and the interval is approximate
#          - EEVV 1979-1984 by department comes from data_inter (02); the
#            versioned shared file starts in 1985. 1979 is a short year
#
# inputs   data_input/historical/col_gap_analysis_*  (deaths, homicides, pop)
#          data_input/historical/Homicidio 1962-2002 por depto de Policia_v1.xlsx
#          data_input/historical/dane_homicidios_1950_1961_nuevos.csv  (121)
#          data_input/historical/dane_bogota_homicidios_1925_1961.csv  (121)
#          data_input/historical/dane_anuarios_dept_homicidios_1966_1977.csv (120)
#          data_input/historical/dane_muertes_violentas_1915_1930_departamento_sexo.csv
#          data_input/reference/who_violent_age_colombia_1953-1977.csv
#          output/deaths_pop_munic_1985_2023.csv.gz
#          data_inter/deaths_munic_1979-2023.rds  (1979-1984; optional)
#          output/tables/deaths_15_44_unit_year_1923-2019.csv (114)
#          output/tables/homicide_share_15_44_national.csv    (114)
#          output/tables/homicide_victims_unit_1979-2019.csv  (114)
# outputs  output/tables/homicide_backcast_dept_1915-2019.csv
#          output/tables/homicide_backcast_parameters.csv
#          output/tables/homicide_backcast_validation.csv
#          output/tables/homicide_backcast_validation_predictions.csv
#          output/tables/homicide_backcast_gap_readings.csv
#          output/tables/homicide_backcast_police_bias.csv
#          output/tables/homicide_backcast_gap_information.csv
#          output/tables/homicide_backcast_national.csv
#          output/tables/homicide_backcast_new_counts.csv  (each new count, hidden and predicted)
#          output/tables/homicide_backcast_age_{parameters,validation_predictions,
#          dept_1915-2019,gap_readings}.csv, the comparison of the four variants
#          figures/08_backcast/*.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls())
gc()
source("code/00_setup.R")
source("code/70_intl_model_functions.R") # only intl_distance() and intl_widen(), see "intervals"

dir.create("figures/08_backcast", showWarnings = FALSE, recursive = TRUE)
say <- function(...) cat(format(Sys.time(), "%H:%M:%S"), ..., "\n")

h_dir <- "data_input/historical/"
yrs <- 1915:2019
pi_m <- 0.90 # male share of homicides (0.87-0.92 in anuarios and EEVV)
s_e <- 0.03 # sd of the EEVV observation of eta (near exact by construction)
pol_years <- 1962:1997 # the Policia series is used up to the 1998 certificate
who_years <- c(1950, 1966:1977) # national violent deaths as a constraint: DANE 1950, WHO the rest (see header)
# the ages of 1957 by department are estimated for 13 % of the deaths (114).
# with them the median error in the hidden block 1954-65 goes from 20 % to
# 17 % (lower rmse in 10 of 15 units). BACKCAST_1957=0 leaves them out
use_1957 <- Sys.getenv("BACKCAST_1957", "1") == "1"
s_w <- 0.05 # sd of the WHO national observation (log share), fixed
s_out <- 1.5 # extra sd of an anuario cell that is a gross error (log scale), fixed
s_jump <- 1 # extra sd of eta in a year with a jump (log scale), fixed
eta_break <- 1979 # first year of the modern innovation sd of eta (EEVV microdata)
z90 <- qnorm(0.95)
# scale of the share of homicides in deaths (eta). "logit" (log of homicides
# over other deaths) keeps the share between 0 and 1; "log" was the first
# version, with the share capped at 0.9 inside the identity. 78 tested both
# in this model and in four other countries: same error, better coverage of
# the intervals with logit, so logit is used. for shares of a few per cent
# the two are almost the same.
link <- "logit"
lk <- function(p) if (link == "logit") qlogis(p) else log(p)
il <- function(x) if (link == "logit") plogis(x) else pmin(exp(x), 0.9)
dil <- function(x) if (link == "logit") plogis(x) * (1 - plogis(x)) else exp(x) * (exp(x) < 0.9) # d il / dx
dlk <- function(p) if (link == "logit") 1 / (p * (1 - p)) else 1 / p                          # d lk / dp
q_lk <- function(h, d) if (link == "logit") 1 / h + 1 / (d - h) else 1 / h                   # sampling variance of lk(h / d)

# processes for the numerical gradient and the hidden blocks (same results
# with any number)
n_cores <- as.integer(Sys.getenv("BACKCAST_CORES", max(1, min(5, parallel::detectCores() - 2))))

# BACKCAST_REUSE=1 reads the parameters of the last run instead of estimating
# them (minutes): only to redo tables and figures with the same data and model
reuse <- Sys.getenv("BACKCAST_REUSE") == "1"

norm_name <- function(x) {
  x |> stringi::stri_trans_general("Latin-ASCII") |> tolower() |> trimws() |>
    gsub(pattern = "[ _]+", replacement = "_")
}

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 1. units ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
terr <- c("intendencias_y_comisarias", "intendencias", "comisarias", "choco", "meta", "caqueta",
          "la_guajira", "guajira", "amazonas", "arauca", "casanare", "guainia", "guaviare",
          "putumayo", "san_andres_y_providencia", "san_andres", "vaupes", "vichada")
unit_map <- c(
  antioquia = "antioquia", uraba = "antioquia", metropolitana_medellin = "antioquia",
  atlantico = "atlantico",
  bolivar = "bolivar", cordoba = "bolivar", sucre = "bolivar",
  boyaca = "boyaca",
  caldas = "caldas", quindio = "caldas", risaralda = "caldas",
  cauca = "cauca",
  cundinamarca = "cundinamarca", bogota = "cundinamarca", "bogota_d.e." = "cundinamarca",
  metropolitana_bogota = "cundinamarca",
  huila = "huila",
  magdalena = "magdalena", cesar = "magdalena",
  narino = "narino", norte_de_santander = "norte_de_santander",
  santander = "santander", magdalena_medio = "santander",
  tolima = "tolima",
  valle_del_cauca = "valle_del_cauca", valle = "valle_del_cauca", metropolitana_cali = "valle_del_cauca",
  setNames(rep("territorios", length(terr)), terr)
)
unit_lab <- c(
  antioquia = "Antioquia", atlantico = "Atlántico", bolivar = "Bolívar + Córdoba + Sucre",
  boyaca = "Boyacá", caldas = "Caldas + Quindío + Risaralda", cauca = "Cauca",
  cundinamarca = "Cundinamarca + Bogotá", huila = "Huila", magdalena = "Magdalena + Cesar",
  narino = "Nariño", norte_de_santander = "Norte de Santander", santander = "Santander",
  tolima = "Tolima", valle_del_cauca = "Valle del Cauca", territorios = "Territorios"
)
cod_unit <- c(
  "05" = "antioquia", "08" = "atlantico", "13" = "bolivar", "23" = "bolivar", "70" = "bolivar",
  "15" = "boyaca", "17" = "caldas", "63" = "caldas", "66" = "caldas", "19" = "cauca",
  "11" = "cundinamarca", "25" = "cundinamarca", "41" = "huila", "47" = "magdalena", "20" = "magdalena",
  "52" = "narino", "54" = "norte_de_santander", "68" = "santander", "73" = "tolima", "76" = "valle_del_cauca"
) # every other code is "territorios"

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 2. data ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# deaths 1915-1984, anuarios. Bogota has its own row from 1956 but stays
# inside Cundinamarca until 1961, so its row is dropped up to that year.
dth_c <- read_delim(paste0(h_dir, "col_gap_analysis_1920_1985_department_deaths_clean_v06_territories_aggregated.csv"),
                    delim = ";", show_col_types = FALSE) |>
  transmute(dep = norm_name(department), year, d = total, dm = male, df = female) |>
  filter(!is.na(d), d > 0, !(dep == "bogota" & year <= 1961)) |>
  # the yearbook of 1945 prints the deaths of the two Santanderes exchanged:
  # those of 1947, 1948 and 1949 give 12,300 to Santander and 7,799 to Norte
  mutate(dep = case_when(year == 1945 & dep == "santander" ~ "norte_de_santander",
                         year == 1945 & dep == "norte_de_santander" ~ "santander", TRUE ~ dep),
         unit = unname(unit_map[dep]))
stopifnot(!anyNA(dth_c$unit), dth_c$d[dth_c$dep == "santander" & dth_c$year == 1945] == 12300)

# homicides 1923-1965, anuarios (1943-45 are "violent and accidental deaths").
# a unit-year is kept only if every component with deaths that year reports.
hom_new <- read_csv(paste0(h_dir, "dane_homicidios_1950_1961_nuevos.csv"), show_col_types = FALSE)
hom_c <- read_csv(paste0(h_dir, "col_gap_analysis_1920_1985_department_homicides_clean_v02.csv"), show_col_types = FALSE) |>
  transmute(dep = norm_name(department), year, hh = total) |>
  # Valle 1959 (995, not the misprinted 52) and Tolima 1961 (420): script 121
  rows_upsert(hom_new |> filter(nivel == "departamental") |> transmute(dep = norm_name(unidad), year = anio, hh = total), by = c("dep", "year")) |>
  # Narino 1927 (12), missing in the series
  rows_upsert(read_csv(paste0(h_dir, "dane_muertes_violentas_1915_1930_departamento_sexo.csv"), show_col_types = FALSE) |>
                filter(group == "homicide", year == 1927, cod_dpto == "52") |> summarise(hh = sum(total)) |> mutate(dep = "narino", year = 1927), by = c("dep", "year")) |>
  filter(!is.na(hh), !(year %in% 1943:1945)) |>
  mutate(dep = case_when(dep == "cundinamarca_sin_bogota" ~ "cundinamarca",
                         dep == "bogota" & year <= 1961 ~ "cundinamarca",
                         TRUE ~ dep)) |>
  summarise(hh = sum(hh), .by = c(dep, year))

anu <- dth_c |>
  left_join(hom_c, by = c("dep", "year")) |>
  summarise(
    d = sum(d),
    dm = if (anyNA(dm) || anyNA(df)) NA_real_ else sum(dm),
    df = if (anyNA(df) || anyNA(dm)) NA_real_ else sum(df),
    h_anu = if (anyNA(hh)) NA_real_ else sum(hh),
    .by = c(unit, year)
  ) |>
  mutate(dm = ifelse(is.na(df), NA, dm), src_d = "anuario")

# EEVV 1985-2019 (pandemic years left out: they move the sex ratio)
sh <- read_csv("output/deaths_pop_munic_1985_2023.csv.gz", show_col_types = FALSE) |>
  filter(year <= max(yrs)) |>
  mutate(cod_dpto = sprintf("%02d", as.integer(cod_dpto)),
         unit = coalesce(unname(cod_unit[cod_dpto]), "territorios"),
         dx_v = dx_homicide + dx_undetermined + dx_legal)
eevv <- sh |>
  summarise(d = sum(dx_all), dm = sum(dx_all[sex == "m"]), df = sum(dx_all[sex == "f"]),
            h_eevv = sum(dx_v), pop = sum(pop, na.rm = TRUE), .by = c(unit, year)) |>
  mutate(src_d = "EEVV")

# EEVV 1979-1984 from the municipal file of 02 (data_inter, not versioned):
# deaths by sex and violent deaths replace the anuario rows of those years.
# without the file, 1979-84 stay on the anuario deaths and have no EEVV
# homicides (the Policia is then the only homicide source for those years).
f_7984 <- "data_inter/deaths_munic_1979-2023.rds"
has_7984 <- file.exists(f_7984)
if (has_7984) {
  e79 <- read_rds(f_7984) |>
    filter(year %in% 1979:1984) |>
    mutate(cod_dpto = sprintf("%02d", as.integer(cod_dpto)))
  # code 83 is Caqueta as an intendencia (1979-81); like every code outside
  # cod_unit it goes to "territorios"
  say("EEVV 1979-84, codes outside the 33 departments:",
      paste(sort(unique(e79$cod_dpto[!e79$cod_dpto %in% unique(sh$cod_dpto)])), collapse = ", "))
  e79 <- e79 |>
    mutate(unit = coalesce(unname(cod_unit[cod_dpto]), "territorios")) |>
    summarise(d = sum(dx_tot), dm = sum(dx_tot[sex %in% "m"]), df = sum(dx_tot[sex %in% "f"]),
              h_eevv = sum(dx_v), .by = c(unit, year)) |>
    mutate(src_d = "EEVV")
  # the 1979 microdata lack whole departments (Caldas 1 death, Santander 3):
  # where EEVV has less than half the deaths of the anuario, the anuario row
  # is kept and the year has no EEVV homicides
  short <- e79 |>
    inner_join(anu |> select(unit, year, d_anu = d), by = c("unit", "year")) |>
    filter(d < 0.5 * d_anu)
  say("EEVV 1979-84 unit-years replaced by the anuario:",
      paste(with(short, paste0(unit, " ", year, " (", d, " vs ", d_anu, ")")), collapse = "; "))
  e79 <- e79 |> anti_join(short, by = c("unit", "year"))
  anu <- anu |> filter(year < 1979 | paste(unit, year) %in% paste(short$unit, short$year))
  eevv_d <- bind_rows(e79, eevv |> select(-pop))
} else {
  say("data_inter/deaths_munic_1979-2023.rds not found: 1979-84 without EEVV (run 01-02 first)")
  eevv_d <- eevv |> select(-pop)
}

# Policia 1962-2002
pol <- read_excel(paste0(h_dir, "Homicidio 1962-2002 por depto de Policía_v1.xlsx"), sheet = "Tabla_ancha") |>
  pivot_longer(-Jurisdiccion, names_to = "year", values_to = "n") |>
  mutate(year = as.integer(year), dep = norm_name(Jurisdiccion)) |>
  filter(dep != "total") |>
  mutate(unit = unname(unit_map[dep]))
stopifnot(!anyNA(pol$unit))
pol_nat <- pol |> summarise(h_pol = sum(n, na.rm = TRUE), .by = year)
pol <- pol |> summarise(h_pol = sum(n, na.rm = TRUE), .by = c(unit, year))

# population: censuses (1928 dropped: never approved, inflated in several
# departments) + DANE from 1985, log-linear in between
pop_c <- read_delim(paste0(h_dir, "col_gap_analysis_1920_1985_department_population_clean_v03.csv"),
                    delim = ";", show_col_types = FALSE) |>
  transmute(dep = norm_name(department), year, p = total) |>
  filter(!is.na(p), year != 1928) |>
  mutate(unit = unname(unit_map[dep])) |>
  summarise(p = sum(p), .by = c(unit, year))
stopifnot(!anyNA(pop_c$unit))
pop_u <- bind_rows(pop_c, eevv |> transmute(unit, year, p = pop)) |>
  group_by(unit) |>
  reframe(pop = exp(approx(year, log(p), yrs, rule = 2)$y), year = yrs)

# panel
pan <- expand_grid(unit = names(unit_lab), year = yrs) |>
  left_join(bind_rows(anu, eevv_d), by = c("unit", "year")) |>
  left_join(pol, by = c("unit", "year")) |>
  left_join(pop_u, by = c("unit", "year")) |>
  arrange(unit, year)

# years with partial reporting of deaths (e.g. Antioquia 1978, Caldas 1980):
# deaths below 80 % of the median of the four neighbouring years. the sex
# ratio and the anuario share are ratios within the year and are kept; the
# denominator of the Policia share and the final counts use the interpolated
# level d_adj.
near_med <- function(d, year) {
  vapply(seq_along(d), function(i) {
    w <- d[abs(year - year[i]) <= 2 & year != year[i]]
    if (sum(!is.na(w)) < 2) NA_real_ else median(w, na.rm = TRUE)
  }, numeric(1))
}
pan <- pan |>
  group_by(unit) |>
  mutate(partial = year <= 1984 & !is.na(d) & !is.na(near_med(d, year)) & d < 0.8 * near_med(d, year),
         d_adj = exp(approx(year[!is.na(d) & !partial], log(d[!is.na(d) & !partial]), year, rule = 2)$y),
         d_adj = ifelse(is.na(d) | partial, d_adj, d)) |>
  ungroup()
say("partial years:", paste(with(filter(pan, partial), paste(unit, year)), collapse = "; "))

# homicides in the yearbooks of single departments ------
# 148 homicide + 149 undetermined intent, the convention of the EEVV; 149 does
# not exist before 1968. Valle 1977 prints 148 alone and is not used
own <- read_csv(paste0(h_dir, "dane_anuarios_dept_homicidios_1966_1977.csv"), show_col_types = FALSE) |>
  filter(causa != "total") |>
  summarise(h = sum(total), has149 = "149" %in% causa, .by = c(unidad, anio)) |>
  filter(has149 | anio < 1968) |>
  transmute(dep = norm_name(unidad), year = anio, h)
whole <- own |> filter(dep %in% c("santander", "norte_de_santander")) |> transmute(unit = dep, year, h_own = h)
stopifnot(nrow(own) == 11, nrow(whole) == 4)
pan <- pan |> left_join(whole, by = c("unit", "year")) |> mutate(h_anu = coalesce(h_anu, h_own)) |> select(-h_own)
# the parts: Bogota (1934-61 from the yearbooks of the city, without 1948, when
# 343 deaths by firearm were counted as accidents) and Risaralda
bog <- read_csv(paste0(h_dir, "dane_bogota_homicidios_1925_1961.csv"), show_col_types = FALSE) |>
  filter(anio >= 1934, anio != 1948) |> transmute(dep = "bogota", year = anio, h = homicidios)
bog65 <- read_csv(paste0(h_dir, "col_gap_analysis_1920_1985_department_homicides_clean_v02.csv"), show_col_types = FALSE) |>
  transmute(dep = norm_name(department), year, h = total) |> filter(dep == "bogota", year %in% 1962:1965, !is.na(h))
part_unit <- c(bogota = "cundinamarca", risaralda = "caldas")
part_cod <- c(bogota = "11", risaralda = "66")
part_eevv <- bind_rows(
  sh |> summarise(h = sum(dx_v), .by = c(cod_dpto, year)),
  if (has_7984) read_rds(f_7984) |> filter(year %in% 1979:1984) |> mutate(cod_dpto = sprintf("%02d", as.integer(cod_dpto))) |> summarise(h = sum(dx_v), .by = c(cod_dpto, year))
) |> filter(cod_dpto %in% part_cod) |> transmute(dep = names(part_cod)[match(cod_dpto, part_cod)], year, h)
parts <- bind_rows(bog, bog65, own |> filter(dep %in% names(part_unit)), part_eevv) |>
  filter(h > 0) |> # the 1979 microdata lack Caldas and Risaralda
  mutate(unit = unname(part_unit[dep])) |>
  left_join(pan |> transmute(unit, year, d, h_unit = coalesce(h_eevv, h_anu)), by = c("unit", "year"))
stopifnot(!any(duplicated(parts[c("dep", "year")])), all(parts$h < parts$h_unit, na.rm = TRUE))
# share of the part in the homicides of its unit: random walk on the logit
# scale plus an error, both variances by maximum likelihood; mean and sd of
# every year given all the years with a share
share_rw <- function(z) {
  k <- z |> filter(!is.na(h_unit)) |> arrange(year)
  y <- qlogis(k$h / k$h_unit)
  v <- 1 / k$h + 1 / (k$h_unit - k$h)
  D <- abs(outer(k$year, k$year, "-"))
  M <- outer(k$year, k$year, pmin) - min(k$year)
  n <- length(y)
  cv <- function(p) exp(p[1]) * M + diag(exp(p[2]) + v) + 100 # diffuse level in the first year
  nll <- function(p) { L <- chol(cv(p)); e <- backsolve(L, y - mean(y), transpose = TRUE); sum(log(diag(L))) + 0.5 * sum(e^2) }
  p <- optim(c(log(0.01), log(0.01)), nll)$par
  Ci <- solve(cv(p))
  at <- z$year[is.na(z$h_unit)]
  # the walk runs both ways from the first year with a share
  c0 <- outer(at, k$year, function(a, b) ifelse(a > min(k$year), pmin(a, b) - min(k$year), 0)) * exp(p[1]) + 100
  v0 <- abs(at - min(k$year)) * exp(p[1]) + 100
  tibble(year = at, m = drop(mean(y) + c0 %*% Ci %*% (y - mean(y))), s = sqrt(pmax(v0 - rowSums((c0 %*% Ci) * c0), 0) + exp(p[2])), s_step = exp(p[1] / 2), s_err = exp(p[2] / 2))
}
part_obs <- parts |> group_by(dep) |> group_modify(~ .x |> filter(is.na(h_unit)) |> left_join(share_rw(.x), by = "year")) |> ungroup() |>
  arrange(dep, year) |>
  mutate(run = cumsum(c(TRUE, diff(year) > 1 | dep[-1] != dep[-n()]))) |>
  mutate(share = plogis(m), s_log = (1 - share) * s, n_run = n(), .by = run) |>
  mutate(h_part = h / share, q_part = 1 / h + n_run * s_log^2)
cat("\n== parts of a unit: count, share in the unit and implied count of the unit ==\n")
print(as.data.frame(part_obs |> transmute(dep, unit, year, h, share = round(share, 3), sd_log = round(s_log, 3), n_run, h_part = round(h_part), sd_step = round(s_step, 3), sd_err = round(s_err, 3))), row.names = FALSE)
stopifnot(nrow(part_obs) == 16, !anyNA(part_obs$h_part))
pan <- pan |> left_join(part_obs |> select(unit, year, h_part, q_part), by = c("unit", "year"))
stopifnot(all(is.na(pan$h_part) | (is.na(pan$h_anu) & is.na(pan$h_eevv))))

# national share of violent deaths and national non-violent sex ratio ------
who_v <- read_csv("data_input/reference/who_violent_age_colombia_1953-1977.csv", show_col_types = FALSE) |>
  summarise(v_who = sum(Deaths1), .by = Year) |> rename(year = Year)
v_nat <- bind_rows(who_v |> rename(v_nat = v_who), hom_new |> filter(nivel == "nacional") |> transmute(year = anio, v_nat = total))
stopifnot(!any(duplicated(v_nat$year)))
nat <- pan |>
  # the denominators of the counts use only the units that have the count.
  # they go first: after `d = sum(d)` d is the total of the country
  summarise(d_anu_cov = sum(d[!is.na(h_anu)], na.rm = TRUE), d_eevv_cov = sum(d[!is.na(h_eevv)], na.rm = TRUE),
            dm = sum(dm[!is.na(dm)]), df = sum(df[!is.na(dm)]),
            n_anu = sum(!is.na(h_anu)), # counted before h_anu becomes its sum
            h_anu = sum(h_anu, na.rm = TRUE), h_eevv = sum(h_eevv, na.rm = TRUE),
            d = sum(d, na.rm = TRUE), d_adj = sum(d_adj), pop = sum(pop), .by = year) |>
  left_join(who_v, by = "year") |>
  left_join(v_nat, by = "year") |>
  left_join(pol_nat, by = "year")
# `out`: years whose homicides are not used (the hidden blocks of 5b)
add_rho <- function(nat, out = NULL) nat |>
  mutate(
    v_share = case_when(year %in% out ~ NA_real_,
                        h_eevv > 0 ~ h_eevv / d_eevv_cov, # 1979 lacks two units
                        !is.na(v_nat) ~ v_nat / d,
                        n_anu >= 8 ~ h_anu / d_anu_cov,
                        TRUE ~ NA_real_),
    v_share = approx(year[!is.na(v_share)], v_share[!is.na(v_share)], year, rule = 2)$y,
    male_share = ifelse(dm > 0, dm / (dm + df), NA),
    m0 = (male_share - v_share * pi_m) / (1 - v_share),
    rho = ifelse(year %in% out, NA, log(m0 / (1 - m0))),
    rho = approx(year[!is.na(rho)], rho[!is.na(rho)], year, rule = 2)$y
  )
nat <- add_rho(nat)

# model data: one row per unit-year, observations and their sampling variance
md <- pan |>
  left_join(nat |> select(year, rho), by = "year") |>
  mutate(
    y_sr = ifelse(!is.na(dm) & dm > 0 & df > 0, log(dm / df), NA),
    q_sr = 1 / dm + 1 / df,
    y_t = ifelse(!is.na(h_anu) & h_anu > 0 & h_anu < d, lk(h_anu / d), NA), # count of the whole unit: the only one used as truth
    y_a = ifelse(is.na(h_part), y_t, lk(h_part / d)),
    q_a = ifelse(is.na(h_part), q_lk(h_anu, d), q_part),
    y_e = ifelse(!is.na(h_eevv) & h_eevv > 0 & h_eevv < d, lk(h_eevv / d), NA),
    q_e = q_lk(h_eevv, d),
    y_p = ifelse(year %in% pol_years & !is.na(h_pol) & h_pol > 0 & h_pol < d_adj, lk(h_pol / d_adj), NA),
    q_p = q_lk(h_pol, d_adj)
  ) |>
  # national WHO observation (the same value in every row of the year) and
  # the weight of each unit in the national deaths
  left_join(nat |> transmute(year, y_w = ifelse(year %in% who_years & !is.na(v_nat), lk(v_nat / d_adj), NA)), by = "year") |>
  mutate(w = d_adj / sum(d_adj), .by = year) |>
  arrange(unit, year)
stopifnot(nrow(md) == length(yrs) * n_distinct(md$unit), all(md$year == rep(yrs, n_distinct(md$unit))))
say("unit-years with: sex ratio", sum(!is.na(md$y_sr)), "| anuario homicides", sum(!is.na(md$y_t)), "| part of the unit", sum(!is.na(md$h_part)),
    "| Policia", sum(!is.na(md$y_p)), "| EEVV", sum(!is.na(md$y_e)), "| years with a national total:", n_distinct(md$year[!is.na(md$y_w)]))

# deaths at ages 15-44 (114) ------
f_age <- "output/tables/deaths_15_44_unit_year_1923-2019.csv"
has_age <- file.exists(f_age)
if (!has_age) stop("run code/114_deaths_15_44_unit_panel.R first")
md <- md |> mutate(y_y = NA_real_, q_y = NA_real_, k_y = NA_real_, rho_y = 0, pi_y = NA_real_)
if (has_age) {
  # national share of the victims aged 15-44 and share of men among them,
  # interpolated in the years without a table
  vic <- read_csv("output/tables/homicide_share_15_44_national.csv", show_col_types = FALSE)
  fill <- function(x, year) approx(year[is.finite(x)], x[is.finite(x)], year, rule = 2)$y
  age_p <- read_csv(f_age, show_col_types = FALSE) |>
    filter(use_1957 | year != 1957) |>
    # the 1979 microdata lack two departments (see `short` above)
    semi_join(md |> filter(!is.na(d), year < 1979 | !is.na(h_eevv)), by = c("unit", "year"))
  # the national series of 15-44; `out`: years whose homicides are not used
  nat_y_of <- function(out = NULL) age_p |>
    summarise(dy = sum(dm_15_44 + df_15_44), dm_y = sum(dm_15_44), d_cov = sum(d_cov), .by = year) |>
    right_join(tibble(year = yrs), by = "year") |>
    left_join(vic |> filter(!year %in% out) |> transmute(year, vy = hom_male_15_44 + hom_female_15_44, a = a_15_44, pi_y = pi_15_44, src_v = source), by = "year") |>
    # the anuario tables of 1923-1930 lack departments: they give the ages
    # of the victims, not their number
    left_join(pan |> filter(!year %in% out) |> summarise(v_cov = sum(h_anu[!is.na(h_anu)]) / sum(d[!is.na(h_anu)]), .by = year), by = "year") |>
    arrange(year) |>
    mutate(a = fill(a, year), pi_y = fill(pi_y, year),
           v_y = ifelse(!is.na(vy) & src_v != "anuarios", vy / dy, a * v_cov * d_cov / dy),
           # years with ages and no national count of victims (1943-44, 1970, 1971, 1973, 1978)
           v_y = ifelse(!is.na(dy) & !is.finite(v_y), a * fill(ifelse(!is.na(vy) & src_v != "anuarios", vy / a, v_cov * d_cov) / d_cov, year) * d_cov / dy, v_y),
           m0 = (dm_y / dy - v_y * pi_y) / (1 - v_y),
           rho_y = fill(ifelse(year %in% out, NA, log(m0 / (1 - m0))), year))
  nat_y <- nat_y_of()
  md <- md |>
    select(-y_y, -q_y, -k_y, -rho_y, -pi_y) |>
    left_join(age_p |> select(unit, year, dmy = dm_15_44, dfy = df_15_44, d_cov), by = c("unit", "year")) |>
    left_join(nat_y |> select(year, a_y = a, pi_y, rho_y), by = "year") |>
    mutate(y_y = log(dmy / dfy), q_y = 1 / dmy + 1 / dfy, k_y = a_y * d_cov / (dmy + dfy)) |>
    arrange(unit, year)
  say("unit-years with ages 15-44:", sum(!is.na(md$y_y)), "| years:", n_distinct(md$year[!is.na(md$y_y)]))
}

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 3. model ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# log sex ratio of all deaths given the non-violent log sex ratio (delta) and
# the share of homicides in deaths on the scale of `link` (eta)
g_sr <- function(delta, eta, p = pi_m) {
  h <- il(eta)
  ed <- exp(delta)
  log((1 - h) * ed + h * p * (1 + ed)) - log((1 - h) + h * (1 - p) * (1 + ed))
}

# the same at ages 15-44: k turns the share in all deaths into the share in
# the deaths of 15-44, p is the male share of the victims
g_y <- function(delta, eta, k, p) {
  h <- pmin(k * il(eta), 0.95)
  ed <- exp(delta)
  log((1 - h) * ed + h * p * (1 + ed)) - log((1 - h) + h * (1 - p) * (1 + ed))
}

x0 <- c(lk(0.01), 0, 0, 0)
P0 <- c(2, 0.3, 0.5, 0.3)^2 # prior variances of eta, u, beta and u_y in the first year

# model data as year x unit matrices (dat is sorted by unit, then year)
prep <- function(dat) {
  n <- length(yrs)
  mat <- function(v) matrix(v, nrow = n)
  list(n = n, K = n_distinct(dat$unit), year = yrs, rho = dat$rho[seq_len(n)], y_w = dat$y_w[seq_len(n)],
       W = mat(dat$w), y_a = mat(dat$y_a), q_a = mat(dat$q_a), y_e = mat(dat$y_e), q_e = mat(dat$q_e),
       y_p = mat(dat$y_p), q_p = mat(dat$q_p), y_sr = mat(dat$y_sr), q_sr = mat(dat$q_sr),
       y_y = mat(dat$y_y), q_y = mat(dat$q_y), k_y = mat(dat$k_y), rho_y = dat$rho_y[seq_len(n)], pi_y = dat$pi_y[seq_len(n)], het = attr(dat, "het"))
}

# extended Kalman filter for all units jointly (state: eta, u, beta of each
# unit). observations are processed one at a time; the units are linked only
# by the national WHO observation.
# the anuario observation is a mixture of three cases:
#   regular      error with sd s_a
#   gross error  the cell is wrong: error with sd sqrt(s_a^2 + s_out^2)
#   jump         the cell is right and eta moved by more than a random-walk
#                step since last year: eta gets an extra sd s_jump first
#                (jumps are allowed only before eta_break; in a year without
#                an anuario cell their variance, p_jump s_jump^2, is added to
#                the random-walk step)
# the three updates are collapsed to one Gaussian by moment matching, so an
# ambiguous cell leaves a wide variance and the next years decide.
# returns the log-likelihood and, if asked, the smoothed states and the
# probabilities of gross error and jump of each anuario cell (as seen by the
# filter when the cell arrives).
# par: see par_names. the sds of eta, u and of the sex-ratio error differ
# before and from `eta_break`. with 15 parameters instead of 11 the model has
# the fourth state (u_y) and reads the sex ratio of ages 15-44; with 16 it
# has six states and treats the two ratios together (SYC in the header).
kf_joint <- function(m, par, smooth = FALSE) {
  n <- m$n
  K <- m$K
  age <- length(par) >= 15
  joint <- length(par) == 16
  if (joint) stopifnot(!is.null(m$het))
  nk <- if (joint) 6 else if (age) 4 else 3 # states per unit
  ns <- nk * K
  ie <- seq(1, ns, nk)
  iu <- ie + 1
  ib <- ie + 2
  hist <- m$year < eta_break
  x <- rep(c(x0, 0, 0)[1:nk], K)
  P <- diag(rep(c(P0, 0, 0)[1:nk], K))
  s_eta2 <- ifelse(hist, par[1], par[2])^2
  s_u2 <- ifelse(hist, par[3], par[4])^2
  y_a <- m$y_a; y_e <- m$y_e; y_p <- m$y_p; y_sr <- m$y_sr; y_w <- m$y_w; W <- m$W; rho <- m$rho
  V_s <- ifelse(hist, par[5], par[6])^2 + m$q_sr # the vector recycles down the years
  V_a <- par[7]^2 + m$q_a
  if (age) {
    iy <- ie + 3
    y_y <- m$y_y; k_y <- m$k_y; rho_y <- m$rho_y; pi_y <- m$pi_y
    s_uy2 <- ifelse(hist, par[12], par[13])^2
    V_y <- ifelse(hist, par[14], par[15])^2 + m$q_y
  }
  if (joint) {
    # stationary deviations of the victims of the unit from the national
    # ones: log share aged 15-44 (ca) and logit share of men (cp)
    ia <- ie + 4
    ip <- ie + 5
    het <- m$het
    P[cbind(ia, ia)] <- het$sd_a^2
    P[cbind(ip, ip)] <- het$sd_p^2
    P[cbind(ia, ip)] <- P[cbind(ip, ia)] <- het$cor * het$sd_a * het$sd_p
    fv <- rep(1, ns)
    fv[c(ia, ip)] <- het$phi
    ffv <- tcrossprod(fv)
    D5 <- cbind(0, diag(5), -diag(5))
    l_pi <- qlogis(pi_m)
    l_piy <- qlogis(pi_y)
    q_het <- (1 - het$phi^2) * c(het$sd_a^2, het$sd_p^2, het$cor * het$sd_a * het$sd_p)
    s_uuy <- par[16] * sqrt(s_u2 * s_uy2)
    # the deaths of 15-44 are part of all deaths: the sampling covariance of
    # the two log ratios is the variance of the ratio of all ages
    C_sy <- m$q_sr
  }
  V_e <- s_e^2 + m$q_e
  V_p <- par[8]^2 + m$q_p
  p_out <- par[10]
  p_jump <- par[11]
  mix <- p_out + p_jump > 0
  lp_mix <- log(c(1 - p_out - p_jump, p_out, p_jump))
  ll <- 0
  e <- 1e-4
  upd <- function(idx, Hs, v, R) {
    PH <- if (length(idx) == 1) P[, idx] * Hs else drop(P[, idx, drop = FALSE] %*% Hs)
    S <- sum(Hs * PH[idx]) + R
    x <<- x + PH * (v / S)
    P <<- P - tcrossprod(PH) / S
    ll <<- ll - 0.5 * (log(2 * pi * S) + v^2 / S)
  }
  # the two sex ratios of a unit-year together, with correlated errors
  upd2 <- function(idx, H, v, R) { # H: states x 2
    PH <- P[, idx] %*% H
    S <- crossprod(H, PH[idx, ]) + R
    ds <- S[1, 1] * S[2, 2] - S[1, 2]^2
    Si <- matrix(c(S[2, 2], -S[1, 2], -S[1, 2], S[1, 1]), 2) / ds
    G <- PH %*% Si
    x <<- x + drop(G %*% v)
    P <<- P - tcrossprod(G, PH)
    ll <<- ll - 0.5 * (2 * log(2 * pi) + log(ds) + sum(v * drop(Si %*% v)))
  }
  # anuario observation of eta_i: regular, gross error or jump
  upd_mix <- function(i, v, R) {
    PH <- P[, i]
    PH3 <- PH
    PH3[i] <- PH3[i] + s_jump^2
    S <- c(PH[i] + R, PH[i] + R + s_out^2, PH3[i] + R)
    l <- lp_mix + dnorm(v, 0, sqrt(S), log = TRUE)
    lmax <- max(l)
    lsum <- lmax + log(sum(exp(l - lmax)))
    w <- exp(l - lsum)
    d1 <- PH * (v / S[1])
    d2 <- PH * (v / S[2])
    d3 <- PH3 * (v / S[3])
    dm <- w[1] * d1 + w[2] * d2 + w[3] * d3
    Pn <- P - tcrossprod(PH) * (w[1] / S[1] + w[2] / S[2]) - tcrossprod(PH3) * (w[3] / S[3]) +
      w[1] * tcrossprod(d1 - dm) + w[2] * tcrossprod(d2 - dm) + w[3] * tcrossprod(d3 - dm)
    Pn[i, i] <- Pn[i, i] + w[3] * s_jump^2
    P <<- Pn
    x <<- x + dm
    ll <<- ll + lsum
    w
  }
  if (smooth) {
    xp <- xf <- matrix(NA_real_, n, ns)
    Pp <- Pf <- array(NA_real_, c(ns, ns, n))
    pout <- pjmp <- matrix(NA_real_, n, K)
  }
  for (t in seq_len(n)) {
    if (t > 1) {
      if (joint) {
        x <- x * fv
        P <- P * ffv
        P[cbind(iu, iy)] <- P[cbind(iy, iu)] <- P[cbind(iu, iy)] + s_uuy[t]
        P[cbind(ia, ip)] <- P[cbind(ip, ia)] <- P[cbind(ia, ip)] + q_het[3]
      }
      d <- diag(P)
      if (joint) {
        d[ia] <- d[ia] + q_het[1]
        d[ip] <- d[ip] + q_het[2]
      }
      d[ie] <- d[ie] + s_eta2[t]
      d[iu] <- d[iu] + s_u2[t]
      d[ib] <- d[ib] + par[9]^2
      if (age) d[iy] <- d[iy] + s_uy2[t]
      # before eta_break a jump can happen in any year: where the anuario
      # cell is missing its variance goes into the step (with a cell, the
      # mixture below deals with it)
      if (mix && hist[t]) {
        noa <- is.na(y_a[t, ])
        d[ie[noa]] <- d[ie[noa]] + p_jump * s_jump^2
      }
      diag(P) <- d
    }
    if (smooth) { xp[t, ] <- x; Pp[, , t] <- P }
    for (k in seq_len(K)) {
      i <- ie[k]
      # the sources without gross errors go first, so that the anuario cell
      # is judged against everything else known about the year
      if (!is.na(y_e[t, k])) upd(i, 1, y_e[t, k] - x[i], V_e[t, k])
      if (!is.na(y_p[t, k])) upd(c(i, i + 2L), c(1, 1), y_p[t, k] - x[i] - x[i + 2L], V_p[t, k])
      if (joint) {
        has_s <- !is.na(y_sr[t, k])
        has_y <- !is.na(y_y[t, k])
        if (has_s || has_y) {
          idx <- i + c(0L, 1L, 3L, 4L, 5L) # eta, u, u_y, ca, cp
          # the point and its ten neighbours (central differences) in one call
          Z <- x[idx] + e * D5
          f <- rbind(g_sr(rho[t] + Z[2, ], Z[1, ], plogis(l_pi + Z[5, ])),
                     g_y(rho_y[t] + Z[3, ], Z[1, ], k_y[t, k] * exp(Z[4, ]), plogis(l_piy[t] + het$b_y * Z[5, ])))
          H <- (f[, 2:6] - f[, 7:11]) / (2 * e)
          v <- c(y_sr[t, k], y_y[t, k]) - f[, 1]
          if (has_s && has_y) upd2(idx, t(H), v, matrix(c(V_s[t, k], C_sy[t, k], C_sy[t, k], V_y[t, k]), 2))
          else if (has_s) upd(idx, H[1, ], v[1], V_s[t, k])
          else upd(idx, H[2, ], v[2], V_y[t, k])
        }
      }
      if (!joint && !is.na(y_sr[t, k])) {
        dl <- rho[t] + x[i + 1L]
        Hs <- c((g_sr(dl, x[i] + e) - g_sr(dl, x[i] - e)) / (2 * e),
                (g_sr(dl + e, x[i]) - g_sr(dl - e, x[i])) / (2 * e))
        upd(c(i, i + 1L), Hs, y_sr[t, k] - g_sr(dl, x[i]), V_s[t, k])
      }
      if (age && !joint && !is.na(y_y[t, k])) {
        dl <- rho_y[t] + x[i + 3L]
        Hs <- c((g_y(dl, x[i] + e, k_y[t, k], pi_y[t]) - g_y(dl, x[i] - e, k_y[t, k], pi_y[t])) / (2 * e),
                (g_y(dl + e, x[i], k_y[t, k], pi_y[t]) - g_y(dl - e, x[i], k_y[t, k], pi_y[t])) / (2 * e))
        upd(c(i, i + 3L), Hs, y_y[t, k] - g_y(dl, x[i], k_y[t, k], pi_y[t]), V_y[t, k])
      }
      if (!is.na(y_a[t, k])) {
        if (mix) {
          w <- upd_mix(i, y_a[t, k] - x[i], V_a[t, k])
          if (smooth) { pout[t, k] <- w[2]; pjmp[t, k] <- w[3] }
        } else {
          upd(i, 1, y_a[t, k] - x[i], V_a[t, k])
        }
      }
    }
    if (!is.na(y_w[t])) {
      # national share of violent deaths = sum of unit shares weighted by deaths
      sw <- sum(W[t, ] * il(x[ie]))
      upd(ie, dlk(sw) * W[t, ] * dil(x[ie]), y_w[t] - lk(sw), s_w^2)
    }
    if (smooth) { xf[t, ] <- x; Pf[, , t] <- P }
  }
  if (!smooth) return(ll)
  xs <- xf
  Ps <- Pf
  for (t in (n - 1):1) {
    C <- (if (joint) Pf[, , t] * rep(fv, each = ns) else Pf[, , t]) %*% solve(Pp[, , t + 1] + diag(1e-12, ns))
    xs[t, ] <- xf[t, ] + drop(C %*% (xs[t + 1, ] - xp[t + 1, ]))
    Ps[, , t] <- Pf[, , t] + C %*% (Ps[, , t + 1] - Pp[, , t + 1]) %*% t(C)
  }
  sds <- sqrt(pmax(apply(Ps, 3, diag), 0)) # ns x n
  list(ll = ll, eta = xs[, ie], u = xs[, iu], beta = xs[, ib],
       sd_eta = t(sds[ie, ]), sd_u = t(sds[iu, ]), sd_beta = t(sds[ib, ]), p_out = pout, p_jump = pjmp)
}

# run the model on a long table (sorted by unit, then year). sd_eta is the
# corrected sd (see "intervals" in the header) and sd_eta_model the one of the smoother
run_model <- function(dat, par, smooth = FALSE) {
  o <- kf_joint(prep(dat), par, smooth = smooth)
  if (!smooth) return(o)
  tibble(unit = dat$unit, year = dat$year, eta = c(o$eta), sd_eta = c(o$sd_eta), u = c(o$u), sd_u = c(o$sd_u),
         beta = c(o$beta), sd_beta = c(o$sd_beta), p_outlier = c(o$p_out), p_jump = c(o$p_jump),
         # counts of the whole unit that this run reads (not those of a part, nor the hidden ones)
         known = !is.na(dat$y_e) | (!is.na(dat$y_a) & is.na(dat$h_part) & coalesce(p_outlier, 0) <= 0.5)) |>
    mutate(intl_distance(year, year[known]), .by = unit) |>
    mutate(sd_eta_model = sd_eta, k_count = 1 / (1 / kb + 1 / ka),
           sd_eta = intl_widen(sd_eta_model, kb, ka, link = link, national = "known", between = TRUE)) |>
    select(-kb, -ka, -known)
}

par_names <- c("s_eta_hist", "s_eta_mod", "s_u_hist", "s_u_mod", "s_0_hist", "s_0_mod", "s_a", "s_p", "s_b", "p_out", "p_jump",
               "s_uy_hist", "s_uy_mod", "s_0y_hist", "s_0y_mod", "r_u")
# nine sds on the log scale and, with `mixture`, the two probabilities on
# the logit scale. the likelihood has more than one local maximum, so every
# starting point given is tried and the best is kept.
# the gradient is the one optim computes by itself (central differences,
# step 1e-3), split among the processes of the cluster.
# age = TRUE adds the four sds of the 15-44 equation (starts of length 13).
# `fixed`: parameters held at a value (named, on the natural scale).
fit_par <- function(dat, mixture = TRUE, starts, age = FALSE, joint = FALSE, fixed = NULL, p0 = c(0.05, 0.03), clus = cl, reltol = 1e-8) {
  nm <- par_names[c(1:9, if (mixture) 10:11, if (age) 12:15, if (joint) 16)]
  prob <- nm %in% c("p_out", "p_jump")
  corr <- nm == "r_u"
  free <- !(nm %in% names(fixed))
  expand <- function(lp) {
    v <- setNames(numeric(length(nm)), nm)
    v[free] <- ifelse(prob[free], plogis(lp), ifelse(corr[free], tanh(lp), exp(lp)))
    if (length(fixed)) v[names(fixed)] <- fixed
    if (!mixture) v <- c(v, p_out = 0, p_jump = 0)
    unname(v)
  }
  m <- prep(dat)
  obj <- function(lp) -kf_joint(m, expand(lp))
  h <- 1e-3
  if (is.null(clus)) {
    gr <- NULL
  } else {
    obj_w <- function(lp) -kf_joint(m_w, expand_w(lp))
    environment(obj_w) <- globalenv()
    expand_w <- expand
    environment(expand_w) <- list2env(list(nm = nm, prob = prob, corr = corr, free = free, fixed = fixed, mixture = mixture), parent = globalenv())
    m_w <- m
    parallel::clusterExport(clus, c("m_w", "expand_w"), envir = environment())
    gr <- function(lp) {
      k <- length(lp)
      pts <- c(lapply(seq_len(k), function(j) { lp[j] <- lp[j] + h; lp }), lapply(seq_len(k), function(j) { lp[j] <- lp[j] - h; lp }))
      v <- unlist(parallel::parLapplyLB(clus, pts, obj_w, chunk.size = 1))
      (v[seq_len(k)] - v[k + seq_len(k)]) / (2 * h)
    }
  }
  best <- NULL
  for (s0 in starts) {
    v0 <- c(s0[1:9], if (mixture) p0, if (age) s0[10:13], if (joint) s0[14])
    lp0 <- suppressWarnings(ifelse(prob, qlogis(v0), ifelse(corr, atanh(v0), log(v0))))[free]
    o <- optim(lp0, obj, gr, method = "BFGS", control = list(maxit = 300, reltol = reltol))
    if (is.null(best) || o$value < best$value) best <- o
  }
  p <- expand(best$par)
  list(par = setNames(p, par_names[seq_along(p)]), ll = -best$value, conv = best$convergence, k = length(best$par))
}
aic_of <- function(f) 2 * f$k - 2 * f$ll

cl <- NULL
if (n_cores > 1) {
  cl <- parallel::makeCluster(n_cores)
  parallel::clusterExport(cl, c("kf_joint", "prep", "run_model", "g_sr", "g_y", "lk", "il", "dil", "dlk", "link", "yrs", "pi_m", "s_e", "s_w",
                                "s_out", "s_jump", "eta_break", "x0", "P0", "intl_distance", "intl_widen", "intl_widen_forms", "intl_widen_par"))
  parallel::clusterEvalQ(cl, suppressPackageStartupMessages(library(dplyr)))
}

f_par <- "output/tables/homicide_backcast_parameters.csv"
f_par_age <- "output/tables/homicide_backcast_age_parameters.csv"
lab_main <- "ages 15-44 and all ages (SYC)"
lab_s <- "all ages (S)"
lab_plain <- "all ages, regular anuario errors only"
# 3a. all ages only: S, and S without gross errors and jumps (comparisons) ------
if (reuse) {
  read_fit <- function(z, k) list(par = setNames(z$estimate, z$term), ll = z$loglik[1], conv = z$convergence[1], k = k)
  old <- read_csv(f_par_age, show_col_types = FALSE)
  fit_s <- read_fit(old |> filter(model == "S"), 11)
  fit_plain <- read_fit(read_csv(f_par, show_col_types = FALSE) |> filter(model == lab_plain), 9)
  say("parameters of the last run, not estimated again")
} else {
  say("estimating all ages: regular anuario errors only...")
  fit_plain <- fit_par(md, mixture = FALSE, starts = list(c(0.18, 0.14, 0.013, 0.013, 0.02, 0.02, 0.26, 0.06, 0.11)))
  say("  loglik", round(fit_plain$ll, 1), "| AIC", round(aic_of(fit_plain), 1))
  say("... with gross errors and jumps")
  fit_s <- fit_par(md, mixture = TRUE, starts = list(c(0.18, 0.14, 0.013, 0.013, 0.02, 0.02, 0.15, 0.06, 0.11),
                                                     c(0.24, 0.14, 0.02, 0.009, 0.04, 0.009, 0.09, 0.05, 0.11)))
  say("  loglik", round(fit_s$ll, 1), "| AIC", round(aic_of(fit_s), 1))
  print(round(rbind(plain = fit_plain$par, mixture = fit_s$par), 4))
}

# 3b. with the deaths of ages 15-44: Y, SY and SYC ------
# how much the victims of a unit differ from the national ones, measured in
# the microdata from 1980 (1979 lacks two departments), without the years
# `out`: moments after taking away the sampling variance
vic_u <- read_csv("output/tables/homicide_victims_unit_1979-2019.csv", show_col_types = FALSE)
het_of <- function(out = NULL) {
  z <- vic_u |> filter(year >= 1980, !year %in% out) |>
    mutate(A = sum(hom_15_44) / sum(hom), PM = sum(hom_male) / sum(hom), PY = sum(hom_male_15_44) / sum(hom_15_44), .by = year) |>
    transmute(unit, year,
              la = log(hom_15_44 / hom / A), qa = (1 - A) / (A * hom),
              lp = log((hom_male + 0.5) / (hom - hom_male + 0.5)) - qlogis(PM), qp = 1 / (hom * PM * (1 - PM)),
              ly = log((hom_male_15_44 + 0.5) / (hom_15_44 - hom_male_15_44 + 0.5)) - qlogis(PY))
  v_a <- mean(z$la^2) - mean(z$qa)
  v_p <- mean(z$lp^2) - mean(z$qp)
  # persistence: autocovariances at 1 to 15 years over the variance
  pr <- inner_join(z, z, by = "unit", suffix = c("", "2"), relationship = "many-to-many") |> mutate(lag = year2 - year) |> filter(lag %in% 1:15) |>
    summarise(ra = mean(la * la2) / v_a, rp = mean(lp * lp2) / v_p, .by = lag)
  phi <- optimize(function(f) sum((pr$ra - f^pr$lag)^2 + (pr$rp - f^pr$lag)^2), c(0.5, 0.999))$minimum
  list(sd_a = sqrt(v_a), sd_p = sqrt(v_p), cor = mean(z$la * z$lp) / sqrt(v_a * v_p),
       b_y = (mean(z$lp * z$ly) - mean(z$qp)) / v_p, phi = phi)
}
with_het <- function(dat, h) { attr(dat, "het") <- h; dat }
dat_of <- list(S = md, Y = md |> mutate(y_sr = ifelse(is.na(y_y), y_sr, NA)), SY = md, SYC = with_het(md, het_of()))
print(round(unlist(het_of()), 3))
st <- list(c(unname(fit_s$par[1:9]), 0.03, 0.015, 0.05, 0.02), c(unname(fit_s$par[1:9]), 0.01, 0.03, 0.02, 0.005))
# Y reads all ages from 1979 only in two unit-years: the two sds that
# belong to that equation in those years are held at their value in S
fix_y <- fit_s$par[c("s_u_mod", "s_0_mod")]
if (reuse) {
  fit_y <- read_fit(old |> filter(model == "Y"), 13)
  fit_sy <- read_fit(old |> filter(model == "SY"), 15)
} else {
  say("variants with ages 15-44: Y...")
  fit_y <- fit_par(dat_of$Y, starts = st, age = TRUE, fixed = fix_y)
  say("  loglik", round(fit_y$ll, 1), "... SY")
  fit_sy <- fit_par(dat_of$SY, starts = st, age = TRUE)
  say("  loglik", round(fit_sy$ll, 1)) # not comparable among S, Y and SY: different data
}
if (reuse) {
  fit_syc <- read_fit(old |> filter(model == "SYC"), 16)
} else {
  say("variant SYC...")
  fit_syc <- fit_par(dat_of$SYC, starts = list(c(pmax(unname(fit_sy$par[c(1:9, 12:15)]), 0.003), 0.7)), age = TRUE, joint = TRUE, p0 = unname(fit_sy$par[10:11]))
  say("  loglik", round(fit_syc$ll, 1)) # same data as SY
}
fits <- list(S = fit_s, Y = fit_y, SY = fit_sy, SYC = fit_syc)
par_of <- lapply(fits, `[[`, "par")
print(round(bind_rows(par_of), 4) |> as.data.frame())

# the model: SYC. from here `md` and `fit1` are its data and its parameters
fit1 <- fit_syc
md <- dat_of$SYC
row_of <- function(f, model, used) tibble(model, term = names(f$par), estimate = f$par, loglik = f$ll, aic = aic_of(f), convergence = f$conv, used)
pars <- bind_rows(row_of(fit_syc, lab_main, TRUE), row_of(fit_s, lab_s, FALSE), row_of(fit_plain, lab_plain, FALSE))
write_csv(pars, f_par)
bind_rows(lapply(names(fits), function(k) tibble(model = k, term = names(par_of[[k]]), estimate = par_of[[k]], loglik = fits[[k]]$ll, convergence = fits[[k]]$conv))) |>
  write_csv(f_par_age)

# anuario cells read as gross errors or as jumps with every source in the model
flag <- run_model(md, fit1$par, smooth = TRUE) |> transmute(unit, year, p_outlier, p_jump)
say("anuario cells:", sum(!is.na(flag$p_outlier)), "| probability of gross error over 0.5:", sum(flag$p_outlier > 0.5, na.rm = TRUE),
    "| of jump over 0.5:", sum(flag$p_jump > 0.5, na.rm = TRUE))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 4. validation: hidden blocks ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
blocks <- list("1946-1965" = 1946:1965, "1946-1953" = 1946:1953, "1954-1965" = 1954:1965, "1979-1984" = 1979:1984, "1985-1997" = 1985:1997, "1998-2010" = 1998:2010)
variants <- tribble(
  ~variant, ~use_sr, ~use_pol, ~offset, ~use_tot,
  "N: nothing in the block", FALSE, FALSE, TRUE, FALSE,
  "S: sex ratio", TRUE, FALSE, TRUE, FALSE,
  "P: Policia", FALSE, TRUE, TRUE, FALSE,
  "SP: sex ratio + Policia", TRUE, TRUE, TRUE, FALSE,
  "T: national total", FALSE, FALSE, TRUE, TRUE,
  "ST: sex ratio + national total", TRUE, FALSE, TRUE, TRUE
)
s_w_who <- s_w
flagged <- with(filter(flag, p_outlier > 0.5), paste(unit, year))

runs <- expand_grid(b = names(blocks), i = seq_len(nrow(variants)))
one_run <- function(j) {
  b <- runs$b[j]
  vv <- variants[runs$i[j], ]
  inb <- md$year %in% blocks[[b]]
  has_pol <- any(!is.na(md$y_p[inb]))
  if (vv$use_pol && !has_pol) return(NULL)
  dat <- if (vv$offset) md else md0
  truth <- ifelse(is.na(dat$y_e), dat$y_t, dat$y_e)
  q_truth <- ifelse(is.na(dat$y_e), dat$q_a, dat$q_e)
  dat$y_a[inb] <- NA
  dat$y_e[inb] <- NA
  dat$y_w[inb] <- NA # 1950
  if (!vv$use_sr) dat$y_sr[inb] <- dat$y_y[inb] <- NA
  if (!vv$use_pol) dat$y_p[inb] <- NA
  # national total of the hidden homicides, year by year, through the
  # national observation of the model (the one of the WHO): the share of
  # homicides in the deaths of the units that have a count that year
  s_w <<- s_w_who
  if (vv$use_tot) {
    ok <- inb & !is.na(truth) & !(paste(dat$unit, dat$year) %in% flagged)
    tot <- tibble(year = dat$year, h = ifelse(ok, il(truth) * dat$d, 0), dd = ifelse(ok, dat$d, 0)) |>
      mutate(yw = ifelse(sum(dd) > 0, lk(sum(h) / sum(dd)), NA), ww = dd / sum(dd), .by = year)
    use <- inb & !is.na(tot$yw)
    dat$y_w[use] <- tot$yw[use]
    dat$w[use] <- tot$ww[use]
    s_w <<- 0.01 # the total is known, not estimated
  }
  p <- if (vv$offset) fit1$par else fit0$par
  sm <- run_model(dat, p, smooth = TRUE)
  s_w <<- s_w_who
  sm |>
    mutate(block = b, variant = vv$variant, truth = truth, q_truth = q_truth,
           s_obs = ifelse(max(blocks[[b]]) <= 1965, p[["s_a"]], s_e),
           d = dat$d, pop = dat$pop, in_block = inb) |>
    select(-p_outlier, -p_jump) |>
    left_join(flag |> transmute(unit, year, p_flag = p_outlier), by = c("unit", "year")) |>
    filter(in_block, !is.na(truth), is.na(p_flag) | p_flag <= 0.5)
}
if (is.null(cl)) {
  val <- lapply(seq_len(nrow(runs)), one_run)
} else {
  parallel::clusterEvalQ(cl, suppressPackageStartupMessages({library(dplyr); library(tidyr)}))
  parallel::clusterExport(cl, c("runs", "variants", "blocks", "md", "fit1", "flag", "flagged", "s_w_who"))
  val <- parallel::parLapplyLB(cl, seq_len(nrow(runs)), one_run, chunk.size = 1)
}
val <- bind_rows(val) |>
  group_by(block, unit) |>
  mutate(h_obs_mean = mean(il(truth[variant == variant[1]]))) |>
  ungroup() |>
  mutate(level = ifelse(h_obs_mean >= 0.03, "homicides >= 3 % of deaths", "homicides < 3 % of deaths"),
         covered = abs(truth - eta) <= z90 * sqrt(sd_eta^2 + s_obs^2 + q_truth))

val_stats <- function(z) {
  z |> mutate(tw = truth - mean(truth), ew = eta - mean(eta), .by = unit) |>
    summarise(n = n(), units = n_distinct(unit),
              r_log = cor(truth, eta), r_log_within = cor(tw, ew),
              rmse_log = sqrt(mean((eta - truth)^2)), bias_log = mean(eta - truth),
              coverage90 = mean(covered), mean_sd_eta = mean(sd_eta),
              ratio_pred_obs = sum(il(eta) * d) / sum(il(truth) * d))
}
val_tab <- bind_rows(
  val |> group_by(block, variant) |> group_modify(~ val_stats(.x)) |> mutate(level = "all units"),
  val |> group_by(block, variant, level) |> group_modify(~ val_stats(.x))
) |>
  ungroup() |>
  mutate(variant = factor(variant, variants$variant)) |>
  arrange(block, level, variant)
write_csv(val_tab, "output/tables/homicide_backcast_validation.csv")
# the predictions themselves, one row per block, variant and unit-year
val |>
  transmute(block, variant, unit, year, deaths_reg = d, pop, hom_obs = il(truth) * d, hom_pred = il(eta) * d,
            hom_pred_lo90 = il(eta - z90 * sd_eta) * d, hom_pred_hi90 = il(eta + z90 * sd_eta) * d,
            rate_obs = 1e5 * hom_obs / pop, rate_pred = 1e5 * hom_pred / pop, sd_log_share = sd_eta, sd_log_share_model = sd_eta_model, covered90 = covered) |>
  write_csv("output/tables/homicide_backcast_validation_predictions.csv")
cat("\n== validation: hidden blocks ==\n")
print(as.data.frame(val_tab |> mutate(across(where(is.numeric), ~ round(.x, 2)))), row.names = FALSE)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 5. estimates with every source ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
sm <- run_model(md, fit1$par, smooth = TRUE)
est <- md |>
  left_join(sm, by = c("unit", "year")) |>
  mutate(
    h_est = il(eta), h_lo = il(eta - z90 * sd_eta), h_hi = il(eta + z90 * sd_eta),
    hom_est = h_est * d_adj, hom_lo = h_lo * d_adj, hom_hi = h_hi * d_adj,
    rate_est = 1e5 * hom_est / pop, rate_lo = 1e5 * hom_lo / pop, rate_hi = 1e5 * hom_hi / pop,
    sr_nonviolent = exp(rho + u),
    sources = paste0(ifelse(!is.na(y_sr), "S", ""), ifelse(!is.na(y_t), "A", ""), ifelse(!is.na(h_part), "B", ""), # B: count of a part of the unit
                     ifelse(!is.na(y_p), "P", ""), ifelse(!is.na(y_e), "E", "")),
    sources = ifelse(sources == "", "none", sources)
  )

est |>
  transmute(unit, unit_label = unit_lab[unit], year, deaths_reg = d, deaths_adj = d_adj, partial_year = partial,
            pop, sex_ratio_deaths = exp(y_sr), sex_ratio_15_44 = exp(y_y), sr_nonviolent, hom_anuario = h_anu, hom_from_part = h_part,
            hom_policia = h_pol, hom_eevv = h_eevv, sources, share_est = h_est, share_lo90 = h_lo,
            share_hi90 = h_hi, hom_est, hom_lo90 = hom_lo, hom_hi90 = hom_hi, rate_est,
            rate_lo90 = rate_lo, rate_hi90 = rate_hi, sd_log_share = sd_eta,
            sd_log_share_model = sd_eta_model, years_to_count = k_count, # sd before the correction, and k
            anuario_gross_error_prob = p_outlier, anuario_jump_prob = p_jump,
            # smoothed log ratio of the Policia to the vital-statistics count, in the years the model uses the Policia
            # (beta is on the scale of `link`; the ratio of the two counts is il(eta + beta) / il(eta))
            police_bias_log = ifelse(year %in% pol_years, log(il(eta + beta) / il(eta)), NA),
            police_bias_sd = ifelse(year %in% pol_years, sd_beta, NA)) |>
  write_csv("output/tables/homicide_backcast_dept_1915-2019.csv")

# the counts added in December 2026, each one hidden and predicted from the rest
# (runs of consecutive years together), and Valle 1977, which is not read
new_c <- bind_rows(
  tibble(unit = c("valle_del_cauca", "tolima"), year = c(1959, 1961), count = "whole unit"),
  whole |> transmute(unit, year, count = "whole unit"),
  part_obs |> transmute(unit, year, count = paste("part of the unit:", dep), n_part = h)
) |> arrange(unit, year) |> mutate(run = cumsum(c(TRUE, diff(year) > 1 | unit[-1] != unit[-n()])))
new_chk <- bind_rows(lapply(unique(new_c$run), function(r) {
  z <- new_c |> filter(run == r)
  dat <- md
  dat$y_a[paste(dat$unit, dat$year) %in% paste(z$unit, z$year)] <- NA
  run_model(dat, fit1$par, smooth = TRUE) |> inner_join(z, by = c("unit", "year"))
})) |>
  left_join(est |> select(unit, year, d_adj, h_anu, h_part, hom_est, hom_lo, hom_hi, h_pol), by = c("unit", "year")) |>
  transmute(unit, year, count, n_part, hom_count = coalesce(h_anu, h_part), hom_hidden = il(eta) * d_adj,
            hidden_lo90 = il(eta - z90 * sd_eta) * d_adj, hidden_hi90 = il(eta + z90 * sd_eta) * d_adj,
            dif_pct = 100 * (hom_hidden / hom_count - 1), hom_est, hom_lo90 = hom_lo, hom_hi90 = hom_hi, hom_policia = h_pol)
dat <- md; dat$y_w[dat$year == 1950] <- NA; dat$y_a[dat$year == 1950] <- NA
new_nat <- run_model(dat, fit1$par, smooth = TRUE) |> left_join(md |> select(unit, year, d_adj), by = c("unit", "year")) |>
  filter(year == 1950) |> summarise(hom_hidden = sum(il(eta) * d_adj)) |>
  mutate(unit = "Colombia", year = 1950, count = "whole country", hom_count = nat$v_nat[nat$year == 1950], dif_pct = 100 * (hom_hidden / hom_count - 1), hom_est = sum(est$hom_est[est$year == 1950]))
v77 <- est |> filter(unit == "valle_del_cauca", year == 1977) |>
  transmute(unit, year, count = "not read: code 148 alone", hom_count = 551, hom_est, hom_lo90 = hom_lo, hom_hi90 = hom_hi, hom_policia = h_pol)
new_chk <- bind_rows(new_chk, new_nat, v77)
write_csv(new_chk |> mutate(across(where(is.double) & !year, ~ signif(.x, 6))), "output/tables/homicide_backcast_new_counts.csv")
cat("\n== counts added in December 2026, hidden and predicted ==\n")
print(as.data.frame(new_chk |> mutate(across(where(is.double), ~ round(.x)))), row.names = FALSE)

# Policia bias: model estimate and the raw overlaps it comes from
bias <- est |>
  mutate(bias_log = log(il(eta + beta) / il(eta))) |> # beta on the scale of `link`, as a log ratio of counts
  summarise(beta_1964 = bias_log[year == 1964], beta_1972 = bias_log[year == 1972], sd_beta_1972 = sd_beta[year == 1972],
            beta_1982 = bias_log[year == 1982], beta_1992 = bias_log[year == 1992],
            log_ratio_anuario_1962_65 = mean(log(h_pol / h_anu)[year %in% 1962:1965], na.rm = TRUE),
            log_ratio_eevv_1979_84 = mean(log(h_pol / h_eevv)[year %in% 1979:1984 & h_eevv > 0], na.rm = TRUE),
            log_ratio_eevv_1985_97 = mean(log(h_pol / h_eevv)[year %in% 1985:1997], na.rm = TRUE),
            log_ratio_eevv_1998_02 = mean(log(h_pol / h_eevv)[year %in% 1998:2002], na.rm = TRUE), .by = unit)
write_csv(bias, "output/tables/homicide_backcast_police_bias.csv")
cat("\n== Policia against the vital-statistics concept (log ratios) ==\n")
print(as.data.frame(bias |> mutate(across(where(is.numeric), ~ round(.x, 2)))), row.names = FALSE)

# what each source contributes in the real gap, 1966-1978: sd of log share.
# the counts of single departments (yearbooks) are left out of these readings, so
# that they can be compared with them (115); the estimates above do use them
gap <- md$year %in% 1966:1978
gap_run <- function(label, sr, pl, who) {
  dat <- md
  dat$y_a[gap] <- NA
  if (!sr) dat$y_sr[gap] <- dat$y_y[gap] <- NA
  if (!pl) dat$y_p[gap] <- NA
  if (!who) dat$y_w[gap] <- NA
  run_model(dat, fit1$par, smooth = TRUE) |> filter(year %in% 1966:1978) |>
    summarise(sd_log_share = mean(sd_eta), share = il(mean(eta)), .by = unit) |> mutate(inputs = label)
}
gap_info <- bind_rows(gap_run("nothing", FALSE, FALSE, FALSE), gap_run("sex ratio", TRUE, FALSE, FALSE),
                      gap_run("Policia", FALSE, TRUE, FALSE), gap_run("sex ratio + Policia", TRUE, TRUE, FALSE),
                      gap_run("WHO", FALSE, FALSE, TRUE), gap_run("sex ratio + Policia + WHO", TRUE, TRUE, TRUE))
write_csv(gap_info, "output/tables/homicide_backcast_gap_information.csv")
cat("\n== 1966-1978: mean sd of log share by inputs used in the gap ==\n")
print(as.data.frame(gap_info |> select(-share) |> mutate(sd_log_share = round(sd_log_share, 2)) |>
                      pivot_wider(names_from = inputs, values_from = sd_log_share)), row.names = FALSE)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 5b. comparison of the variants: with and without ages 15-44 ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# S   all ages only (the main model until December 2026)
# Y   15-44 where there are ages, all ages where there are none
# SY  both (the deaths of 15-44 are in the two ratios: their errors are
#     not independent, which this variant ignores)
# SYC both, with the dependence and the victims of each unit: the model above
if (has_age) {
  # tasks: block x model x inputs x what the model knows about the block.
  # "known"   as in section 4: parameters and national non-violent ratio
  #           from all the data
  # "hidden"  the national non-violent ratio and the ages of the victims are
  #           computed again without any homicide of the block, and in the
  #           block they come from the years around it
  # "refit"   as hidden, and the parameters are estimated without the
  #           homicides of the block
  # computed again without the homicides of the block: the years without a
  # count of their own (1943-44, 1978) take the violent share of other years,
  # which may be hidden
  nat_hid <- lapply(blocks, function(yy) add_rho(nat, yy) |> select(year, rho) |> left_join(nat_y_of(yy) |> select(year, rho_y, pi_y, a_y = a), by = "year"))
  hide_nat <- function(dat, yy) {
    n <- nat_hid[[which(vapply(blocks, identical, TRUE, yy))]]
    i <- match(dat$year, n$year)
    dat |> mutate(rho = n$rho[i], rho_y = n$rho_y[i], pi_y = n$pi_y[i], k_y = k_y * n$a_y[i] / a_y)
  }
  hide_block <- function(dat, yy, inputs, nat) {
    inb <- dat$year %in% yy
    dat$y_a[inb] <- NA
    dat$y_e[inb] <- NA
    dat$y_w[inb] <- NA # 1950
    if (!grepl("S", inputs)) dat$y_sr[inb] <- dat$y_y[inb] <- NA
    if (!grepl("P", inputs)) dat$y_p[inb] <- NA
    if (nat) dat <- hide_nat(dat, yy)
    dat
  }

  # parameters without the homicides of each block: slow, so they are kept in
  # a table and computed again only with BACKCAST_REFIT=1 (do it when the
  # data or the model change)
  f_refit <- "output/tables/homicide_backcast_age_refit_parameters.csv"
  blocks5 <- blocks[names(blocks) != "1946-1965"]
  if (Sys.getenv("BACKCAST_REFIT") == "1") {
    tk <- expand_grid(block = names(blocks5), model = c("SYC", "Y", "SY", "S"))
    say("parameters without each block:", nrow(tk), "fits")
    one_fit <- function(i) {
      mo <- tk$model[i]
      dat <- hide_block(dat_of[[mo]], blocks5[[tk$block[i]]], "SP", TRUE)
      if (mo == "SYC") dat <- with_het(dat, het_of(blocks5[[tk$block[i]]]))
      s0 <- unname(par_of[[mo]])
      f <- fit_par(dat, starts = list(s0[c(1:9, if (mo != "S") 12:15, if (mo == "SYC") 16)]), age = mo != "S", joint = mo == "SYC",
                   fixed = if (mo == "Y") fix_y else NULL, p0 = s0[10:11], clus = NULL, reltol = 1e-6)
      tibble(block = tk$block[i], model = mo, term = names(f$par), estimate = f$par, loglik = f$ll, convergence = f$conv)
    }
    if (is.null(cl)) {
      refit <- lapply(seq_len(nrow(tk)), one_fit)
    } else {
      parallel::clusterEvalQ(cl, suppressPackageStartupMessages({library(dplyr); library(tidyr)}))
      parallel::clusterExport(cl, c("fit_par", "par_names", "tk", "dat_of", "par_of", "fix_y", "blocks", "blocks5", "hide_block", "hide_nat", "nat_hid", "with_het", "het_of", "vic_u"))
      refit <- parallel::parLapplyLB(cl, seq_len(nrow(tk)), one_fit, chunk.size = 1)
    }
    refit <- bind_rows(refit)
    write_csv(refit, f_refit)
    say("... done")
  }
  has_refit <- file.exists(f_refit)
  if (has_refit) refit <- read_csv(f_refit, show_col_types = FALSE)

  tasks <- expand_grid(block = names(blocks), model = names(par_of), inputs = c("N", "S", "SP"), nat = c("known", "hidden", if (has_refit) "refit")) |>
    filter(!(inputs == "N" & model != "S"),
           !(inputs == "SP" & block %in% c("1946-1953", "1998-2010")),
           !(nat == "refit" & block == "1946-1965"))
  one_task <- function(i) {
    z <- tasks[i, ]
    dat <- dat_of[[z$model]]
    truth <- ifelse(is.na(dat$y_e), dat$y_t, dat$y_e)
    q_truth <- ifelse(is.na(dat$y_e), dat$q_a, dat$q_e)
    p <- if (z$nat == "refit") { r <- refit[refit$block == z$block & refit$model == z$model, ]; setNames(r$estimate, r$term) } else par_of[[z$model]]
    dat_h <- hide_block(dat, blocks[[z$block]], z$inputs, z$nat != "known")
    if (z$model == "SYC" && z$nat == "refit") dat_h <- with_het(dat_h, het_of(blocks[[z$block]]))
    sm <- run_model(dat_h, p, smooth = TRUE)
    s_obs <- ifelse(max(blocks[[z$block]]) <= 1965, p[["s_a"]], s_e)
    sm |>
      transmute(block = z$block, model = z$model, inputs = z$inputs, national = z$nat, unit, year, has_age = !is.na(dat$y_y),
                deaths_reg = dat$d, pop = dat$pop, hom_obs = il(truth) * dat$d, hom_pred = il(eta) * dat$d,
                hom_pred_lo90 = il(eta - z90 * sd_eta) * dat$d, hom_pred_hi90 = il(eta + z90 * sd_eta) * dat$d,
                err_log = eta - truth, sd_log_share = sd_eta, sd_log_share_model = sd_eta_model,
                covered90 = abs(truth - eta) <= z90 * sqrt(sd_eta^2 + s_obs^2 + q_truth)) |>
      filter(year %in% blocks[[z$block]], !is.na(hom_obs))
  }
  if (is.null(cl)) {
    val_age <- lapply(seq_len(nrow(tasks)), one_task)
  } else {
    parallel::clusterEvalQ(cl, suppressPackageStartupMessages({library(dplyr); library(tidyr)}))
    parallel::clusterExport(cl, c("tasks", "dat_of", "par_of", "blocks", "hide_block", "hide_nat", "nat_hid", "with_het", "het_of", "vic_u", "z90", if (has_refit) "refit"))
    val_age <- parallel::parLapplyLB(cl, seq_len(nrow(tasks)), one_task, chunk.size = 1)
  }
  val_age <- bind_rows(val_age) |> # the cells read as gross errors stay in the table, marked
    left_join(flag |> transmute(unit, year, gross_error = !is.na(p_outlier) & p_outlier > 0.5), by = c("unit", "year"))
  write_csv(val_age |> mutate(across(where(is.double), ~ signif(.x, 6))), "output/tables/homicide_backcast_age_validation_predictions.csv")
  # SYC with everything known has to be the validation of section 4
  same <- val_age |> filter(model == "SYC", national == "known", inputs == "S", !gross_error) |>
    inner_join(val |> filter(variant == "S: sex ratio") |> transmute(block, unit, year, p0 = il(eta) * d), by = c("block", "unit", "year"))
  stopifnot(nrow(same) == sum(val$variant == "S: sex ratio"), max(abs(same$hom_pred / same$p0 - 1)) < 1e-6)

  # estimates with every source
  est_age <- bind_rows(lapply(names(par_of), function(k) run_model(dat_of[[k]], par_of[[k]], smooth = TRUE) |> mutate(model = k, .before = 1)))
  est_age |>
    left_join(md |> transmute(unit, year, has_age = !is.na(y_y), d_adj, pop, k_y, rho_y, sex_ratio_15_44 = exp(y_y)), by = c("unit", "year")) |>
    transmute(model, unit, year, has_age, deaths_adj = d_adj, pop, sex_ratio_15_44, k_15_44 = k_y, national_nonviolent_15_44 = exp(rho_y),
              hom_est = il(eta) * d_adj, hom_lo90 = il(eta - z90 * sd_eta) * d_adj, hom_hi90 = il(eta + z90 * sd_eta) * d_adj,
              rate_est = 1e5 * hom_est / pop, sd_log_share = sd_eta) |>
    mutate(across(where(is.double) & !year, ~ signif(.x, 6))) |>
    write_csv("output/tables/homicide_backcast_age_dept_1915-2019.csv")

  # 1966-78 with and without the Policia and the WHO total
  g66 <- md$year %in% 1966:1978
  gap_tab <- bind_rows(lapply(names(par_of), function(k) {
    bind_rows(lapply(c("N", "S", "P", "SP", "W", "SW", "PW", "SPW"), function(inp) {
      if (k != "S" && !grepl("S", inp)) return(NULL)
      dat <- dat_of[[k]]
      dat$y_a[g66] <- NA # yearbooks of single departments: 115 compares with them
      if (!grepl("S", inp)) dat$y_sr[g66] <- dat$y_y[g66] <- NA
      if (!grepl("P", inp)) dat$y_p[g66] <- NA
      if (!grepl("W", inp)) dat$y_w[g66] <- NA
      run_model(dat, par_of[[k]], smooth = TRUE) |> filter(year %in% 1966:1978) |> mutate(model = k, inputs = inp, .before = 1)
    }))
  }))
  gap_tab |>
    left_join(md |> select(unit, year, d_adj, h_pol), by = c("unit", "year")) |>
    transmute(model, inputs, unit, year, hom_pred = il(eta) * d_adj, hom_pred_lo90 = il(eta - z90 * sd_eta) * d_adj,
              hom_pred_hi90 = il(eta + z90 * sd_eta) * d_adj, sd_log_share = sd_eta, hom_policia = h_pol) |>
    mutate(across(where(is.double) & !year, ~ signif(.x, 6))) |>
    write_csv("output/tables/homicide_backcast_age_gap_readings.csv")
}
if (!is.null(cl)) parallel::stopCluster(cl)

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 6. figures ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ink <- "#1f1f1e"
col_src <- c("Anuarios" = "#2a78d6", "Policía" = "#eb6834", "EEVV" = "#1baf7a", "OMS (nacional)" = "#6250d6")
shp_src <- c("Anuarios" = 16, "Policía" = 17, "EEVV" = 15, "OMS (nacional)" = 18)
base <- theme_minimal(base_size = 10) +
  theme(panel.grid.minor = element_blank(), panel.grid.major = element_line(colour = "grey92", linewidth = 0.3),
        legend.position = "top", legend.title = element_blank(), strip.text = element_text(face = "bold", hjust = 0),
        plot.title = element_text(face = "bold"), plot.caption = element_text(colour = "grey40", hjust = 0))

# 6.1 rates by unit
obs_long <- est |>
  transmute(unit, year, pop, Anuarios = h_anu, `Policía` = ifelse(year %in% pol_years, h_pol, NA), EEVV = h_eevv) |>
  pivot_longer(c(Anuarios, `Policía`, EEVV), names_to = "source", values_to = "n") |>
  filter(!is.na(n), n > 0) |>
  left_join(est |> transmute(unit, year, source = "Anuarios", flagged = !is.na(p_outlier) & p_outlier > 0.5), by = c("unit", "year", "source")) |>
  mutate(rate = 1e5 * n / pop, source = factor(source, names(col_src)), flagged = replace_na(flagged, FALSE))
fig1 <- est |>
  filter(year >= 1923) |>
  ggplot(aes(year)) +
  geom_ribbon(aes(ymin = pmax(rate_lo, 0.3), ymax = pmin(rate_hi, 2000)), fill = "grey75", alpha = 0.6) +
  geom_point(data = obs_long |> filter(year >= 1923, !flagged), aes(y = rate, colour = source, shape = source), size = 0.9, alpha = 0.85) +
  geom_point(data = obs_long |> filter(year >= 1923, flagged), aes(y = rate), colour = "grey35", shape = 4, size = 1.4, stroke = 0.5) +
  geom_line(aes(y = rate_est), colour = ink, linewidth = 0.45) +
  annotate("rect", xmin = 1965.5, xmax = 1978.5, ymin = 0.3, ymax = 2000, fill = NA, colour = "grey55", linewidth = 0.25, linetype = 3) +
  scale_y_log10(breaks = c(1, 3, 10, 30, 100, 300), labels = scales::label_number(accuracy = 1)) +
  scale_colour_manual(values = col_src, drop = TRUE) +
  scale_shape_manual(values = shp_src, drop = TRUE) +
  coord_cartesian(ylim = c(1, 400)) +
  facet_wrap(~ unit_lab[unit], ncol = 3) +
  labs(title = "Homicidios por 100.000 habitantes, estimación del modelo e insumos, 1923-2019",
       subtitle = "Línea: estimación; banda: intervalo de 90 %; entre las líneas punteadas, 1966-1978, la Policía es el único conteo de todas las unidades. Escala logarítmica.",
       x = NULL, y = NULL,
       caption = "Cruces grises: celdas de los anuarios que el modelo lee como error grosero.
Homicidios entre las defunciones registradas. 1979-2019: homicidio + intención no determinada + intervención legal. Población: censos interpolados.") +
  base
ggsave("figures/08_backcast/backcast_rate_by_unit.png", fig1, w = 11, h = 12.5, bg = "white", dpi = 160)

# 6.2 validation: observed against predicted share
vfig <- val |>
  filter(variant %in% c("N: nothing in the block", "S: sex ratio", "SP: sex ratio + Policia")) |>
  mutate(variant = factor(variant, c("N: nothing in the block", "S: sex ratio", "SP: sex ratio + Policia"),
                          c("Sin insumos en el bloque", "Razón de sexos", "Razón de sexos + Policía")))
fig2 <- ggplot(vfig, aes(100 * il(truth), 100 * il(eta))) +
  geom_abline(colour = "grey60", linewidth = 0.3) +
  geom_linerange(aes(ymin = 100 * il(eta - z90 * sd_eta), ymax = 100 * il(eta + z90 * sd_eta)), colour = "grey70", linewidth = 0.2) +
  geom_point(colour = "#2a78d6", size = 0.8, alpha = 0.8) +
  scale_x_log10(labels = scales::label_number(drop0trailing = TRUE)) +
  scale_y_log10(labels = scales::label_number(drop0trailing = TRUE)) +
  coord_cartesian(xlim = c(0.1, 40), ylim = c(0.1, 40)) +
  facet_grid(variant ~ block, labeller = label_wrap_gen(18)) +
  labs(title = "Validación: homicidios ocultados por bloques de años y predichos por el modelo",
       subtitle = "Cada punto es una unidad-año; barras: intervalo de 90 %. Homicidios como % de las defunciones registradas, escala logarítmica.",
       x = "Observado (anuarios hasta 1965, EEVV desde 1979)", y = "Predicho") +
  base
ggsave("figures/08_backcast/backcast_validation.png", fig2, w = 10, h = 8, bg = "white", dpi = 160)

# 6.3 national sum against the national sources
nat_est <- est |> summarise(hom_est = sum(hom_est), pop = sum(pop), .by = year) |>
  left_join(nat |> select(year, v_who, v_nat, h_pol, h_eevv, h_anu, n_anu), by = "year")
nat_est |>
  transmute(year, pop, hom_est, hom_who = v_who, hom_policia = h_pol, hom_eevv = ifelse(h_eevv > 0, h_eevv, NA),
            hom_anuario = ifelse(n_anu > 0, h_anu, NA), units_anuario = n_anu) |>
  write_csv("output/tables/homicide_backcast_national.csv")
nat_obs <- nat_est |>
  transmute(year, pop, Anuarios = case_when(n_anu == 15 ~ h_anu, year == 1950 ~ v_nat), `Policía` = h_pol, EEVV = ifelse(h_eevv > 0, h_eevv, NA),
            `OMS (nacional)` = v_who) |>
  pivot_longer(-c(year, pop), names_to = "source", values_to = "n") |>
  filter(!is.na(n)) |>
  mutate(rate = 1e5 * n / pop, source = factor(source, names(col_src)))
# two other readings of the national series, for comparison:
#   the same model with the sex ratio alone (no anuarios, Policia or WHO;
#   EEVV from 1979 as the only homicide counts), and the direct estimator
#   (the Spain one): each unit's non-violent ratio in 1979-1983, from EEVV,
#   held fixed in every year. the simple regression (69) has no national
#   line of its own: it distributes the national total it is given.
dat_s <- md; dat_s$y_a <- NA; dat_s$y_p <- NA; dat_s$y_w <- NA
alt_s <- run_model(dat_s, fit1$par, smooth = TRUE) |>
  left_join(md |> select(unit, year, d_adj, pop), by = c("unit", "year")) |>
  summarise(rate = 1e5 * sum(il(eta) * d_adj) / sum(pop), .by = year) |> mutate(line = "Modelo 1, solo razones de sexos (y EEVV desde 1979)")
r_u <- md |> filter(year %in% 1979:1983, !is.na(h_eevv), !is.na(dm)) |>
  summarise(r = sum(dm - pi_m * h_eevv) / sum(df - (1 - pi_m) * h_eevv), .by = unit)
alt_d <- md |> left_join(r_u, by = "unit") |> mutate(H = (dm - r * df) / (pi_m - r * (1 - pi_m))) |>
  summarise(rate = ifelse(any(is.na(H)), NA, 1e5 * sum(H) / sum(pop)), .by = year) |> mutate(line = "Modelo 3, directo (razón no violenta de 1979-1983)")
alt <- bind_rows(nat_est |> transmute(year, rate = 1e5 * hom_est / pop, line = "Modelo 1, todas las fuentes"), alt_s, alt_d) |>
  mutate(line = factor(line, c("Modelo 1, todas las fuentes", "Modelo 1, solo razones de sexos (y EEVV desde 1979)", "Modelo 3, directo (razón no violenta de 1979-1983)")))
write_csv(alt |> pivot_wider(names_from = line, values_from = rate), "output/tables/homicide_backcast_national_methods.csv")
fig3 <- ggplot(alt |> filter(year >= 1923), aes(year)) +
  geom_hline(yintercept = 0, colour = "grey70", linewidth = 0.3) +
  geom_point(data = nat_obs |> filter(year >= 1923), aes(y = rate, colour = source, shape = source), size = 1.6) +
  geom_line(aes(y = rate, linetype = line, linewidth = line), colour = ink) +
  scale_colour_manual(values = col_src, name = "Fuentes") +
  scale_shape_manual(values = shp_src, name = "Fuentes") +
  scale_linetype_manual(values = c("solid", "22", "13"), name = NULL) +
  scale_linewidth_manual(values = c(0.7, 0.55, 0.55), name = NULL) +
  scale_y_continuous(expand = expansion(mult = c(0.02, 0.05))) +
  coord_cartesian(ylim = c(-40, NA)) +
  guides(linetype = guide_legend(nrow = 3), linewidth = guide_legend(nrow = 3), colour = guide_legend(nrow = 2), shape = guide_legend(nrow = 2)) +
  labs(title = "Colombia: homicidios registrados por 100.000 habitantes, suma de las 15 unidades",
       subtitle = paste0("Líneas: estimaciones. Puntos: fuentes nacionales (anuarios solo en los años con las 15 unidades).\n",
                         "La OMS entra al modelo solo en 1966-1977; EEVV 1979 es un año incompleto. El estimador directo cae por debajo de -40 antes de 1966 (fuera de la escala).\n",
                         "La regresión simple (modelo 2) no tiene línea propia: reparte entre las unidades el total nacional que recibe."),
       x = NULL, y = NULL) +
  base + theme(legend.position = "bottom", legend.box = "horizontal")
ggsave("figures/08_backcast/backcast_national.png", fig3, w = 11, h = 6.5, bg = "white", dpi = 160)

# 6.4 information in the real gap
gfig <- gap_info |>
  filter(inputs != "WHO") |>
  mutate(inputs = factor(inputs, c("nothing", "sex ratio", "Policia", "sex ratio + Policia", "sex ratio + Policia + WHO"),
                         c("Nada", "Razón de sexos", "Policía", "Razón de sexos + Policía", "Las tres (con OMS nacional)")),
         unit = fct_reorder(unit_lab[unit], share))
fig4 <- ggplot(gfig, aes(sd_log_share, unit, colour = inputs, shape = inputs)) +
  geom_point(size = 2.2) +
  scale_colour_manual(values = c("Nada" = "grey55", "Razón de sexos" = "#2a78d6", "Policía" = "#eb6834", "Razón de sexos + Policía" = "#1baf7a", "Las tres (con OMS nacional)" = ink)) +
  scale_shape_manual(values = c("Nada" = 4, "Razón de sexos" = 16, "Policía" = 17, "Razón de sexos + Policía" = 18, "Las tres (con OMS nacional)" = 15)) +
  scale_x_continuous(limits = c(0, NA), expand = expansion(mult = c(0, 0.05))) +
  labs(title = "Incertidumbre en 1966-1978 según el insumo usado en esos años",
       subtitle = "Desviación estándar del logaritmo de la proporción de homicidios (0,1 ≈ ±10 %).\nUnidades ordenadas por nivel de homicidio estimado.",
       x = NULL, y = NULL) +
  base
ggsave("figures/08_backcast/backcast_gap_information.png", fig4, w = 8.5, h = 5.5, bg = "white", dpi = 160)

# 6.5 observed against predicted in the hidden blocks, four units, and the
#     readings of 1966-1978, where there is no observed count to compare with
chk_units <- c("antioquia", "valle_del_cauca", "tolima", "bolivar")
chk_blocks <- c("1946-1953", "1954-1965", "1979-1984", "1985-1997", "1998-2010") # the ones that do not overlap
chk_var <- c("N: nothing in the block" = "Sin insumos en el bloque", "S: sex ratio" = "Razón de sexos",
             "SP: sex ratio + Policia" = "Razón de sexos + Policía")
chk_col <- c("Sin insumos en el bloque" = "grey50", "Razón de sexos" = "#2a78d6", "Razón de sexos + Policía" = "#eb6834")
chk_lty <- c("Sin insumos en el bloque" = "22", "Razón de sexos" = "solid", "Razón de sexos + Policía" = "solid")
chk_panel <- function(u) factor(unit_lab[u], unit_lab[chk_units])
chk_obs <- est |>
  filter(unit %in% chk_units, year >= 1938, year <= 2014) |>
  mutate(n = ifelse(!is.na(h_eevv) & h_eevv > 0, h_eevv, ifelse(!is.na(p_outlier) & p_outlier > 0.5, NA, h_anu)),
         src = ifelse(!is.na(h_eevv) & h_eevv > 0, "EEVV", "anuarios"), # the observed line is not drawn across 1966-78
         rate = 1e5 * n / pop, panel = chk_panel(unit)) |>
  filter(!is.na(rate), rate > 0)
# 1966-78: the same three sets of inputs, with nothing to hide (the last one
# is the full model, which in these years also has the WHO national total)
gap_years <- 1966:1978
gap_pred <- function(variant, sr, pl, who) {
  dat <- md
  if (!sr) dat$y_sr[gap] <- dat$y_y[gap] <- NA
  dat$y_a[gap] <- NA
  if (!pl) dat$y_p[gap] <- NA
  if (!who) dat$y_w[gap] <- NA
  run_model(dat, fit1$par, smooth = TRUE) |>
    filter(year %in% gap_years) |> # every unit goes to the table; the figure keeps four
    transmute(block = "1966-1978", variant, unit, year, eta, sd_eta)
}
chk_gap <- bind_rows(gap_pred("N: nothing in the block", FALSE, FALSE, FALSE), gap_pred("S: sex ratio", TRUE, FALSE, FALSE),
                     gap_pred("SP: sex ratio + Policia", TRUE, TRUE, TRUE)) |>
  left_join(md |> transmute(unit, year, d = d_adj, pop), by = c("unit", "year"))
chk_pred <- val |>
  filter(unit %in% chk_units, block %in% chk_blocks, variant %in% names(chk_var)) |>
  select(block, variant, unit, year, eta, sd_eta, d, pop) |>
  bind_rows(chk_gap |> filter(unit %in% chk_units)) |>
  mutate(variante = factor(chk_var[variant], chk_var), panel = chk_panel(unit),
         rate = 1e5 * il(eta) * d / pop, lo = 1e5 * il(eta - z90 * sd_eta) * d / pop, hi = 1e5 * il(eta + z90 * sd_eta) * d / pop)
chk_gap |>
  transmute(block, variant, unit, year, deaths_adj = d, pop, hom_pred = il(eta) * d, hom_pred_lo90 = il(eta - z90 * sd_eta) * d,
            hom_pred_hi90 = il(eta + z90 * sd_eta) * d, rate_pred = 1e5 * hom_pred / pop, sd_log_share = sd_eta) |>
  left_join(est |> transmute(unit, year, hom_policia = h_pol), by = c("unit", "year")) |>
  write_csv("output/tables/homicide_backcast_gap_readings.csv")
chk_pol <- est |>
  filter(unit %in% chk_units, year %in% gap_years, !is.na(h_pol), h_pol > 0) |>
  mutate(rate = 1e5 * h_pol / pop, panel = chk_panel(unit))
chk_rect <- tibble(block = c(chk_blocks, "1966-1978")) |>
  mutate(x0 = as.numeric(substr(block, 1, 4)) - 0.5, x1 = as.numeric(substr(block, 6, 9)) + 0.5,
         tipo = ifelse(block == "1966-1978", "gap", "val"))
chk_lab <- tibble(panel = chk_panel(chk_units), x = 1972, label = "sin conteo de todas\nlas unidades")
fig5 <- ggplot() +
  geom_rect(data = chk_rect, aes(xmin = x0, xmax = x1, ymin = 0, ymax = Inf, fill = tipo)) +
  scale_fill_manual(values = c(val = "grey95", gap = "#fbefe1"), guide = "none") +
  geom_vline(xintercept = c(1953.5, 1965.5, 1978.5, 1984.5, 1997.5), colour = "white", linewidth = 0.9) +
  geom_ribbon(data = chk_pred |> filter(variante == "Razón de sexos"), aes(year, ymin = lo, ymax = hi, group = block),
              fill = "#2a78d6", alpha = 0.15) +
  geom_line(data = chk_pred, aes(year, rate, colour = variante, linetype = variante, group = interaction(block, variante)), linewidth = 0.6) +
  geom_point(data = chk_pol, aes(year, rate), colour = "#b0471c", shape = 2, size = 1.4, stroke = 0.5) +
  geom_line(data = chk_obs, aes(year, rate, group = src), colour = ink, linewidth = 0.35) +
  geom_point(data = chk_obs, aes(year, rate), colour = ink, size = 0.9) +
  geom_text(data = chk_lab, aes(x, Inf, label = label), vjust = 1.3, size = 2.7, colour = "grey30", lineheight = 0.9) +
  scale_colour_manual(values = chk_col) +
  scale_linetype_manual(values = chk_lty) +
  scale_y_log10(labels = scales::label_number(drop0trailing = TRUE)) +
  facet_wrap(~panel, ncol = 2, scales = "free_y") +
  labs(title = "Capacidad predictiva: homicidios observados y predichos en años ocultos al modelo",
       subtitle = paste0("Homicidios por 100.000 habitantes, escala logarítmica. Negro: observado (anuarios hasta 1965, EEVV desde 1979).\n",
                         "Franjas grises: el modelo no vio los homicidios de esos años y los predijo con el insumo indicado. Banda azul: intervalo de 90 % con razón de sexos.\n",
                         "Franja crema, 1966-1978: las estadísticas vitales no dan el conteo de todas las unidades; se muestran las mismas tres lecturas y, en triángulos, el conteo original de la Policía."),
       x = NULL, y = NULL, colour = NULL, linetype = NULL,
       caption = paste0("La Policía solo existe en 1962-1997; en 1966-1978 la línea naranja es el modelo completo, que además usa el total nacional de la OMS.\n",
                        "Parámetros estimados con todos los datos; solo se ocultan los homicidios del bloque.")) +
  base
ggsave("figures/08_backcast/backcast_predictive_check.png", fig5, w = 12, h = 8, bg = "white", dpi = 160)

say("done")
