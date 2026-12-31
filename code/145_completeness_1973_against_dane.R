# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 145. Completeness of the deaths of 1973 against the estimates of the 1970s
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# TEST: nothing here enters the series. 42 takes 0.95-0.96 of the non-violent
# deaths at 5+ as registered in 1973 and 131 finds 0.74-0.78 at 10-49. DANE
# (Boletin 314, transcribed in 144) prints four estimates of the deaths of 1973:
#   A  Pierret 1976    B  Pierret, from the registers (rates in brackets)
#   C  Potter's mortality (Brass growth balance)   D  Bayona 1977 (South model)
# 1. all ages, nation    2. ages 5+: the estimate less the deaths under five
# 3. by age: the life tables of Bayona, 1964 and 1973, on the WPP population
# 4. all ages, by unit
# output: output/tables/completeness_1973_national.csv, _age.csv, _ages_10_49.csv, _units.csv
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
suppressMessages(library(tidyverse))
rd <- \(f) read_csv(f, show_col_types = FALSE)
hist <- "data_input/historical/"; out <- "output/tables/"
e4 <- rd(paste0(hist, "dane_bol314_defunciones_estimadas_1973.csv")); e12 <- rd(paste0(hist, "dane_bol314_defunciones_infantiles_1973.csv"))
lt <- rd(paste0(hist, "dane_bol314_tablas_vida_bayona_1964_1973.csv"))
adj <- rd(paste0(out, "mortality_adjusted_components_1950-2023.csv")) |>
  mutate(d42 = mx_total * pop, reg = mx_registered * pop, wpp = mx_wpp * pop, viol = mx_violent * pop) |> select(year, sex, age, pop, reg, d42, wpp)
cr <- rd(paste0(out, "deaths_components_registered_1950-2023.csv")) |> transmute(year, sex, age, reg_nv = registered - violent)
adj <- adj |> left_join(cr, by = c("year", "sex", "age"))
b <- adj |> filter(year %in% c(1964, 1973)) |> left_join(lt |> select(year, sex, age, mx), by = c("year", "sex", "age")) |> mutate(bayona = mx * pop)
stopifnot(!anyNA(b$mx))

# 1 and 2 ----
b73 <- b |> filter(year == 1973); u5 <- \(v) sum(b73[[v]][b73$age < 5]); all <- \(v) sum(b73[[v]])
cat("population of 1973, WPP:", round(sum(b73$pop)), "\n")
n <- e4 |> filter(cod == "00"); i <- e12 |> filter(cod == "00"); reg5 <- all("reg") - u5("reg")
m14 <- sum(b73$bayona[b73$age == 1])   # 1-4: Bayona, the only one printed
nat <- tribble(~source, ~total, ~infant,
  "A Pierret 1976", n$est_A, i$est_A, "B Pierret, minimum", n$est_B_min, i$est_A, "B Pierret, maximum", n$est_B_max, i$est_A,
  "C Potter", n$est_C, i$est_C, "D Bayona", n$est_D, sum(b73$bayona[b73$age == 0]),
  "script 42", all("d42"), sum(b73$d42[b73$age == 0]), "WPP 2024", all("wpp"), sum(b73$wpp[b73$age == 0])) |>
  mutate(child = c(rep(m14, 5), sum(b73$d42[b73$age == 1]), sum(b73$wpp[b73$age == 1])), five_plus = total - infant - child,
         c_all = n$reg / total, c_infant = i$reg / infant, c_5plus = reg5 / five_plus,
         c_5plus_child42 = reg5 / (total - u5("d42")))
print(as.data.frame(nat |> mutate(across(where(is.double), ~ signif(.x, 4)))))
write_csv(nat |> mutate(across(where(is.double), ~ signif(.x, 5))), paste0(out, "completeness_1973_national.csv"))

# 3 ----
grp <- b |> mutate(ages = cut(age, c(-1, 0, 1, 9, 49, 64, 79, 120), c("0", "1-4", "5-9", "10-49", "50-64", "65-79", "80+")))
ag <- bind_rows(grp, grp |> filter(age >= 5) |> mutate(ages = "5+")) |>
  summarise(across(c(reg, reg_nv, d42, wpp, bayona), sum), .by = c(year, sex, ages)) |>
  mutate(c_42 = reg / d42, c_wpp = reg / wpp, c_bayona = reg / bayona, c_bayona_nonviolent = reg_nv / bayona) |> arrange(year, sex)
print(as.data.frame(ag |> mutate(across(where(is.double), ~ signif(.x, 3)))))
write_csv(ag |> mutate(across(where(is.double), ~ signif(.x, 5))), paste0(out, "completeness_1973_age.csv"))

# deaths at 10-49 under 42, Bayona and 131 (non-violent registered / C of 131, violent as in 42)
c131 <- rd(paste0(out, "census_jumps_completeness.csv")) |> filter(spec == "main", year %in% c(1964, 1973)) |> select(sex, year, c131 = C)
a1049 <- b |> filter(age >= 10, age < 50) |> left_join(rd(paste0(out, "mortality_adjusted_components_1950-2023.csv")) |> select(year, sex, age, mx_violent), by = c("year", "sex", "age")) |>
  summarise(registered = sum(reg), nonviolent = sum(reg_nv), violent42 = sum(mx_violent * pop), script42 = sum(d42), wpp = sum(wpp), bayona = sum(bayona), .by = c(year, sex)) |>
  left_join(c131, by = c("year", "sex")) |> mutate(script131 = nonviolent / c131 + violent42, c_bayona = nonviolent / (bayona - violent42), bayona_over_42 = bayona / script42, bayona_over_131 = bayona / script131) |> arrange(year, sex)
cat("deaths at 10-49:\n"); print(as.data.frame(a1049), digits = 4)
write_csv(a1049 |> mutate(across(where(is.double), ~ signif(.x, 5))), paste0(out, "completeness_1973_ages_10_49.csv"))

# life expectancy at 5
# with the same closure for all
e5 <- function(age, m) { n <- c(rep(5, 15), Inf); m <- m[age >= 5]; q <- pmin(5 * m / (1 + 2.5 * m), 1); q[16] <- 1; l <- c(1, cumprod(1 - q))[1:16]; sum(l * q / m) }
print(as.data.frame(b |> arrange(year, sex, age) |> summarise(registered = e5(age, reg / pop), script42 = e5(age, d42 / pop), wpp = e5(age, wpp / pop), bayona = e5(age, mx),
      reg_over_131 = e5(age, reg / pop / (if (sex[1] == "m") .785 else .745)), .by = c(year, sex))), digits = 4)

# 4 ----
key <- c("05" = "antioquia", "08" = "atlantico", "13" = "bolivar", "23" = "bolivar", "70" = "bolivar", "15" = "boyaca", "17" = "caldas", "63" = "caldas", "66" = "caldas",
         "19" = "cauca", "25" = "cundinamarca", "11" = "cundinamarca", "41" = "huila", "47" = "magdalena", "20" = "magdalena", "52" = "narino", "54" = "norte_de_santander",
         "68" = "santander", "73" = "tolima", "76" = "valle_del_cauca", "27" = "territorios", "44" = "territorios", "50" = "territorios", "IC" = "territorios")
d <- rd(paste0(out, "dept_mortality_adjusted_components_1965-1984.csv")) |> filter(year == 1973) |> mutate(d42 = mx_total * pop) |> summarise(pop = sum(pop), adjusted = sum(d42), .by = c(unit, unit_label))
un <- e4 |> filter(cod != "00") |> mutate(unit = unname(key[cod]), B = (est_B_min + est_B_max) / 2) |>
  summarise(reg = sum(reg), A = sum(est_A), B = sum(B), C = sum(est_C), D = sum(est_D), .by = unit) |> left_join(d, by = "unit") |>
  mutate(across(c(A, B, C, D, adjusted), ~ reg / .x, .names = "c_{.col}")) |>
  mutate(across(c(A, B, C, D, adjusted), ~ 1000 * .x / pop, .names = "cdr_{.col}"))
stopifnot(!anyNA(un), nrow(un) == 15)
print(as.data.frame(un |> arrange(c_adjusted) |> select(unit_label, reg, starts_with("c_"), starts_with("cdr_")) |> mutate(across(starts_with("c_"), ~ round(.x, 2)), across(starts_with("cdr_"), ~ round(.x, 1)))))
cat("rank correlation of the completeness by unit:\n"); print(round(cor(un |> select(starts_with("c_")), method = "spearman"), 2))
write_csv(un |> mutate(across(where(is.double), ~ signif(.x, 5))), paste0(out, "completeness_1973_units.csv"))
