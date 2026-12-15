# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 97. Spain 1936-1946: one estimate of the violence of 1940-1942 from the
#     causes by age (96), and its split by province
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 91 (ages 15-44), 93 (causes) and 96 (causes by age) each give a range for
# the violence of 1940-1942. Here they become one estimate, and the national
# shapes of 96 are carried to the provinces, which have causes (93) but no
# causes by age.
#
# 1. national: hidden violence inside the non-violent causes. In the
#    non-violent causes (everything but homicide, war, executions and other
#    violent or accidental deaths; the ill-defined are in), the male excess
#    at 15-44 is hunger plus hidden violence. Hunger also raised the deaths
#    of women of 15-44, and how much more it raised those of men is measured
#    where violence hardly reaches, at older ages:
#        R = (Xm / Em) / (Xf / Ef)
#    main: R and the hidden violence solved together from 15-44 and 45-59
#    (below); sensitivity: R measured at 45-59, at 55+ or at 60+ alone
#    with X the excess and E the expected deaths of 96. The hunger excess of
#    men at age a is then R (Xf,a / Ef,a) Em,a, and the rest of the male
#    excess at 15-44 is hidden violence (in violent deaths with the
#    denominator of the estimator, pi - rho (1 - pi), rho the expected male /
#    female ratio at 15-44). Registered violence puts a share s
#    of its known-age male excess at 15-44 (75-80 %); hidden violence is
#    taken to have the same shape, so its total is the part at 15-44 / s.
#    The ceiling of 96
#    (all the non-violent male excess at 15-44 is violence) is also scaled
#    by 1 / s.
#    total violence = registered violent causes (H of 96, by age) + hidden.
# 2. provinces: the male excess of each province in each cause group (as in
#    93) is split with the national shares of that cause in 96: the part at
#    15-44, the part at 45+ (hunger), and children / unknown age. The hidden
#    violence of a province is its non-violent part at 15-44 times the
#    national ratio hidden / (non-violent part at 15-44) of that year.
#    This carries the national age shape of each cause to every province:
#    where hunger killed younger men than in the country as a whole, the
#    province's hidden violence is overstated, and the other way round.
#
# input    output/tables/intl_spain_cause_age_excess.csv (96)
#          output/tables/intl_spain_cause_age_male_excess.csv (96)
#          data_input/reference/spain_ine_deaths_province_cause_groups_sex_1933-1946.csv
# output   output/tables/intl_spain_hunger_violence_national.csv
#          output/tables/intl_spain_hunger_violence_1940_1942.csv
#          output/tables/intl_spain_hunger_violence_provinces.csv
#          figures/09_international/spain_hunger_violence_provinces.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); gc(); source("code/00_setup.R")
options(width = 220)
pi_m <- 0.95
base_yrs <- c(1933, 1935)
yrs <- 1939:1946   # province causes (93): no 1936-1938
viol <- "Violencia registrada (homicidio, guerra, ejecución, accidentes)"
young <- c("15-24", "25-34", "35-44"); old55 <- c("55-59", "60+")

ex <- read_csv("output/tables/intl_spain_cause_age_excess.csv", show_col_types = FALSE)
mk <- read_csv("output/tables/intl_spain_cause_age_male_excess.csv", show_col_types = FALSE)

# 1. national -----------------------------------------------------------------
nv <- ex |> filter(cause != viol) |> summarise(X = sum(excess), E = sum(expected), .by = c(year, sex, age))
rel <- function(d, ages) d |> filter(age %in% ages) |> summarise(r = sum(X) / sum(E), .by = c(year, sex)) |>
  pivot_wider(names_from = sex, values_from = r) |> transmute(year, R = male / female)
# main: R and the hidden violence solved together from 15-44 and 45-59, with
# R the same at both ages and the hidden violence at 45-59 a share q of the
# one at 15-44, q as in registered violence:
#   X_y = R h_y + V,  X_m = R h_m + q V,  h = (Xf / Ef) Em
mid <- c("45-54", "55-59")
q <- mk |> filter(cause == viol) |> summarise(q = sum(H[age %in% mid]) / sum(H[age %in% young]), .by = year)
hh <- nv |> filter(age %in% c(young, mid)) |> mutate(b = ifelse(age %in% young, "y", "m")) |>
  summarise(X = sum(X), E = sum(E), .by = c(year, sex, b)) |> pivot_wider(names_from = sex, values_from = c(X, E)) |>
  mutate(h = X_female / E_female * E_male) |> select(year, b, X_male, h) |> pivot_wider(names_from = b, values_from = c(X_male, h))
Rj <- hh |> left_join(q, by = "year") |> transmute(year, R = (X_male_m - q * X_male_y) / (h_m - q * h_y), ages = "joint 15-44 + 45-59")
Rs <- bind_rows(Rj, rel(nv, old55) |> mutate(ages = "55+"), rel(nv, mid) |> mutate(ages = "45-59"),
                rel(nv, "60+") |> mutate(ages = "60+"))
sv <- mk |> filter(cause == viol, !age %in% c("desconocida", "0-4", "5-14")) |>
  summarise(s = sum(H[age %in% young]) / sum(H), .by = year)
vreg <- mk |> filter(cause == viol) |> summarise(V_reg = sum(H), .by = year)
nvy <- mk |> filter(cause != viol, !grepl("^Compos", cause), age %in% young) |> summarise(H_nv_1544 = sum(H), .by = year)

est <- nv |> filter(age %in% young) |> pivot_wider(names_from = sex, values_from = c(X, E)) |>
  cross_join(Rs |> rename(yr = year)) |> filter(yr == year) |> select(-yr) |>
  mutate(hunger_m = R * X_female / E_female * E_male, hidden_m = X_male - hunger_m) |>
  summarise(X_m_1544 = sum(X_male), X_f_1544 = sum(X_female), hunger_m_1544 = sum(hunger_m), hidden_m_1544 = sum(hidden_m),
            E_m_1544 = sum(E_male), E_f_1544 = sum(E_female), R = R[1], .by = c(year, ages)) |>
  left_join(sv, by = "year") |> left_join(vreg, by = "year") |> left_join(nvy, by = "year") |>
  mutate(rho_y = E_m_1544 / E_f_1544, denom = pi_m - rho_y * (1 - pi_m),
         hidden = pmax(0, hidden_m_1544) / s / denom, total = V_reg + hidden,
         ceiling_hidden = H_nv_1544 / s, ceiling_total = V_reg + ceiling_hidden)
write_csv(est, "output/tables/intl_spain_hunger_violence_national.csv")
cat("== hunger ratio R (relative excess of men / of women, non-violent causes) and hidden violence ==\n")
print(as.data.frame(est |> mutate(across(c(X_m_1544, X_f_1544, hunger_m_1544, hidden_m_1544, V_reg, hidden, total, ceiling_hidden, ceiling_total), round),
                                  R = round(R, 2), s = round(s, 2)) |> arrange(ages, year)), row.names = FALSE)
Htot <- mk |> summarise(H_total = sum(H), .by = year)
p <- est |> filter(year %in% 1940:1942) |> left_join(Htot, by = "year") |>
  summarise(across(c(H_total, V_reg, hidden, total, ceiling_hidden, ceiling_total), sum), .by = ages) |>
  mutate(hunger_other = H_total - total)
cat("\n== 1940-1942 (H_total: male excess of all causes, age-standardised, 96) ==\n")
print(as.data.frame(p |> mutate(across(where(is.numeric), round))), row.names = FALSE)
write_csv(p, "output/tables/intl_spain_hunger_violence_1940_1942.csv")

# 2. provinces ----------------------------------------------------------------
ca <- read_csv("data_input/reference/spain_ine_deaths_province_cause_groups_sex_1933-1946.csv", show_col_types = FALSE,
               col_types = cols(province_code = col_character(), item = col_character()))
prov_names <- ca |> distinct(province_code, province)
pg <- ca |> mutate(group = ifelse(group == 5, 6, group)) |>
  summarise(deaths = sum(deaths), .by = c(year, province_code, sex, group))
tot <- pg |> filter(group == 1) |> select(year, province_code, sex, total = deaths)
oth <- pg |> filter(group > 1) |> summarise(s = sum(deaths), .by = c(year, province_code, sex)) |>
  left_join(tot, by = c("year", "province_code", "sex")) |> mutate(group = 19, deaths = total - s)
pg <- bind_rows(pg |> filter(group > 1), oth |> select(year, province_code, sex, group, deaths)) |>
  filter(year %in% c(base_yrs, yrs))
# male excess by province and cause group, as in 93
w <- pg |> pivot_wider(names_from = sex, values_from = deaths, values_fill = 0)
b <- w |> filter(year %in% base_yrs) |> summarise(m = sum(male), f = sum(female), .by = c(province_code, group)) |>
  mutate(rho = sum(m) / sum(f), .by = province_code) |>
  mutate(rho_c = ifelse(pmin(m, f) < 100 | group == 2, rho, m / f))
k <- w |> left_join(b |> select(province_code, group, rho, rho_c), by = c("province_code", "group")) |>
  mutate(K = male - rho_c * female, comp = (rho_c - rho) * female)
k0 <- k |> filter(year %in% base_yrs) |> summarise(K0 = mean(K), comp0 = mean(comp), .by = c(province_code, group))
kp <- k |> filter(year %in% yrs) |> left_join(k0, by = c("province_code", "group")) |>
  mutate(K = ifelse(group == 2, K - K0, K), comp = comp - comp0, denom = pi_m - rho * (1 - pi_m),
         H = K / denom, Hc = comp / denom)
# the cause groups of 93 in the causes of 96
g2c <- c(`2` = viol, `4` = viol, `3` = "Suicidio", `6` = "Mal definidas y muerte repentina", `7` = "Corazón y circulatorio",
         `8` = "Corazón y circulatorio", `9` = "Tuberculosis", `10` = "Tuberculosis", `11` = "Tifus y fiebre tifoidea",
         `12` = "Tifus y fiebre tifoidea", `13` = "Respiratorias y gripe", `14` = "Respiratorias y gripe", `15` = "Diarrea y enteritis",
         `16` = "Enfermedades generales y avitaminosis", `17` = "Senilidad", `18` = "Cáncer", `19` = "Otras causas")
# national shares of each cause by broad age; nephritis is inside "other" in the province file
sh <- mk |> mutate(cause = ifelse(cause == "Nefritis", "Otras causas", cause),
                   b = case_when(age %in% young ~ "y", age %in% c("45-54", old55) ~ "o", .default = "r")) |>
  summarise(H = sum(H), .by = c(year, cause, b)) |> pivot_wider(names_from = b, values_from = H, values_fill = 0) |>
  # shares of the positive parts, so that a cause with a small or negative national total does not blow up
  mutate(across(c(y, o, r), ~ pmax(.x, 0)), n = y + o + r,
         s_y = ifelse(n > 0, y / n, NA), s_o = ifelse(n > 0, o / n, NA), s_r = ifelse(n > 0, r / n, NA))
pool <- sh |> filter(cause != viol, !grepl("^Compos", cause)) |> summarise(across(c(y, o, r), sum), .by = year) |>
  mutate(n = y + o + r, py = y / n, po = o / n, pr = r / n) |> select(year, py, po, pr)
sh <- sh |> left_join(pool, by = "year") |>
  mutate(small = n < 300, s_y = ifelse(small | is.na(s_y), py, s_y), s_o = ifelse(small | is.na(s_o), po, s_o),
         s_r = ifelse(small | is.na(s_r), pr, s_r)) |> select(year, cause, s_y, s_o, s_r)
# hidden violence (all ages) per unit of non-violent male excess at 15-44, national
hid_ratio <- est |> filter(ages == "joint 15-44 + 45-59") |> transmute(year, hr = hidden / H_nv_1544)
pv <- kp |> mutate(cause = g2c[as.character(group)]) |> left_join(sh, by = c("year", "cause")) |>
  mutate(violent = ifelse(cause == viol, H, 0), nv_young = ifelse(cause == viol, 0, H * s_y),
         nv_old = ifelse(cause == viol, 0, H * s_o), nv_rest = ifelse(cause == viol, 0, H * s_r)) |>
  summarise(across(c(violent, nv_young, nv_old, nv_rest), sum), comp = sum(Hc), H_total = sum(H) + sum(Hc), .by = c(year, province_code)) |>
  left_join(hid_ratio, by = "year") |>
  mutate(hidden = pmax(0, nv_young) * hr, violence = violent + hidden, hunger_other = H_total - violence) |>
  left_join(prov_names, by = "province_code") |> relocate(province, .after = province_code)
write_csv(pv, "output/tables/intl_spain_hunger_violence_provinces.csv")
cat("\nprovinces summed against the national figures (all-ages H of 93, so not the age-standardised totals of part 1):\n")
print(as.data.frame(pv |> summarise(across(c(H_total, violent, nv_young, nv_old, nv_rest, comp, hidden, violence), ~ round(sum(.x))), .by = year)), row.names = FALSE)
pp <- pv |> filter(year %in% 1940:1942) |>
  summarise(across(c(H_total, violent, nv_young, nv_old, nv_rest, comp, hidden, violence, hunger_other), sum), .by = c(province_code, province)) |>
  mutate(share_violence = violence / H_total)
cat("\n== provinces, 1940-1942: male excess (violent-equivalent) split into registered violence, hidden violence and the rest ==\n")
print(as.data.frame(pp |> arrange(-H_total) |> mutate(across(where(is.numeric), ~ round(.x, ifelse(cur_column() == "share_violence", 2, 0)))) |> head(25)), row.names = FALSE)
cat("\nshare of violence, 1940-1942, by region of the provinces with the largest excess:\n")
sw <- c("11", "41", "29", "06", "21", "14")
print(pp |> mutate(region = ifelse(province_code %in% sw, "southwest (Cádiz, Sevilla, Málaga, Badajoz, Huelva, Córdoba)", "rest")) |>
        summarise(H_total = round(sum(H_total)), violence = round(sum(violence)), share = round(sum(violence) / sum(H_total), 2), .by = region))

# figure ---------------------------------------------------------------------
top <- pp |> arrange(-H_total) |> head(30)
f <- top |> transmute(province, `Violencia registrada` = violent, `Violencia oculta (estimada)` = hidden,
                      `Hambre y otras causas` = hunger_other) |>
  pivot_longer(-province) |>
  mutate(name = factor(name, rev(c("Violencia registrada", "Violencia oculta (estimada)", "Hambre y otras causas"))),
         province = factor(province, rev(top$province)))
p1 <- ggplot(f, aes(value / 1000, province, fill = name)) +
  geom_col(width = 0.7) +
  geom_vline(xintercept = 0, colour = "grey40") +
  scale_fill_manual(values = c(`Violencia registrada` = "#7f1d1d", `Violencia oculta (estimada)` = "#e07b39", `Hambre y otras causas` = "#a3c45a"),
                    breaks = c("Violencia registrada", "Violencia oculta (estimada)", "Hambre y otras causas"), name = NULL) +
  labs(title = "España 1940-1942: el exceso de muertes de hombres por provincia, separado en violencia y hambre",
       subtitle = paste0("Muertes violentas equivalentes (π = 0,95), 30 provincias con más exceso. Violencia registrada: homicidio, guerra, ejecuciones y otras muertes violentas.\n",
                         "Violencia oculta y hambre: el exceso de cada causa no violenta repartido por edad con la forma nacional de esa causa (script 96)."),
       x = "miles", y = NULL) +
  theme_minimal(base_size = 10) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"))
ggsave("figures/09_international/spain_hunger_violence_provinces.png", p1, w = 12, h = 9, bg = "white", dpi = 160)
cat("\nfigure written\n")
