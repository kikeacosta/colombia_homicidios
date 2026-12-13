# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 93. Spain 1934 and 1939-1946: excess deaths by cause group and sex, and the
#     male excess inside each cause (where the hidden violence was registered)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# Deaths by province, sex and cause group, transcribed from the INE volumes
# (code/92_spain_cause_groups.R, Spain session). Years with causes: 1933,
# 1934, 1935 and 1939-1946 (1936-1938 are not in this file).
#
# groups. The 18 groups of the file, with two changes so that the groups
# mean the same in every year:
#   - sudden death (5) is joined to the ill-defined causes (6): the abridged
#     list of 1941-1946 has no sudden-death rubric
#   - "other causes" = total minus the 17 groups (about a quarter of deaths)
# The list changes in 1941 (detailed -> abridged): from 1941 the war deaths
# and executions have no rubric of their own and fall in "other violent or
# accidental deaths" (4), which then also holds the violent deaths of unknown
# nature; homicide (2) is homicide only. Groups 7-8, 14 and 16 are mapped
# loosely in the abridged list (see the _notes.md of the data).
#
# 1. excess by cause. Expected deaths of each sex = the log-linear trend of
#    all-cause deaths of that sex in 1926-1935 (as in 80), split into causes
#    with the cause shares of that sex in 1933 + 1935 (1934 left out: the
#    October revolution). The expected causes then add up to the expected
#    total, so the excess by cause adds up to the total excess. With only two
#    pre-war years by cause a smooth trend per cause (P-spline) cannot be
#    estimated: the shares are held at their pre-war level.
#
# 2. male excess inside each cause. With rho_c the sex ratio (men / women) of
#    cause c in 1933 + 1935, the men that cause c has above its own pre-war
#    ratio are
#        K_c = M_c - rho_c F_c
#    The all-cause male excess of 80 and 91 (K = M - rho F, rho the all-cause
#    pre-war ratio) splits exactly into
#        K = K_violent + sum_c K_c + composition,
#        composition = sum_c (rho_c - rho) F_c
#    K_violent = M_2 - rho F_2 is the registered violence. The composition
#    term is the male excess that comes only from deaths moving towards
#    causes in which men always weigh more (or less) than on average: it is
#    not violence. A K_c well above zero in a non-violent cause is violence
#    registered under that cause, or a non-violent death that hit men more
#    than women (prisoners, hunger, typhus in prisons): the method cannot
#    tell these apart, but it says in which causes they were registered.
#    K_violent and the composition term are measured against their pre-war
#    level (they cancel in the pre-war years). Everything is converted to
#    violent deaths with the denominator of the estimator,
#        H = K / (pi - rho (1 - pi)),  pi = 0.95
#    (one denominator for every cause, so the parts add up to H).
#    rho_c of a cause with fewer than 100 pre-war deaths of each sex
#    (typhus) is the all-cause rho.
#
# input    data_input/reference/spain_ine_deaths_province_cause_groups_sex_1933-1946.csv
#          data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv
# output   output/tables/intl_spain_cause_excess.csv
#          output/tables/intl_spain_cause_male_excess.csv
#          output/tables/intl_spain_cause_male_excess_provinces.csv
#          figures/09_international/spain_cause_excess.png
#          figures/09_international/spain_cause_male_excess.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); gc(); source("code/00_setup.R")
options(width = 220)
pi_m <- 0.95
base_yrs <- c(1933, 1935)

lab <- c(`2` = "Violencia registrada (homicidio, guerra, ejecución)", `3` = "Suicidio",
         `4` = "Accidentes y otras muertes violentas", `6` = "Mal definidas y muerte repentina",
         `7` = "Enfermedades del corazón", `8` = "Otras del aparato circulatorio",
         `9` = "Tuberculosis respiratoria", `10` = "Otras tuberculosis", `11` = "Tifus exantemático",
         `12` = "Fiebre tifoidea y paratifoidea", `13` = "Gripe", `14` = "Neumonía y bronquitis",
         `15` = "Diarrea y enteritis", `16` = "Carencias nutricionales y avitaminosis", `17` = "Senilidad",
         `18` = "Cáncer", `19` = "Otras causas")

ca <- read_csv("data_input/reference/spain_ine_deaths_province_cause_groups_sex_1933-1946.csv", show_col_types = FALSE,
               col_types = cols(province_code = col_character(), item = col_character()))
cat("rows by how they were verified:\n"); print(table(ca$how_verified))
pg <- ca |> mutate(group = ifelse(group == 5, 6, group)) |>
  summarise(deaths = sum(deaths), .by = c(year, province_code, province, sex, group))
tot <- pg |> filter(group == 1) |> select(year, province_code, sex, total = deaths)
oth <- pg |> filter(group > 1) |> summarise(s = sum(deaths), .by = c(year, province_code, sex)) |>
  left_join(tot, by = c("year", "province_code", "sex")) |> mutate(group = 19, deaths = total - s)
cat("'other causes' below zero (province x sex x year):", sum(oth$deaths < 0), "\n")
pg <- bind_rows(pg |> filter(group > 1) |> select(year, province_code, sex, group, deaths),
                oth |> select(year, province_code, sex, group, deaths))
nat <- pg |> summarise(deaths = sum(deaths), .by = c(year, sex, group))

# expected all-cause deaths by sex: log-linear trend 1926-1935
sp <- read_csv("data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv", show_col_types = FALSE,
               col_types = cols(province_code = col_character())) |> filter(!is.na(province_code), sex != "total")
nt <- sp |> summarise(deaths = sum(deaths), .by = c(year, sex))
chk <- nat |> summarise(d = sum(deaths), .by = c(year, sex)) |> left_join(nt, by = c("year", "sex"))
cat("cause file total minus province x sex file (national):", paste(chk$year, chk$sex, chk$d - chk$deaths, collapse = "; "), "\n")
trend <- nt |> filter(year <= 1935) |> group_by(sex) |>
  group_modify(~ { f <- lm(log(deaths) ~ year, data = .x)
                   tibble(year = c(1933:1935, 1939:1946), expected_total = exp(predict(f, tibble(year = c(1933:1935, 1939:1946)))),
                          slope = coef(f)[2]) }) |> ungroup()
cat("pre-war trend of deaths, % a year:", paste(trend |> distinct(sex, slope) |> mutate(s = paste(sex, round(100 * (exp(slope) - 1), 2))) |> pull(s), collapse = ", "), "\n")

shares <- nat |> filter(year %in% base_yrs) |> summarise(d = sum(deaths), .by = c(sex, group)) |>
  mutate(share = d / sum(d), .by = sex)
ex <- nat |> left_join(shares |> select(sex, group, share), by = c("sex", "group")) |>
  left_join(trend |> select(sex, year, expected_total), by = c("sex", "year")) |>
  mutate(expected = share * expected_total, excess = deaths - expected, ratio = deaths / expected,
         cause = factor(lab[as.character(group)], lab))
write_csv(ex |> select(year, sex, group, cause, deaths, expected, excess, ratio), "output/tables/intl_spain_cause_excess.csv")

cat("\n== excess deaths by cause and sex (thousands); expected = pre-war trend of the total x pre-war shares ==\n")
wide <- ex |> filter(year %in% c(1934, 1939:1946)) |> mutate(v = round(excess / 1000, 1), k = paste0(year, substr(sex, 1, 1))) |>
  select(cause, k, v) |> pivot_wider(names_from = k, values_from = v)
print(as.data.frame(wide), row.names = FALSE)
print(as.data.frame(ex |> filter(year %in% c(1934, 1939:1946)) |> summarise(excess_k = round(sum(excess) / 1000, 1), .by = c(year, sex)) |>
                      pivot_wider(names_from = sex, values_from = excess_k)), row.names = FALSE)

# 2. male excess inside each cause ------------------------------------------
male_excess <- function(d, by = character()) {
  w <- d |> pivot_wider(names_from = sex, values_from = deaths, values_fill = 0)
  b <- w |> filter(year %in% base_yrs) |> summarise(m = sum(male), f = sum(female), .by = all_of(c(by, "group")))
  r_all <- b |> summarise(rho = sum(m) / sum(f), .by = all_of(by))
  b <- (if (length(by)) left_join(b, r_all, by = by) else cross_join(b, r_all)) |>
    mutate(rho_c = ifelse(pmin(m, f) < 100 | group == 2, rho, m / f))
  k <- w |> left_join(b |> select(all_of(c(by, "group", "rho", "rho_c"))), by = c(by, "group")) |>
    mutate(K = male - rho_c * female, comp = (rho_c - rho) * female)
  # registered violence and composition, against their pre-war level
  pre <- k |> filter(year %in% base_yrs) |> summarise(K = mean(K), comp = mean(comp), .by = all_of(c(by, "group")))
  k |> left_join(pre |> rename(K0 = K, comp0 = comp), by = c(by, "group")) |>
    mutate(K = ifelse(group == 2, K - K0, K)) |>
    summarise(parts = list(bind_rows(tibble(group = group, K = K), tibble(group = 0, K = sum(comp - comp0)))),
              K_total = sum(male) - rho[1] * sum(female), rho = rho[1], .by = all_of(c(by, "year"))) |>
    unnest(parts) |> mutate(denom = pi_m - rho * (1 - pi_m), H = K / denom, H_total = K_total / denom)
}
lab0 <- c(`0` = "Composición (no es violencia)", lab)
mk <- male_excess(nat) |> mutate(cause = factor(lab0[as.character(group)], lab0))
chk <- mk |> summarise(s = sum(H), H_total = H_total[1], .by = year)
cat("\nparts add up to the all-cause H (max abs difference):", round(max(abs(chk$s - chk$H_total)), 6), "\n")
rho_tab <- nat |> filter(year %in% base_yrs) |> summarise(d = sum(deaths), .by = c(sex, group)) |>
  pivot_wider(names_from = sex, values_from = d) |> mutate(rho_c = male / female, cause = lab[as.character(group)])
cat("pre-war (1933 + 1935) sex ratio by cause:\n"); print(as.data.frame(rho_tab |> mutate(rho_c = round(rho_c, 2)) |> select(cause, male, female, rho_c)), row.names = FALSE)
write_csv(mk |> select(year, group, cause, K, H, H_total), "output/tables/intl_spain_cause_male_excess.csv")

cat("\n== male excess inside each cause, in violent deaths (pi = 0.95), national ==\n")
mw <- mk |> filter(year %in% c(1934, 1939:1946)) |> mutate(v = round(H)) |> select(cause, year, v) |>
  pivot_wider(names_from = year, values_from = v)
print(as.data.frame(bind_rows(mw, mk |> filter(year %in% c(1934, 1939:1946)) |> distinct(year, H_total) |>
  mutate(cause = "TOTAL (estimador, todas las causas)", H_total = round(H_total)) |> pivot_wider(names_from = year, values_from = H_total))), row.names = FALSE)

# provinces: the male excess in the causes where violence can hide, 1939-1946
mp <- male_excess(pg, by = "province_code") |> filter(year %in% 1939:1946)
prov_names <- ca |> distinct(province_code, province)
pp <- mp |> mutate(part = case_when(group == 2 ~ "registered_violence", group == 4 ~ "accidents_other_violent",
                                    group == 6 ~ "ill_defined_sudden", group %in% c(7, 8) ~ "circulatory",
                                    group == 0 ~ "composition", .default = "other_causes")) |>
  summarise(H = sum(H), .by = c(province_code, year, part, H_total)) |>
  pivot_wider(names_from = part, values_from = H) |> left_join(prov_names, by = "province_code") |>
  relocate(province, .after = province_code)
write_csv(pp, "output/tables/intl_spain_cause_male_excess_provinces.csv")
cat("\n== provinces, 1939-1946 summed: male excess by where it was registered (violent-equivalent deaths) ==\n")
print(as.data.frame(pp |> summarise(across(c(H_total, registered_violence, accidents_other_violent, ill_defined_sudden, circulatory, other_causes, composition), sum),
                                    .by = c(province_code, province)) |>
                      arrange(-H_total) |> mutate(across(where(is.numeric), round)) |> head(15)), row.names = FALSE)

# figures ---------------------------------------------------------------------
yrs <- c(1934, 1939:1946)
f1 <- ex |> filter(year %in% yrs) |> mutate(sex = factor(ifelse(sex == "male", "Hombres", "Mujeres"), c("Hombres", "Mujeres")),
                                            cause = fct_rev(cause))
p1 <- ggplot(f1, aes(excess / 1000, cause, fill = sex)) +
  geom_col(position = position_dodge(width = 0.75), width = 0.7) +
  geom_vline(xintercept = 0, colour = "grey50") +
  facet_wrap(~year, nrow = 1) +
  scale_fill_manual(values = c(Hombres = "#2a78d6", Mujeres = "#e07b39"), name = NULL) +
  labs(title = "España: exceso de muertes por grupo de causa y sexo",
       subtitle = paste0("Muertes registradas menos esperadas. Esperadas: tendencia 1926-1935 del total de cada sexo, repartida con la composición por causa de 1933 y 1935.\n",
                         "Desde 1941 la lista abreviada no tiene rubros de guerra ni ejecuciones: esas muertes caen en «Accidentes y otras muertes violentas»."),
       x = "miles de muertes", y = NULL) +
  theme_minimal(base_size = 10) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"),
        strip.text = element_text(face = "bold"))
ggsave("figures/09_international/spain_cause_excess.png", p1, w = 20, h = 7.5, bg = "white", dpi = 160)

bl <- c("Violencia registrada", "Accidentes y otras muertes violentas", "Mal definidas y muerte repentina",
        "Corazón y circulatorio", "Respiratorias (tuberculosis, neumonía, gripe)", "Tifus y fiebre tifoidea",
        "Diarrea y carencias nutricionales", "Otras causas, senilidad, cáncer, suicidio", "Composición (no es violencia)")
f2 <- mk |> filter(year %in% yrs) |>
  mutate(block = case_when(group == 2 ~ bl[1], group == 4 ~ bl[2], group == 6 ~ bl[3], group %in% c(7, 8) ~ bl[4],
                           group %in% c(9, 10, 13, 14) ~ bl[5], group %in% c(11, 12) ~ bl[6], group %in% c(15, 16) ~ bl[7],
                           group == 0 ~ bl[9], .default = bl[8])) |>
  summarise(H = sum(H), H_total = H_total[1], .by = c(year, block)) |> mutate(block = factor(block, rev(bl)))
cols <- setNames(c("#7f1d1d", "#c0392b", "#f2a541", "#8e6bbf", "#2a78d6", "#2e9e6b", "#a3c45a", "#b0b0b0", "#e6e6e6"), bl)
p2 <- ggplot(f2, aes(factor(year), H / 1000, fill = block)) +
  geom_col(width = 0.65, colour = "white", linewidth = 0.2) +
  geom_point(data = distinct(f2, year, H_total), aes(factor(year), H_total / 1000), inherit.aes = FALSE, shape = 23, size = 3.2, fill = "black") +
  geom_hline(yintercept = 0, colour = "grey40") +
  scale_fill_manual(values = cols, breaks = bl, name = NULL) +
  labs(title = "España: dónde se registró el exceso de muertes de hombres",
       subtitle = paste0("Hombres por encima de la razón de sexos de 1933 y 1935 de cada causa, en muertes violentas equivalentes (π = 0,95).\n",
                         "Rombos: el estimador con todas las causas juntas; las barras lo reparten exactamente entre causas.\n",
                         "«Composición»: exceso que solo viene de que crecieron causas donde siempre mueren más hombres; no es violencia."),
       x = NULL, y = "miles") +
  theme_minimal(base_size = 10) +
  theme(legend.position = "right", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"))
ggsave("figures/09_international/spain_cause_male_excess.png", p2, w = 12, h = 6.5, bg = "white", dpi = 160)
cat("\nfigures written\n")
