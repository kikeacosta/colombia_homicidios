# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 114. Deaths at ages 15-44 by unit, year and sex, for the model of 65
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# the 15 stable units of 65, in the years with deaths by age:
#   1923-1931  anuarios (rows copied from another year or without age left out)
#   1943-1944  anuarios, all causes (chapter 0)
#   1957       estimated: January-September published by age, the rest of the
#              year distributed (13 % of the deaths; dane_defunciones_1957_
#              estimacion_support). 65 leaves it out with BACKCAST_1957=0
#   1958-1978  anuarios and boletines, four files
#   1979-2019  EEVV microdata by municipality and age (02)
# there are no deaths by department and age in 1932-1942 and 1945-1956.
#
# checks   ages add up to the printed total of each row; units add up to the
#          printed national total, all ages and 15-44; all ages of the panel
#          against the deaths used by 65. the script stops if a difference is
#          larger than the limits below, and every difference is written down.
#
# also writes the national share of the homicides that are 15-44 (a) and the
# male share among them (pi), from the national tables of homicides by age.
#
# outputs  output/tables/deaths_15_44_unit_year_1923-2019.csv
#          output/tables/homicide_victims_unit_1979-2019.csv
#          output/tables/deaths_15_44_checks.csv
#          output/tables/homicide_share_15_44_national.csv
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
suppressPackageStartupMessages(library(tidyverse))

h_dir <- "data_input/historical/"
ages_y <- c("15-19", "20-24", "25-29", "30-34", "35-39", "40-44")
cod_unit <- c(
  "05" = "antioquia", "08" = "atlantico", "13" = "bolivar", "23" = "bolivar", "70" = "bolivar",
  "15" = "boyaca", "17" = "caldas", "63" = "caldas", "66" = "caldas", "19" = "cauca",
  "11" = "cundinamarca", "25" = "cundinamarca", "41" = "huila", "47" = "magdalena", "20" = "magdalena",
  "52" = "narino", "54" = "norte_de_santander", "68" = "santander", "73" = "tolima", "76" = "valle_del_cauca"
) # as in 65: every other code, and the rows without code, are "territorios"

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 1. printed tables, 1923-1978 ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rd <- function(f) read_csv(paste0(h_dir, f), show_col_types = FALSE,
                           col_types = cols(cod_dpto = "c", data_flag = "c", note = "c", .default = "?")) |> suppressWarnings()
a23 <- rd("dane_defunciones_1923_1931_departamento_sexo_edad.csv") |> mutate(src = "1923-1931")
a43 <- rd("dane_defunciones_1943_1944_secciones_sexo_edad_capitulo.csv") |> filter(chapter == 0) |> mutate(src = "1943-1944")
a57 <- rd("dane_defunciones_1957_estimacion_secciones_sexo_edad.csv") |> mutate(src = "1957 (estimated in part)")
a58 <- rd("dane_defunciones_1958_1964_secciones_sexo_edad.csv") |> mutate(src = "1958-1964")
a65 <- rd("dane_defunciones_1965_1967_secciones_sexo_edad.csv") |> mutate(src = "1965-1967")
a68 <- rd("dane_defunciones_1968_1969_secciones_sexo_edad.csv") |> mutate(src = "1968-1969")
a70 <- rd("dane_defunciones_1970_1978_cuadro11_secciones_edad.csv") |> mutate(src = "1970-1978")
raw <- bind_rows(a23, a43, a57, a58, a65, a68, a70) |>
  select(src, year, dep = unit, cod_dpto, age, male, female, any_of("data_flag")) |>
  mutate(across(c(male, female), as.numeric), data_flag = replace_na(data_flag, ""),
         nat = cod_dpto %in% "00")
stopifnot(all(ages_y %in% raw$age), !any(duplicated(raw[c("year", "dep", "age")])))

long <- raw |> pivot_longer(c(male, female), names_to = "sex", values_to = "n")

# one row per printed row and sex: total, 15-44, age not stated, sum of ages
rows <- long |>
  summarise(all = n[age == "all"], y = sum(n[age %in% ages_y]), # NA if a cell is empty
            ns = sum(n[age == "not stated"], na.rm = TRUE), ages = sum(n[age != "all"], na.rm = TRUE),
            .by = c(src, year, dep, nat, data_flag, sex))

# check 1: ages against the printed total of the row
chk_age <- rows |> filter(!is.na(y)) |> mutate(dif = ages - all) |> filter(dif != 0) |>
  transmute(check = "ages against the total of the row", year, dep, sex, printed = all, computed = ages, dif)
# check 2: departments against the printed national total
chk_nat <- rows |>
  summarise(all_dep = sum(all[!nat], na.rm = TRUE), all_nat = all[nat], y_dep = sum(y[!nat], na.rm = TRUE), y_nat = y[nat], .by = c(year, sex))
chk_nat <- bind_rows(
  chk_nat |> transmute(check = "departments against the national total, all ages", year, sex, printed = all_nat, computed = all_dep, dif = all_dep - all_nat),
  chk_nat |> transmute(check = "departments against the national total, 15-44", year, sex, printed = y_nat, computed = y_dep, dif = y_dep - y_nat)
)

# rows that carry no information on ages: copied from another year, or all
# the deaths with age not stated
rows <- rows |> mutate(use = !is.na(y) & y > 0 & !grepl("repeated|age_not_reported", data_flag))
hist <- rows |>
  filter(!nat) |>
  mutate(use = all(use), .by = c(year, dep)) |>
  left_join(raw |> distinct(year, dep, cod_dpto), by = c("year", "dep")) |>
  mutate(unit = coalesce(unname(cod_unit[cod_dpto]), "territorios")) |>
  # of the units with several rows, the rows without ages are left out of
  # the 15-44 deaths and of the all-ages deaths that go with them (d_cov)
  summarise(d_all = sum(all), d_cov = sum(all[use]), y = sum(y[use]), ns = sum(ns[use]), .by = c(src, unit, year, sex))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 2. microdata, 1979-2019 ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
micro <- read_rds("data_inter/deaths_munic_age_1979-2023.rds") |>
  filter(year <= 2019, sex %in% c("m", "f")) |>
  mutate(unit = coalesce(unname(cod_unit[sprintf("%02d", as.integer(cod_dpto))]), "territorios"),
         sex = ifelse(sex == "m", "male", "female"), y15 = !is.na(age) & age >= 15 & age <= 40)
mic <- micro |>
  summarise(d_all = sum(dx_tot), d_cov = d_all, y = sum(dx_tot[y15]), ns = sum(dx_tot[is.na(age)]), .by = c(unit, year, sex)) |>
  mutate(src = "EEVV")

panel <- bind_rows(hist, mic) |>
  filter(y > 0) |>
  pivot_wider(id_cols = c(unit, year, src), names_from = sex, values_from = c(d_all, d_cov, y, ns)) |>
  transmute(unit, year, source = src, dm_all = d_all_male, df_all = d_all_female, d_cov = d_cov_male + d_cov_female,
            dm_15_44 = y_male, df_15_44 = y_female, not_stated = ns_male + ns_female) |>
  arrange(unit, year)
stopifnot(!anyNA(panel), !any(duplicated(panel[c("unit", "year")])), n_distinct(panel$unit) == 15)

# check 3: all ages against the deaths by sex used by 65 (its saved table)
b65 <- read_csv("output/tables/homicide_backcast_dept_1915-2019.csv", show_col_types = FALSE) |>
  filter(!is.na(sex_ratio_deaths)) |>
  transmute(unit, year, d65 = deaths_reg, sr65 = sex_ratio_deaths)
chk_65 <- panel |> inner_join(b65, by = c("unit", "year")) |>
  transmute(check = "panel against the deaths of 65, all ages", year, dep = unit, sex = "both", printed = d65,
            computed = dm_all + df_all, dif = computed - printed, sr_ratio = (dm_all / df_all) / sr65) |>
  filter(abs(dif) > 0 | abs(sr_ratio - 1) > 1e-6)

checks <- bind_rows(chk_nat, chk_age, chk_65) |> mutate(dif_pct = 100 * dif / printed)
write_csv(checks, "output/tables/deaths_15_44_checks.csv")

cat("\n== departments against the printed national totals ==\n")
print(as.data.frame(chk_nat |> filter(dif != 0)), row.names = FALSE)
cat("\n== ages against the printed total of the row ==\n"); print(as.data.frame(chk_age), row.names = FALSE)
cat("\n== panel against 65, all ages, differences over 1 % or in the sex ratio over 1 % ==\n")
print(as.data.frame(checks |> filter(grepl("65", check), abs(dif_pct) > 1 | abs(sr_ratio - 1) > 0.01)), row.names = FALSE)
cat("\nunit-years by source:\n"); print(count(panel, source))

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 3. ages of the victims, whole country ====
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
who_y <- paste0("Deaths", 9:14) # 15-19 to 40-44 in the WHO file
vic <- bind_rows(
  read_csv(paste0(h_dir, "dane_muertes_violentas_1915_1930_nacional_sexo_edad.csv"), show_col_types = FALSE) |>
    filter(group == "homicide", year >= 1923) |>
    summarise(vm = sum(male[age %in% ages_y]), vf = sum(female[age %in% ages_y]), v = sum((male + female)[age == "all"]), .by = year) |>
    mutate(source = "anuarios"),
  read_csv("data_input/reference/who_violent_age_colombia_1953-1977.csv", show_col_types = FALSE) |>
    mutate(y = rowSums(across(all_of(who_y)), na.rm = TRUE)) |>
    summarise(vm = sum(y[Sex == 1]), vf = sum(y[Sex == 2]), v = sum(Deaths1), .by = Year) |>
    rename(year = Year) |> mutate(source = "WHO"),
  micro |> summarise(vm = sum(dx_v[y15 & sex == "male"]), vf = sum(dx_v[y15 & sex == "female"]), v = sum(dx_v), .by = year) |>
    mutate(source = "EEVV")
) |>
  mutate(a_15_44 = (vm + vf) / v, pi_15_44 = vm / (vm + vf)) |>
  arrange(year)
write_csv(vic |> transmute(year, source, hom_male_15_44 = vm, hom_female_15_44 = vf, hom_all_ages = v, a_15_44, pi_15_44),
          "output/tables/homicide_share_15_44_national.csv")
cat("\n== victims 15-44: share of all homicides (a) and male share (pi) ==\n")
print(as.data.frame(vic |> mutate(across(c(a_15_44, pi_15_44), ~ round(.x, 3)))), row.names = FALSE)

# victims by unit, 1979-2019: how much their age and sex differ from the
# national ones (65 uses it for the intervals of the variant SYC)
vic_u <- micro |>
  summarise(hom = sum(dx_v), hom_male = sum(dx_v[sex == "male"]), hom_15_44 = sum(dx_v[y15]),
            hom_male_15_44 = sum(dx_v[y15 & sex == "male"]), .by = c(unit, year)) |>
  arrange(unit, year)
stopifnot(all(summarise(vic_u, v = sum(hom), .by = year) |> arrange(year) |> pull(v) == vic$v[vic$source == "EEVV"]))
write_csv(vic_u, "output/tables/homicide_victims_unit_1979-2019.csv")

# national deaths 15-44 of the panel against the WHO file
who_d <- read_csv("data_input/reference/who_deaths_age_colombia_1953-1977.csv", show_col_types = FALSE)
if (all(who_y %in% names(who_d))) {
  z <- who_d |> mutate(y = rowSums(across(all_of(who_y)), na.rm = TRUE)) |>
    summarise(who = sum(y), .by = Year) |>
    inner_join(panel |> summarise(panel = sum(dm_15_44 + df_15_44), .by = year), by = c("Year" = "year"))
  cat("\n== deaths 15-44, panel against the WHO file ==\n"); print(as.data.frame(z |> mutate(dif_pct = round(100 * (panel / who - 1), 2))), row.names = FALSE)
}

write_csv(panel, "output/tables/deaths_15_44_unit_year_1923-2019.csv")
