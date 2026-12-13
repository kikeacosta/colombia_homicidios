# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 93. Spain 1926-1946: does a mortality crisis move the sex ratio of the
#     non-violent deaths? Calibration where there is little violence, and the
#     excess-male estimate (80) with a crisis-adjusted sex ratio
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# The estimator of 80 keeps rho, the sex ratio of the non-violent deaths of a
# province, at its pre-war level. Its weak point is 1940-1942: if hunger and
# typhus killed proportionally more men, rho rose and part of the male excess
# read as violence is not violence. Here rho is let to move with the
# intensity of the mortality crisis, measured on women, whose deaths are
# almost all non-violent:
#     x_it = log(F_nv,it / Fhat_it)        crisis intensity
#     y_it = log(M_nv,it / F_nv,it) - log(rho_i)
#     y_it = a + beta x_it + e
# M_nv, F_nv are male and female deaths minus the violent deaths registered as
# such; Fhat is the female deaths expected from the pre-war years of the
# province (its own level and trend). beta > 0: crises kill more men; then
# rho_it = rho_i exp(beta x_it) and H falls.
#
# beta is estimated where violence is small, so the male excess is not
# violence:
#   A  peace, 1926-1935, every province (year-to-year crises)
#   B  1936-1940, province-years whose registered violence is under 1 % of
#      their deaths, minus that registered violence
#   C  1941-1942, the provinces with the least registered violence in
#      1936-1940 (under 1.5 %), minus registered homicide (the abridged list
#      of 1941-1942 has no war or execution items)
# The intercept a absorbs the violence that is in no register (positive in B
# and C); only the slope is used. In B and C the residual violence may still
# be correlated with the crisis; this is why the samples are compared.
#
# input    data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv
#          data_input/reference/spain_ine_deaths_province_cause_sex_1933-1942.csv
# output   output/tables/intl_spain_crisis_sex_ratio_beta.csv
#          output/tables/intl_spain_crisis_sex_ratio.csv
#          figures/09_international/spain_crisis_sex_ratio.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); gc(); source("code/00_setup.R")
options(width = 200)
pi_m <- 0.95

sp <- read_csv("data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv", show_col_types = FALSE,
               col_types = cols(province_code = col_character()))
w <- sp |> filter(!is.na(province_code), !grepl("+", province_code, fixed = TRUE)) |>
  select(year, province_code, sex, deaths) |> pivot_wider(names_from = sex, values_from = deaths)
lab <- sp |> filter(!is.na(province_code), year == max(year)) |> distinct(province_code, province)

# registered violence by province, sex and year (same groups as 83)
ca <- read_csv("data_input/reference/spain_ine_deaths_province_cause_sex_1933-1942.csv", show_col_types = FALSE,
               col_types = cols(province_code = col_character(), item = col_character())) |>
  # 1933-1935 are also in the file now; kept out so that peace years 1926-1935
  # are treated alike (no causes before 1933)
  filter(province != "TOTALES", year >= 1936)
violent_item <- function(label) !grepl("infantic", label, ignore.case = TRUE) & (
  (grepl("homicid", label, ignore.case = TRUE) & !grepl("accidente, homi", label, ignore.case = TRUE)) |
    grepl("guerra|bombard", label, ignore.case = TRUE) | grepl("ejecuci", label, ignore.case = TRUE))
vreg <- ca |> filter(violent_item(item_label)) |> summarise(v = sum(deaths), .by = c(year, province_code, sex)) |>
  pivot_wider(names_from = sex, values_from = v, names_prefix = "v_", values_fill = 0)

w <- w |> left_join(vreg, by = c("year", "province_code")) |>
  mutate(v_male = coalesce(v_male, 0), v_female = coalesce(v_female, 0))
pre <- w |> filter(year <= 1935)
rho <- pre |> summarise(lrho = mean(log(male / female)), .by = province_code)
fitF <- lm(log(female) ~ factor(province_code) / I(year - 1935), data = pre)
w <- w |> mutate(Fhat = exp(predict(fitF, w))) |> left_join(rho, by = "province_code") |> left_join(lab, by = "province_code") |>
  mutate(m_nv = male - v_male, f_nv = female - v_female,
         x = log(f_nv / Fhat), y = log(m_nv / f_nv) - lrho,
         share_reg = (v_male + v_female) / (male + female))

low_prov <- w |> filter(year %in% 1936:1940) |>
  summarise(s = sum(v_male + v_female) / sum(male + female), .by = c(province_code, province)) |> filter(s < 0.015)
cat("calibration C, provinces with registered violence under 1.5 % of deaths in 1936-1940:", paste(low_prov$province, collapse = ", "), "\n")

samples <- bind_rows(
  w |> filter(year <= 1935) |> mutate(sample = "A peace 1926-1935"),
  w |> filter(year %in% 1936:1940, share_reg < 0.01) |> mutate(sample = "B 1936-1940, registered violence < 1 %"),
  w |> filter(year %in% 1941:1942, province_code %in% low_prov$province_code) |> mutate(sample = "C 1941-1942, least violent provinces"))
samples <- bind_rows(samples, samples |> filter(year >= 1936) |> mutate(sample = "B + C pooled"))
fits <- samples |> nest_by(sample) |>
  mutate(fit = list(lm(y ~ x, data = data, weights = female)),
         n = nrow(data), a = coef(fit)[[1]], beta = coef(fit)[[2]], se = sqrt(vcov(fit)[2, 2]),
         beta_lo = beta - 1.96 * se, beta_hi = beta + 1.96 * se, x_max = max(data$x)) |>
  select(sample, n, a, beta, se, beta_lo, beta_hi, x_max) |> ungroup()
# noise in the female deaths enters x with + and y with -, and pulls beta
# down. Check: instrument x with the crisis of the other provinces in the same
# year (leave-one-out weighted mean), which shares no noise with the province.
# Peace only (A): in B and C the year is confounded with the war. In the big
# crises of C (x ~ 0.25) the noise (sd of log F ~ 0.015) is negligible.
iv <- w |> filter(year <= 1935) |>
  mutate(z = (sum(female * x) - female * x) / (sum(female) - female), .by = year)
st1 <- lm(x ~ z, data = iv, weights = female)
iv$xhat <- fitted(st1)
st2 <- lm(y ~ xhat, data = iv, weights = female)
ivb <- tibble(sample = "A peace 1926-1935, instrumented", n = nrow(iv), a = coef(st2)[[1]], beta = coef(st2)[[2]],
              se = sqrt(vcov(st2)[2, 2]), x_max = max(iv$x)) |>
  mutate(beta_lo = beta - 1.96 * se, beta_hi = beta + 1.96 * se)
cat("first stage: x on the other provinces' crisis, slope", round(coef(st1)[[2]], 2), "R2", round(summary(st1)$r.squared, 2),
    "(SE of the second stage not corrected for the first)\n")
fits <- bind_rows(fits, ivb)
cat("\n== slope of the sex ratio of non-violent deaths on the crisis intensity (weights: female deaths) ==\n")
print(as.data.frame(fits |> mutate(across(where(is.double), ~ round(.x, 3)))), row.names = FALSE)
write_csv(fits, "output/tables/intl_spain_crisis_sex_ratio_beta.csv")

# H with rho_it = rho_i exp(beta x_it), x from the non-violent female deaths:
# F_nv = F - (1 - pi) H, solved by iteration
est_H <- function(d, beta) {
  H <- (d$male - exp(d$lrho) * d$female) / (pi_m - exp(d$lrho) * (1 - pi_m))
  for (k in 1:100) {
    f_nv <- pmax(d$female - (1 - pi_m) * pmax(H, 0), 1)
    r <- exp(d$lrho + beta * log(f_nv / d$Fhat))
    H <- (d$male - r * d$female) / (pi_m - r * (1 - pi_m))
  }
  H
}
b_pool <- fits |> filter(sample == "B + C pooled")
b_all <- c(fits$beta, fits$beta_hi)
scen <- tibble(scenario = c("pre-war rho (80)", "beta pooled B + C", "beta peace (A)", "beta upper bound (worst case)"),
               beta = c(0, b_pool$beta, fits$beta[fits$sample == "A peace 1926-1935"], max(b_all)))
post <- w |> filter(year >= 1936)
res <- scen |> rowwise() |> mutate(d = list(post |> mutate(H = est_H(post, beta)))) |> ungroup() |>
  select(scenario, beta, d) |> unnest(d) |>
  select(scenario, beta, year, province_code, province, male, female, Fhat, x, H)
write_csv(res, "output/tables/intl_spain_crisis_sex_ratio.csv")

per <- function(y) ifelse(y <= 1939, "1936-1939", ifelse(y <= 1942, "1940-1942", "1943-1946"))
nat <- res |> summarise(H = sum(H), .by = c(scenario, beta, year))
cat("\n== national H by year and scenario ==\n")
print(as.data.frame(nat |> mutate(H = round(H)) |> select(-beta) |> pivot_wider(names_from = scenario, values_from = H)), row.names = FALSE)
cat("\n== by period ==\n")
print(as.data.frame(res |> mutate(period = per(year)) |> summarise(H = round(sum(H)), .by = c(scenario, period)) |>
                      pivot_wider(names_from = period, values_from = H)), row.names = FALSE)

# where the sex ratio rose with the crisis in 1941: provinces with the largest female excess
cat("\n== 1941: female excess (x) and change of the sex ratio (y), largest crises ==\n")
print(as.data.frame(w |> filter(year == 1941) |> arrange(-x) |> head(15) |>
                      transmute(province, x = round(x, 2), y = round(y, 2), least_violent = province_code %in% low_prov$province_code)), row.names = FALSE)

# figure ----
pal <- c("A peace 1926-1935" = "grey55", "B 1936-1940, registered violence < 1 %" = "#2a78d6", "C 1941-1942, least violent provinces" = "#f2a541")
sc <- samples |> filter(sample != "B + C pooled")
ln <- fits |> filter(sample %in% names(pal)) |> rowwise() |>
  mutate(d = list(tibble(x = seq(-0.25, x_max, length.out = 20)))) |> unnest(d) |> mutate(yhat = a + beta * x)
s41 <- w |> filter(year == 1941, x > 0.25, !province_code %in% low_prov$province_code)
p1 <- ggplot() +
  geom_hline(yintercept = 0, colour = "grey60", linewidth = 0.3) +
  geom_point(data = sc, aes(x, y, colour = sample, size = female), alpha = 0.55) +
  geom_line(data = ln, aes(x, yhat, colour = sample), linewidth = 0.9) +
  geom_point(data = s41, aes(x, y), shape = 4, size = 2, colour = "#c0392b") +
  ggrepel::geom_text_repel(data = s41, aes(x, y, label = province), size = 2.4, colour = "#c0392b", max.overlaps = 20) +
  scale_colour_manual(values = pal, name = NULL) + scale_size_area(max_size = 3, guide = "none") +
  guides(colour = guide_legend(ncol = 1)) +
  labs(title = "Crises where there is little violence do not raise the sex ratio",
       subtitle = paste0("Each dot a province-year. x: female deaths over the expected (log). y: sex ratio of non-violent deaths\n",
                         "over the pre-war one (log). Lines: weighted fit. Red crosses: 1941, other provinces with a large crisis (not used)."),
       x = "crisis intensity, log(female deaths / expected)", y = "log(sex ratio / pre-war)") +
  theme_minimal(base_size = 10) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"))
nat_f <- nat |> mutate(scenario = factor(scenario, scen$scenario))
p2 <- ggplot(nat_f, aes(year, H / 1000, colour = scenario)) +
  annotate("rect", xmin = 1936, xmax = 1939, ymin = -Inf, ymax = Inf, fill = "grey93") +
  geom_hline(yintercept = 0, colour = "grey60", linewidth = 0.3) +
  geom_line(linewidth = 0.8) + geom_point(size = 1.4) +
  scale_colour_manual(values = c("black", "#2a78d6", "grey55", "#c0392b"), name = NULL) +
  scale_x_continuous(breaks = 1936:1946) +
  guides(colour = guide_legend(ncol = 2)) +
  labs(title = "Spain: excess male deaths (H) with a crisis-adjusted sex ratio",
       subtitle = paste0("Worst case: the largest upper 95 % bound of the slope, beta = ", round(max(b_all), 2),
                         ".\nShare of men among the victims: 0.95."),
       x = NULL, y = "thousand deaths") +
  theme_minimal(base_size = 10) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"))
fig <- ggpubr::ggarrange(p1, p2, ncol = 2, widths = c(1.15, 1))
ggsave("figures/09_international/spain_crisis_sex_ratio.png", fig, w = 14, h = 6.5, bg = "white", dpi = 160)
