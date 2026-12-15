# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 99. Spain 1940-1942: the hunger ratio measured where there was little
#     violence, the province split with each province's own ages, and
#     intervals for the violence of 1940-1942
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 97 takes hunger out of the non-violent male excess at 15-44 with a ratio R:
# how much more hunger raised the deaths of men than those of women, in
# relative terms (R = (Xm / Em) / (Xf / Ef)). It solves R from the national
# ages 15-44 and 45-59. 95 found that, where violence was small, crises did
# not raise the sex ratio of all ages. Here R is measured at 15-44 itself,
# with the province extract of 91 (all causes, single ages 15-44, 1933-1946):
#
# 1. low-violence provinces: Lugo, Orense, Las Palmas, Tenerife and Soria
#    (sample C of 95), and the fifth of provinces with the least registered
#    violence in 1936-1940 per pre-war male death. There the relative excess
#    of men at 15-44, net of registered violence, over that of women is R
#    plus whatever hidden violence they had: an upper bound for R.
# 2. all provinces: the relative excess of men at 15-44 (net of registered
#    violence) on that of women, controlling for the registered violence of
#    1936-1940 per pre-war male death (repression intensity), weighted by
#    the expected male deaths. The slope on women is R; hunger and violence
#    were both worse in the south, so the control matters.
# 3. provinces with their own ages: in each province, hidden violence at
#    15-44 = (male excess at 15-44 net of registered violence) - R (Xf / Ef)
#    Em, with the women of that province, scaled to all ages by 1 / s and
#    to violent deaths by the denominator of the estimator, as in 97.
# 4. intervals: Poisson noise in the deaths of 1940-1942 and in the pre-war
#    base, redrawn 2,000 times (400 with provinces resampled); for 97's joint estimate and for the
#    alternatives with R from 1 and 2 (provinces also resampled).
#
# Registered violence at 15-44 by province: the male excess in the violent
# cause groups of 97 (H back to deaths by the denominator) times the national
# share of registered violence at 15-44 (s, 96). Expected deaths: the mean of
# 1933 and 1935 times the national pre-war trend of all-cause deaths of that
# sex (as in 96).
#
# input    data_input/reference/spain_ine_deaths_province_sex_age15-44_1933-1946.csv
#          data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv
#          output/tables/intl_spain_causes_check.csv (83)
#          output/tables/intl_spain_cause_age_excess.csv, _male_excess.csv (96)
#          output/tables/intl_spain_hunger_violence_national.csv, _provinces.csv (97)
# output   output/tables/intl_spain_hunger_ratio.csv
#          output/tables/intl_spain_hunger_violence_own_ages.csv
#          output/tables/intl_spain_violence_1940_1942_intervals.csv
#          figures/09_international/spain_hunger_ratio.png
#          figures/09_international/spain_hunger_violence_own_ages.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); gc(); source("code/00_setup.R")
options(width = 220)
set.seed(1941)
pi_m <- 0.95
base_yrs <- c(1933, 1935)
yrs <- 1940:1942
nsim <- 2000; nsim_p <- 400   # provinces resampled: slower
viol <- "Violencia registrada (homicidio, guerra, ejecución, accidentes)"
young <- c("15-24", "25-34", "35-44"); mid <- c("45-54", "55-59")
lowC <- c("27", "32", "35", "38", "42")   # Lugo, Orense, Las Palmas, Tenerife, Soria

# data -----------------------------------------------------------------------
a <- read_csv("data_input/reference/spain_ine_deaths_province_sex_age15-44_1933-1946.csv", show_col_types = FALSE,
              col_types = cols(province_code = col_character())) |>
  summarise(d = sum(deaths), .by = c(year, province_code, sex)) |> pivot_wider(names_from = sex, values_from = d) |>
  rename(m15 = male, f15 = female)
sp <- read_csv("data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv", show_col_types = FALSE,
               col_types = cols(province_code = col_character())) |>
  filter(!is.na(province_code), !grepl("+", province_code, fixed = TRUE), sex != "total")
names_p <- sp |> distinct(province_code, province) |> distinct(province_code, .keep_all = TRUE)
# national pre-war trend of all-cause deaths by sex, as in 96
trend <- sp |> summarise(deaths = sum(deaths), .by = c(year, sex)) |> filter(year <= 1935) |> group_by(sex) |>
  group_modify(~ { f <- lm(log(deaths) ~ year, data = .x)
                   tibble(year = c(base_yrs, yrs), tr = exp(predict(f, tibble(year = c(base_yrs, yrs))))) }) |> ungroup() |>
  mutate(factor = tr / mean(tr[year %in% base_yrs]), .by = sex) |> select(sex, year, factor) |>
  pivot_wider(names_from = sex, values_from = factor, names_prefix = "tf_")
allc <- sp |> select(year, province_code, sex, deaths) |> pivot_wider(names_from = sex, values_from = deaths) |>
  rename(m_all = male, f_all = female)
x <- a |> left_join(allc, by = c("year", "province_code"))
base <- x |> filter(year %in% base_yrs) |>
  summarise(bm = mean(m15), bf = mean(f15), bm_all = mean(m_all), bf_all = mean(f_all), .by = province_code) |>
  mutate(rho15 = bm / bf, rho_all = bm_all / bf_all)
# registered violence: 1936-1940 per pre-war male death (repression intensity)
cc <- read_csv("output/tables/intl_spain_causes_check.csv", show_col_types = FALSE, col_types = cols(province_code = col_character()))
vint <- cc |> filter(year %in% 1936:1940) |> summarise(v3640 = sum(violent_reg_m), .by = province_code) |>
  left_join(base |> select(province_code, bm_all), by = "province_code") |> mutate(vrate = v3640 / bm_all / 5)
lowQ <- vint |> arrange(vrate) |> head(round(nrow(vint) / 5)) |> pull(province_code)
# national share of registered violence at 15-44 (s) and the joint R of 97
nat97 <- read_csv("output/tables/intl_spain_hunger_violence_national.csv", show_col_types = FALSE)
s_y <- nat97 |> filter(ages == "joint 15-44 + 45-59") |> select(year, s, R_joint = R, V_reg, H_nv_1544, hidden97 = hidden, total97 = total)
# registered violence by province and year, violent-equivalent (97)
pv97 <- read_csv("output/tables/intl_spain_hunger_violence_provinces.csv", show_col_types = FALSE, col_types = cols(province_code = col_character())) |>
  select(year, province_code, violent)

# province table: relative excess at 15-44, net of registered violence ------
build <- function(x, base) {
  x |> filter(year %in% yrs) |> left_join(base, by = "province_code") |> left_join(trend, by = "year") |>
    left_join(pv97, by = c("year", "province_code")) |> left_join(s_y |> select(year, s), by = "year") |>
    mutate(Em = bm * tf_male, Ef = bf * tf_female,
           denom = pi_m - rho_all * (1 - pi_m),
           vm15 = violent * denom * s,                           # male excess of registered violence at 15-44 (H = K / denom)
           vf15 = violent * (1 - pi_m) * s,                      # female registered violent deaths at 15-44 (pi)
           Xm = m15 - Em - vm15, Xf = f15 - Ef - vf15,
           rm = Xm / Em, rf = Xf / Ef)
}
p <- build(x, base) |> left_join(vint |> select(province_code, vrate), by = "province_code")

R_low <- function(p, set) p |> filter(province_code %in% set) |> summarise(R = (sum(Xm) / sum(Em)) / (sum(Xf) / sum(Ef)), .by = year) |>
  bind_rows(p |> filter(province_code %in% set) |> summarise(R = (sum(Xm) / sum(Em)) / (sum(Xf) / sum(Ef))) |> mutate(year = 0))
R_reg <- function(p) {
  f <- function(d) { m <- lm(rm ~ rf + vrate, data = d, weights = Em); unname(coef(m)["rf"]) }
  bind_rows(p |> group_by(year) |> group_modify(~ tibble(R = f(.x))) |> ungroup(),
            tibble(year = 0, R = { m <- lm(rm ~ rf + vrate + factor(year), data = p, weights = Em); unname(coef(m)["rf"]) }))
}
# hidden violence by province with a given R by year; national = sum
split_prov <- function(p, Rt) {
  p |> left_join(Rt, by = "year") |>
    mutate(hunger_m15 = R * rf * Em, hid_m15 = Xm - hunger_m15,
           hidden = pmax(0, hid_m15) / s / denom, hidden_signed = hid_m15 / s / denom)
}
# R by year for the province split; the five low-violence provinces are too small for one R a year (1942: women hardly
# above expected), so they use their R pooled over 1940-1942
Rt_of <- function(r, mm) if (grepl("Lugo", mm)) tibble(year = yrs, R = r$R[r$year == 0]) else r |> filter(year != 0) |> select(year, R)

# 1-2. the hunger ratio -------------------------------------------------------
cat("== relative excess at 15-44, net of registered violence, 1940-1942 ==\n")
show <- p |> filter(province_code %in% lowC) |> left_join(names_p, by = "province_code") |>
  transmute(year, province, Em = round(Em), Xm = round(Xm), Ef = round(Ef), Xf = round(Xf), rm = round(rm, 3), rf = round(rf, 3))
print(as.data.frame(show), row.names = FALSE)
cat("national (all provinces):\n")
print(as.data.frame(p |> summarise(rm = sum(Xm) / sum(Em), rf = sum(Xf) / sum(Ef), .by = year) |> mutate(R_raw = rm / rf) |>
                      mutate(across(-year, ~ round(.x, 3)))), row.names = FALSE)
Rtab <- bind_rows(
  R_low(p, lowC) |> mutate(method = "low violence: Lugo, Orense, Las Palmas, Tenerife, Soria"),
  R_low(p, lowQ) |> mutate(method = "low violence: lowest fifth of registered violence 1936-1940"),
  R_reg(p) |> mutate(method = "all provinces: regression on women, controlling for violence 1936-1940"),
  s_y |> transmute(year, R = R_joint, method = "97: national, joint 15-44 + 45-59"))
cat("\nlowest fifth of registered violence 1936-1940:", paste(names_p$province[match(lowQ, names_p$province_code)], collapse = ", "), "\n")

# bootstrap for the R of 1 and 2: Poisson counts and resampled provinces
pois_x <- function(x) x |> mutate(m15 = rpois(n(), m15), f15 = rpois(n(), f15), m_all = rpois(n(), m_all), f_all = rpois(n(), f_all))
x_used <- x |> filter(year %in% c(base_yrs, yrs))
boot_R <- map_dfr(1:nsim_p, function(i) {
  xs <- pois_x(x_used)
  bs <- xs |> filter(year %in% base_yrs) |>
    summarise(bm = mean(m15), bf = mean(f15), bm_all = mean(m_all), bf_all = mean(f_all), .by = province_code) |>
    mutate(rho15 = bm / bf, rho_all = bm_all / bf_all)
  ps <- build(xs, bs) |> left_join(vint |> select(province_code, vrate), by = "province_code")
  # resample provinces (keeping each province's three years together) for the regression
  pick <- sample(unique(ps$province_code), replace = TRUE)
  pr <- map_dfr(seq_along(pick), ~ ps |> filter(province_code == pick[.x]) |> mutate(province_code = paste0(pick[.x], "_", .x)))
  pl <- ps |> filter(province_code %in% lowC)
  pick_l <- sample(lowC, replace = TRUE)
  pl <- map_dfr(seq_along(pick_l), ~ pl |> filter(province_code == pick_l[.x]) |> mutate(province_code = paste0(pick_l[.x], "_", .x)))
  bind_rows(R_low(pl, unique(pl$province_code)) |> mutate(method = "low violence: Lugo, Orense, Las Palmas, Tenerife, Soria"),
            R_reg(pr) |> mutate(method = "all provinces: regression on women, controlling for violence 1936-1940"),
            # national hidden violence with these R (provinces summed, all provinces, own ages)
            ) |> mutate(sim = i) |>
    (\(r) { hv <- map_dfr(unique(r$method), function(mm) {
              Rt <- r |> filter(method == mm) |> Rt_of(mm)
              split_prov(ps, Rt) |> summarise(hidden = sum(hidden_signed), violent = sum(violent)) |> mutate(method = mm) })
            r |> left_join(hv, by = "method") })()
})
ci <- function(v) c(lo = unname(quantile(v, 0.05, na.rm = TRUE)), hi = unname(quantile(v, 0.95, na.rm = TRUE)))
Rci <- boot_R |> summarise(R_lo = ci(R)[1], R_hi = ci(R)[2], .by = c(method, year))
Rtab <- Rtab |> left_join(Rci, by = c("method", "year")) |> mutate(year = ifelse(year == 0, "1940-1942", as.character(year)))
write_csv(Rtab, "output/tables/intl_spain_hunger_ratio.csv")
cat("\n== hunger ratio R at 15-44 (90 % interval: Poisson counts and resampled provinces) ==\n")
print(as.data.frame(Rtab |> mutate(across(c(R, R_lo, R_hi), ~ round(.x, 2))) |> arrange(method, year)), row.names = FALSE)

# 3. provinces with their own ages --------------------------------------------
Rj <- s_y |> select(year, R = R_joint)
own <- split_prov(p, Rj) |> left_join(names_p, by = "province_code")
cat("\n== national sums of the province split, 1940-1942 (R joint of 97) ==\n")
cmp <- own |> summarise(hidden_prov = sum(hidden), hidden_signed = sum(hidden_signed), .by = year) |>
  left_join(s_y |> select(year, hidden97), by = "year")
print(as.data.frame(cmp |> mutate(across(-year, round))), row.names = FALSE)
# the same, with the R of the low-violence provinces (pooled 1940-1942)
R_lowC <- Rtab |> filter(grepl("Lugo", method), year == "1940-1942") |> pull(R)
own_low <- split_prov(p, tibble(year = yrs, R = R_lowC))
# all-ages male excess by province (91's estimator) for the shares
Hall <- x |> filter(year %in% yrs) |> left_join(base, by = "province_code") |>
  transmute(year, province_code, H_all = (m_all - rho_all * f_all) / (pi_m - rho_all * (1 - pi_m)))
po <- own |> left_join(Hall, by = c("year", "province_code")) |> left_join(own_low |> select(year, province_code, hidden_lowR = hidden_signed), by = c("year", "province_code")) |>
  summarise(across(c(H_all, violent, hidden_signed, hidden_lowR, Xm, Xf, Em, Ef), sum), .by = c(province_code, province)) |>
  # the signed hidden violence, summed over 1940-1942: noise in a small province can make a year negative, and
  # cutting each year at zero would add up to twice the national figure
  mutate(hidden = hidden_signed, violence = violent + hidden, hunger_other = H_all - violence, share_violence = violence / H_all,
         share_violence_lowR = (violent + hidden_lowR) / H_all, rm = Xm / Em, rf = Xf / Ef)
p97 <- read_csv("output/tables/intl_spain_hunger_violence_provinces.csv", show_col_types = FALSE, col_types = cols(province_code = col_character())) |>
  filter(year %in% yrs) |> summarise(hidden97 = sum(hidden), violence97 = sum(violence), H97 = sum(H_total), .by = province_code) |>
  mutate(share97 = violence97 / H97)
po <- po |> left_join(p97, by = "province_code")
write_csv(po, "output/tables/intl_spain_hunger_violence_own_ages.csv")
cat("\n== provinces 1940-1942 with their own ages (R joint of 97), against 97 (national age shape) ==\n")
print(as.data.frame(po |> arrange(-H_all) |> head(25) |>
                      transmute(province, H_all = round(H_all), violent = round(violent), hidden = round(hidden), hidden97 = round(hidden97),
                                rm = round(rm, 2), rf = round(rf, 2), share = round(share_violence, 2), share97 = round(share97, 2),
                                share_lowR = round(share_violence_lowR, 2))), row.names = FALSE)
sw <- c("11", "41", "29", "06", "21", "14")
reg_s <- po |> mutate(region = ifelse(province_code %in% sw, "southwest", "rest")) |>
  summarise(H_all = sum(H_all), violence = sum(violence), violence97 = sum(violence97), H97 = sum(H97),
            violence_lowR = sum(violent + hidden_lowR), .by = region) |>
  mutate(share = violence / H_all, share97 = violence97 / H97, share_lowR = violence_lowR / H_all)
cat("\nshare of violence by region, 1940-1942:\n"); print(as.data.frame(reg_s |> mutate(across(where(is.numeric), ~ round(.x, 2)))), row.names = FALSE)
cat("sum of province hidden violence 1940-1942 (signed):", round(sum(po$hidden)), "| 97 national:", round(sum(s_y$hidden97[s_y$year %in% yrs])),
    "| 97 provinces:", round(sum(po$hidden97)), "\n")

# 4. intervals for 1940-1942 ----------------------------------------------------
# 97's joint estimate with Poisson noise in the national cause x age x sex cells
ex <- read_csv("output/tables/intl_spain_cause_age_excess.csv", show_col_types = FALSE) |> filter(year %in% yrs)
mk <- read_csv("output/tables/intl_spain_cause_age_male_excess.csv", show_col_types = FALSE)
q <- mk |> filter(cause == viol) |> summarise(q = sum(H[age %in% mid]) / sum(H[age %in% young]), .by = year) |> filter(year %in% yrs)
cells <- ex |> filter(cause != viol, age %in% c(young, mid))
vcell <- ex |> filter(cause == viol)
key <- cells |> distinct(sex, cause, age)
vkey <- vcell |> distinct(sex, age)
joint_once <- function(noise = TRUE) {
  zc <- key |> mutate(z = if (noise) rnorm(n()) else 0)
  zv <- vkey |> mutate(z = if (noise) rnorm(n()) else 0)
  cl <- cells |> left_join(zc, by = c("sex", "cause", "age")) |>
    mutate(D = if (noise) rpois(n(), deaths) else deaths, E = expected * (1 + z / sqrt(2 * pmax(expected, 1))), X = D - E)
  ha <- cl |> filter(age %in% young) |> summarise(X = sum(X), E = sum(E), .by = c(year, sex, age)) |>
    pivot_wider(names_from = sex, values_from = c(X, E)) |> summarise(h_age = sum(X_female / E_female * E_male), .by = year)
  hh <- cl |> mutate(b = ifelse(age %in% young, "y", "m")) |> summarise(X = sum(X), E = sum(E), .by = c(year, sex, b)) |>
    pivot_wider(names_from = sex, values_from = c(X, E)) |> mutate(h = X_female / E_female * E_male) |>
    left_join(q, by = "year") |> select(year, b, X_male, h, E_male, E_female, q) |>
    pivot_wider(names_from = b, values_from = c(X_male, h, E_male, E_female)) |>
    mutate(R = (X_male_m - q * X_male_y) / (h_m - q * h_y), hid_m = NA,
           rho_y = E_male_y / E_female_y, denom = pi_m - rho_y * (1 - pi_m)) |>
    left_join(s_y |> select(year, s, V_reg), by = "year") |> left_join(ha, by = "year") |>
    mutate(hid_m = X_male_y - R * h_age)   # hunger by age, as in 97
  # registered violence: Poisson noise in the violent deaths of each sex and age
  vv <- vcell |> left_join(zv, by = c("sex", "age")) |>
    mutate(D = if (noise) rpois(n(), deaths) else deaths, E = expected * (1 + z / sqrt(2 * pmax(expected, 1))), X = D - E) |>
    summarise(dV = sum((X - (deaths - expected))[sex == "male"]), .by = year)
  hh |> left_join(vv, by = "year") |>
    mutate(V = V_reg + dV / denom, hidden = pmax(0, hid_m) / s / denom, total = V + hidden) |>
    summarise(V = sum(V), hidden = sum(hidden), total = sum(total))
}
pt <- joint_once(FALSE)
bj <- map_dfr(1:nsim, ~ joint_once(TRUE))
bj_R <- boot_R |> filter(year == 1940) |> distinct(sim, method, hidden, violent)  # one row per draw and method
iv <- bind_rows(
  tibble(estimate = "97: joint R (national causes by age)", violence = pt$total, lo = ci(bj$total)[1], hi = ci(bj$total)[2],
         hidden = pt$hidden, hidden_lo = ci(bj$hidden)[1], hidden_hi = ci(bj$hidden)[2]),
  map_dfr(unique(bj_R$method), function(mm) {
    d <- bj_R |> filter(method == mm)
    Rt <- Rtab |> filter(method == mm) |> mutate(year = ifelse(year == "1940-1942", 0L, as.integer(year))) |> Rt_of(mm)
    h0 <- split_prov(p, Rt) |> summarise(h = sum(hidden_signed), v = sum(violent))
    tibble(estimate = paste0("R from ", mm, " (provinces, own ages)"), violence = h0$v + h0$h,
           lo = ci(d$violent + d$hidden)[1], hi = ci(d$violent + d$hidden)[2],
           hidden = h0$h, hidden_lo = ci(d$hidden)[1], hidden_hi = ci(d$hidden)[2]) }))
write_csv(iv, "output/tables/intl_spain_violence_1940_1942_intervals.csv")
cat("\n== violence 1940-1942, with 90 % intervals ==\n")
print(as.data.frame(iv |> mutate(across(where(is.numeric), round))), row.names = FALSE)

# figures ----------------------------------------------------------------------
lab <- names_p |> filter(province_code %in% lowC)
f1d <- p |> left_join(names_p, by = "province_code") |> mutate(grp = ifelse(province_code %in% lowC, "Poca violencia (Lugo, Orense, Las Palmas, Tenerife, Soria)", "Resto"))
Rl <- Rtab |> filter(year %in% as.character(yrs)) |> mutate(year = as.integer(year))
g1 <- ggplot(f1d, aes(rf, rm)) +
  geom_hline(yintercept = 0, colour = "grey70") + geom_vline(xintercept = 0, colour = "grey70") +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed", colour = "grey40") +
  geom_abline(data = Rl |> filter(grepl("^97", method)), aes(slope = R, intercept = 0), colour = "#7f1d1d") +
  geom_point(aes(size = Em, colour = grp), alpha = 0.7) +
  geom_text(data = f1d |> filter(province_code %in% lowC), aes(label = province), size = 2.6, vjust = -1, colour = "#1f5f8b") +
  facet_wrap(~year) +
  scale_colour_manual(values = c("#1f5f8b", "grey60"), name = NULL) + scale_size_area(max_size = 5, guide = "none") +
  labs(title = "España 1940-1942: exceso relativo de muertes de hombres y de mujeres de 15-44 años, por provincia",
       subtitle = "Exceso sobre lo esperado (1933 y 1935 con la tendencia de preguerra), sin la violencia registrada. Línea discontinua: el hambre sube a hombres y mujeres por igual (R = 1).\nLínea roja: el R que supone el script 97 (edades 15-44 y 45-59 a nivel nacional).",
       x = "exceso relativo de mujeres de 15-44", y = "exceso relativo de hombres de 15-44") +
  theme_minimal(base_size = 10) + theme(legend.position = "bottom", plot.title = element_text(face = "bold"), panel.grid.minor = element_blank())
ggsave("figures/09_international/spain_hunger_ratio.png", g1, w = 14, h = 6, bg = "white", dpi = 160)

top <- po |> arrange(-H_all) |> head(30)
f2 <- top |> transmute(province, `Violencia registrada` = violent, `Violencia oculta (estimada)` = pmax(0, hidden), `Hambre y otras causas` = H_all - violent - pmax(0, hidden)) |>
  pivot_longer(-province) |>
  mutate(name = factor(name, rev(c("Violencia registrada", "Violencia oculta (estimada)", "Hambre y otras causas"))),
         province = factor(province, rev(top$province)))
g2 <- ggplot(f2, aes(value / 1000, province, fill = name)) +
  geom_col(width = 0.7) + geom_vline(xintercept = 0, colour = "grey40") +
  geom_point(data = top |> mutate(province = factor(province, rev(top$province))), aes(x = violence97 / 1000, y = province),
             inherit.aes = FALSE, shape = 124, size = 4) +
  scale_fill_manual(values = c(`Violencia registrada` = "#7f1d1d", `Violencia oculta (estimada)` = "#e07b39", `Hambre y otras causas` = "#a3c45a"),
                    breaks = c("Violencia registrada", "Violencia oculta (estimada)", "Hambre y otras causas"), name = NULL) +
  labs(title = "España 1940-1942: el exceso de muertes de hombres por provincia, con las edades de cada provincia",
       subtitle = "Muertes violentas equivalentes (π = 0,95), 30 provincias con más exceso. La violencia oculta sale del exceso de hombres de 15-44 de la provincia menos el hambre,\nmedida con las mujeres de 15-44 de la misma provincia. Raya negra: violencia total del script 97, con la forma nacional por edad.",
       x = "miles", y = NULL) +
  theme_minimal(base_size = 10) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"))
ggsave("figures/09_international/spain_hunger_violence_own_ages.png", g2, w = 12, h = 9, bg = "white", dpi = 160)
cat("\nfigures written\n")
