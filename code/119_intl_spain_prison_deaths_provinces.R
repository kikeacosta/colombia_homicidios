# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 119. Spain 1933-1950: deaths in prison against the excess of men by province
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# How much of the excess of men happened in custody? Deaths in prison are not
# added to the violence: they are already in the tables of deaths, under the
# cause registered, and not all of them were violent. Here they are only set
# against the excess.
#
# 1. country, by year: deaths in prison above the level of 1933-1935, against
#    the excess of men K = men - rho women (80), the registered violence of men
#    and the rest. 1941-1950 have both sexes together: the share of men of
#    1939-1940 (97 %) is applied.
# 2. provinces, 1939-1942 and 1940-1942: the same, with the hidden violence and
#    the hunger of each province from the R of 135 (own deaths at 15-44; this
#    replaces the split of 99, which had maternal deaths in the women).
# 3. where are they registered? Between provinces, the excess of men in each
#    cause block and age on the deaths in prison, controlling for the excess of
#    women of the same cells and for the registered violence of 1936-1940. A
#    coefficient of 1 would mean that every prison death is an extra male
#    death in that cell. Málaga, Salamanca and Valladolid are out: their dashes
#    look like missing returns. Repeated without Barcelona and Córdoba, which
#    weigh most.
#
# input  data_input/reference/spain_ine_deaths_prison_province_1933-1946.csv, _1947-1950.csv,
#        spain_ine_deaths_province_sex_age_cause_1933-1940.csv, spain_ine_deaths_province_sex_age_1933-1946.csv,
#        spain_ine_deaths_province_cause44_sex_1941-1946.csv, spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv
#        output/tables: intl_spain_excess_male_1936-1946.csv (80), intl_spain_hunger_violence_*.csv (97),
#        intl_spain_nonviolent_excess_provinces.csv (118), intl_spain_violence_1940_1942_main.csv (135)
# output output/tables/intl_spain_prison_national.csv, intl_spain_prison_provinces.csv, intl_spain_prison_regression.csv
#        figures/09_international/spain_prison_provinces.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse))
options(width = 220, dplyr.summarise.inform = FALSE); set.seed(119)
nsim <- 2000; pi_m <- 0.95
ref <- function(f, ...) as_tibble(data.table::fread(paste0("data_input/reference/", f), encoding = "UTF-8", colClasses = list(character = "province_code"), ...))
tab <- function(f) read_csv(paste0("output/tables/", f), show_col_types = FALSE, col_types = cols(.default = "?", province_code = "c"))
ci <- function(v) unname(quantile(v, c(0.05, 0.95), na.rm = TRUE))
no_return <- c("29", "37", "47"); sw <- c("11", "41", "29", "06", "21", "14")
young <- c("15-19", "20-24", "25-29", "30-34", "35-39", "40-44"); mid <- c("45-49", "50-54", "55-59")

pris <- map(c("1933-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_prison_province_", y, ".csv"))) |> list_rbind()
chk <- pris |> filter(sex == "both") |> summarise(gap = sum(deaths[province_code != "00"]) - deaths[province_code == "00"], .by = year); stopifnot(all(chk$gap == 0))
men_share <- with(pris |> filter(province_code == "00", year %in% 1939:1940), sum(deaths[sex == "male"]) / sum(deaths[sex == "both"]))
pb <- pris |> filter(sex == "both") |> select(year, province_code, prison = deaths)
pm <- pb |> left_join(pris |> filter(sex == "male") |> select(year, province_code, m = deaths), by = c("year", "province_code")) |> transmute(year, province_code, prison, prison_men = coalesce(as.numeric(m), prison * men_share))
base_p <- pm |> filter(year %in% 1933:1935) |> summarise(b = mean(prison_men), .by = province_code)
pm <- pm |> left_join(base_p, by = "province_code") |> mutate(prison_extra = prison_men - b)
cat("share of men among prison deaths, 1939-1940:", round(men_share, 3), "\n")

# 1. country -------------------------------------------------------------------
ex <- tab("intl_spain_excess_male_1936-1946.csv") |> filter(scenario == "pi = 0.95") |> mutate(denom = pi_m - rho * (1 - pi_m), K = H * denom)
stopifnot(nrow(ex) == 550)
hv <- tab("intl_spain_hunger_violence_provinces.csv") |> select(year, province_code, violent)         # registered violence, 1939-1946
cc <- tab("intl_spain_causes_check.csv") |> filter(year %in% 1936:1938) |> select(year, province_code, violent_reg_m)
z <- ex |> select(year, province_code, province, K, H, denom) |> left_join(hv, by = c("year", "province_code")) |> left_join(cc, by = c("year", "province_code")) |>
  mutate(reg_men = coalesce(violent * denom, violent_reg_m)) |> left_join(pm |> select(-b), by = c("year", "province_code"))
nat <- z |> summarise(excess_men = sum(K), registered = sum(reg_men), prison = sum(prison), prison_extra = sum(prison_extra), .by = year) |>
  bind_rows(pm |> filter(province_code == "00", year %in% c(1933:1935, 1947:1950)) |> transmute(year, prison, prison_extra)) |> arrange(year) |>
  mutate(rest = excess_men - registered, share_excess = prison_extra / excess_men, share_rest = prison_extra / rest)
write_csv(nat, "output/tables/intl_spain_prison_national.csv")
cat("\n== country: excess of men and extra deaths in prison ==\n"); print(as.data.frame(nat |> mutate(across(starts_with("share"), ~ round(.x, 2)), across(c(excess_men, registered, prison_extra, rest), round))), row.names = FALSE)
for (p in list(1939:1942, 1940:1942, 1943:1946)) with(nat |> filter(year %in% p), cat(paste(range(p), collapse = "-"), "prison", sum(prison), "extra men", round(sum(prison_extra)), "| excess of men", round(sum(excess_men)),
  "->", round(100 * sum(prison_extra) / sum(excess_men), 1), "% | not registered as violent", round(sum(rest)), "->", round(100 * sum(prison_extra) / sum(rest), 1), "%\n"))

# 2. provinces -----------------------------------------------------------------
Vm <- tab("intl_spain_violence_1940_1942_main.csv"); stopifnot(nrow(Vm) == 3); R <- Vm$R[1]   # R and normal level of 135 (118 until 30 Dec 2026)
sy <- tab("intl_spain_hunger_violence_national.csv") |> filter(grepl("joint", ages)) |> select(year, s)
xw <- tab("intl_spain_nonviolent_excess_provinces.csv")
nn <- as_tibble(data.table::fread("data_input/reference/spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv", encoding = "UTF-8", colClasses = list(character = "cause_no")))
su <- nn |> filter(cause_no == "40", sex == "male", age_group %in% young, year %in% c(1933, 1935, 1940:1942)) |> summarise(d = sum(deaths), .by = year)
su <- su |> filter(year >= 1940) |> transmute(year, su = d - mean(su$d[su$year < 1940]))    # men's suicides above peace, shared out by expected deaths
hid <- xw |> filter(year >= 1940) |> left_join(sy, by = "year") |> left_join(su, by = "year") |> left_join(Vm |> select(year, factor_male, factor_female), by = "year") |>
  mutate(X_male = X_male + E_male * (1 - factor_male), E_male = E_male * factor_male, X_female = X_female + E_female * (1 - factor_female), E_female = E_female * factor_female) |> left_join(ex |> select(year, province_code, denom), by = c("year", "province_code")) |>
  mutate(hidden = (X_male + su * E_male / sum(E_male) - R * X_female / E_female * E_male) / s / denom, .by = year) |> select(year, province_code, hidden)
z <- z |> left_join(hid, by = c("year", "province_code"))
agg <- function(yy) z |> filter(year %in% yy) |> summarise(across(c(K, H, reg_men, violent, prison, prison_extra, hidden), sum), .by = c(province_code, province)) |>
  mutate(rest_men = K - reg_men, share_excess = prison_extra / K, share_rest = prison_extra / rest_men, violence = violent + hidden, share_violence = violence / H, no_return = province_code %in% no_return)
p42 <- agg(1939:1942) |> select(-hidden, -violence, -share_violence); q42 <- agg(1940:1942)
write_csv(bind_rows(p42 |> mutate(period = "1939-1942"), q42 |> mutate(period = "1940-1942")) |> relocate(period), "output/tables/intl_spain_prison_provinces.csv")
sh <- function(d) print(as.data.frame(d |> mutate(across(starts_with("share"), ~ round(.x, 2)), across(where(is.numeric) & !starts_with("share"), round))), row.names = FALSE)
cat("\n== provinces with most deaths in prison, 1939-1942 (men) ==\n"); sh(p42 |> arrange(-prison) |> select(-province_code, -H, -violent) |> head(20))
top <- p42 |> arrange(-prison); cat("the ten first hold", round(100 * sum(top$prison[1:10]) / sum(top$prison)), "% of the prison deaths and", round(100 * sum(top$K[1:10]) / sum(top$K)), "% of the excess of men\n")
w <- p42 |> filter(!no_return); cat("correlation between provinces (47), 1939-1942: prison with excess of men", round(cor(w$prison, w$K), 2), "| Spearman", round(cor(w$prison, w$K, method = "spearman"), 2),
                                    "| with the part not registered as violent", round(cor(w$prison, w$rest_men), 2), "| Spearman", round(cor(w$prison, w$rest_men, method = "spearman"), 2), "\n")
cat("\n== hidden violence with the R of 135 (", round(R, 2), "), provinces with their own ages, 1940-1942 ==\n", sep = "")
cat("sum of the provinces:", round(sum(q42$hidden)), "| country (135):", round(Vm$hidden[1]), "\n")
sh(q42 |> mutate(region = ifelse(province_code %in% sw, "southwest", "rest")) |> summarise(H = sum(H), violence = sum(violence), hidden = sum(hidden), prison = sum(prison), prison_extra = sum(prison_extra), K = sum(K), .by = region) |>
     mutate(share_violence = violence / H, share_prison = prison_extra / K))
sh(q42 |> arrange(-H) |> transmute(province, H, violent, hidden, violence, share_violence, prison, share_prison = prison_extra / K) |> head(15))
v <- q42 |> filter(!no_return); cat("hidden violence with prison deaths, 47 provinces, 1940-1942: r =", round(cor(v$hidden, v$prison), 2), "| Spearman", round(cor(v$hidden, v$prison, method = "spearman"), 2), "\n")

# 3. where are they registered? ---------------------------------------------------
trend <- xw |> distinct(year); fac <- ref("spain_ine_deaths_province_sex_1926-1946.csv") |> filter(province_code != "", !grepl("+", province_code, fixed = TRUE), sex != "total") |>
  summarise(d = sum(deaths), .by = c(year, sex)) |> filter(year <= 1935) |> summarise(b = coef(lm(log(d) ~ year))[2], .by = sex)
f_of <- function(sex, y) exp(fac$b[match(sex, fac$sex)] * (y - 1934))
blk <- function(n) case_when(n %in% 41:42 ~ "violentas", n == 43 ~ "mal definidas", n %in% 35:36 ~ "maternas", n %in% c(22, 24, 25, 32, 33) ~ "corazón, nefritis, digestivas", n == 40 ~ "suicidio",
                             n %in% c(20, 29, 1:3, 13, 14, 37, 10, 11, 26:28) ~ "ligadas al hambre", .default = "otras naturales")
x3 <- ref("spain_ine_deaths_province_sex_age_cause_1933-1940.csv", select = c("year", "province_code", "cause", "sex", "age_group", "deaths")) |>
  filter(province_code != "00", sex != "both", age_group %in% c(young, mid), year %in% c(1933:1935, 1939:1940)) |>
  left_join(tibble(cause = 1:43, block = blk(1:43)), by = "cause") |> left_join(bind_rows(tibble(age_group = young, age = "15-44"), tibble(age_group = mid, age = "45-59")), by = "age_group") |>
  summarise(d = sum(deaths), .by = c(year, province_code, sex, age, block))
ages <- ref("spain_ine_deaths_province_sex_age_1933-1946.csv", select = c("year", "province_code", "sex", "age", "deaths")) |> mutate(a = suppressWarnings(as.integer(age))) |>
  filter(a %in% 15:59, year %in% c(1933:1935, 1939:1942)) |> mutate(age = ifelse(a < 45, "15-44", "45-59")) |> summarise(d = sum(deaths), .by = c(year, province_code, sex, age))
# all causes but violent, maternal and suicide at 45-59 in 1941-1942: province deaths x national share of the age, as in 118
xs <- function(d) { b <- d |> filter(year <= 1935) |> summarise(b = sum(d) / 3, .by = c(province_code, sex, age, block))
  expand_grid(b, year = 1939:1942) |> filter(year %in% d$year) |> left_join(d, by = c("year", "province_code", "sex", "age", "block")) |>
    mutate(E = b * f_of(sex, year), X = coalesce(d, 0) - E) }
X34 <- xs(x3)
nshare <- nn |> filter(year %in% 1941:1942, sex != "both", age_group != "total", cause_no %in% c("41", "42", "43", "40", "35", "36")) |>
  mutate(age = case_when(age_group %in% young ~ "15-44", age_group %in% mid ~ "45-59", .default = "o"), k = ifelse(cause_no %in% 41:43, "v", "o")) |>
  summarise(d = sum(deaths), .by = c(year, sex, cause_no, age)) |> mutate(sh = d / sum(d), .by = c(year, sex, cause_no)) |> filter(age != "o") |> select(-d)
o41 <- ref("spain_ine_deaths_province_cause44_sex_1941-1946.csv") |> filter(year %in% 1941:1942, cause_no %in% c("41", "42", "43", "40", "35", "36"), deaths > 0) |>
  inner_join(nshare, by = c("year", "sex", "cause_no"), relationship = "many-to-many") |> summarise(o = sum(deaths * sh), .by = c(year, province_code, sex, age))
nb <- x3 |> filter(!block %in% c("violentas", "maternas", "suicidio"), year <= 1935) |> summarise(d = sum(d), .by = c(year, province_code, sex, age))
X41 <- xs(bind_rows(nb, ages |> filter(year >= 1941) |> left_join(o41, by = c("year", "province_code", "sex", "age")) |> mutate(d = d - coalesce(o, 0)) |> select(-o)) |> mutate(block = "todas las naturales y mal definidas"))
t34 <- X34 |> filter(!block %in% c("violentas", "maternas", "suicidio")) |> summarise(X = sum(X), E = sum(E), .by = c(year, province_code, sex, age)) |> mutate(block = "todas las naturales y mal definidas")
XX <- bind_rows(X34 |> filter(!block %in% c("maternas", "suicidio")) |> select(year, province_code, sex, age, block, X, E), t34, X41 |> select(year, province_code, sex, age, block, X, E)) |>
  mutate(period = ifelse(year <= 1940, "1939-1940", "1941-1942")) |> summarise(across(c(X, E), sum), .by = c(period, province_code, sex, age, block)) |>
  pivot_wider(names_from = sex, values_from = c(X, E), values_fill = 0)
vr <- xw |> distinct(province_code, vrate); pp <- pm |> filter(year %in% 1939:1942, province_code != "00") |> mutate(period = ifelse(year <= 1940, "1939-1940", "1941-1942")) |> summarise(prison_men = sum(prison_extra), .by = c(period, province_code))
tot_E <- XX |> filter(block == "todas las naturales y mal definidas") |> select(period, province_code, age, Et = E_male)
reg_d <- XX |> left_join(pp, by = c("period", "province_code")) |> left_join(vr, by = "province_code") |> left_join(tot_E, by = c("period", "province_code", "age")) |> filter(!province_code %in% no_return)
wls <- function(X, y, w) .lm.fit(X * sqrt(w), y * sqrt(w))$coefficients
fit <- function(d) {   # everything per expected male death of the age, weighted by those deaths
  X <- cbind(1, d$prison_men / d$Et, d$X_female / d$Et, d$vrate); y <- d$X_male / d$Et; n <- nrow(d)
  b <- wls(X, y, d$Et); s <- replicate(nsim, { j <- sample(n, replace = TRUE); wls(X[j, ], y[j], d$Et[j])[2] }); o <- !d$province_code %in% c("08", "14")
  tibble(per_prison_death = b[2], lo = ci(s)[1], hi = ci(s)[2], without_barcelona_cordoba = wls(X[o, ], y[o], d$Et[o])[2], n = n) }
rg <- reg_d |> group_by(period, age, block) |> group_modify(~ fit(.x)) |> ungroup()
write_csv(rg, "output/tables/intl_spain_prison_regression.csv")
cat("\n== extra male deaths per extra prison death, between provinces (90 % interval) ==\n"); print(as.data.frame(rg |> mutate(across(where(is.numeric), ~ round(.x, 2)))), row.names = FALSE)
nv <- XX |> filter(block == "todas las naturales y mal definidas") |> summarise(X_male = sum(X_male), .by = c(period, province_code)) |> left_join(pp, by = c("period", "province_code")) |> left_join(distinct(ex, province_code, province), by = "province_code")
cat("\nprovinces with more extra prison deaths than extra male deaths at 15-59 outside the violent causes (at least 50 prison deaths):\n")
print(as.data.frame(nv |> filter(prison_men > X_male, prison_men >= 50) |> arrange(period, -prison_men) |> mutate(across(where(is.numeric), round))), row.names = FALSE)

# figure -------------------------------------------------------------------------
ft <- p42 |> arrange(-prison) |> head(24) |> mutate(province = fct_reorder(province, prison))
fl <- ft |> transmute(province, `Registrado como violencia` = reg_men, `Lo demás (hambre y violencia oculta)` = rest_men) |> pivot_longer(-province) |>
  mutate(name = factor(name, c("Lo demás (hambre y violencia oculta)", "Registrado como violencia")))
g <- ggplot(fl, aes(value / 1000, province)) + geom_col(aes(fill = name), width = 0.72) + geom_vline(xintercept = 0, colour = "grey40") +
  geom_point(data = ft, aes(prison_extra / 1000, province, shape = "Muertes en prisión (hombres)"), size = 2.8, fill = "white", colour = "black", stroke = 1) +
  scale_shape_manual(values = 23, name = NULL) +
  scale_fill_manual(values = c(`Registrado como violencia` = "#7f1d1d", `Lo demás (hambre y violencia oculta)` = "#d9b48f"), breaks = c("Registrado como violencia", "Lo demás (hambre y violencia oculta)"), name = NULL) +
  scale_x_continuous(labels = \(x) format(x, decimal.mark = ",", trim = TRUE)) +
  labs(title = "España 1939-1942: exceso de muertes de hombres y muertes en prisión, por provincia",
       subtitle = "Las 24 provincias con más muertes en prisión. Exceso: hombres por encima de la razón de sexos de 1926-35. Las muertes en prisión ya están en las defunciones;\nno se suman. Málaga y Salamanca (1941-42) no informan.",
       x = "miles de hombres", y = NULL) +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), plot.title.position = "plot")
ggsave("figures/09_international/spain_prison_provinces.png", g, width = 12, height = 7.5, bg = "white", dpi = 140)
cat("\nfigure written\n")
