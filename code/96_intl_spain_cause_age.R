# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 96. Spain 1936-1946: the excess deaths of each cause by age and sex, to
#     tell hidden violence from hunger inside the non-violent causes
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 93 found that in 1941 most of the male excess was registered outside the
# violent causes (heart and circulatory 11.9k, "other" 11.0k, accidents and
# other violent 11.4k). Hidden violence (executions and prison deaths written
# as natural deaths) and hunger leave different marks by age and sex:
#   - violence: men of 20-49, women hardly touched;
#   - hunger, typhus: children and the old first, and women too (fewer than
#     men, but clearly above expected).
# Here the national table of deaths by cause, sex and age group of the INE
# volumes (code/94, Spain session: 1933, 1935-1946; 1934 not transcribed) gives both marks.
#
# causes. Groups that mean the same in the lists of 1933-1940 (43 causes) and
# 1941- (44 causes):
#   violent (homicide + other violent and accidental; holds war deaths and
#   executions in every year of this table), suicide, ill-defined (with sudden
#   death), heart and circulatory (heart, cerebral vascular, other
#   circulatory), respiratory (bronchitis, pneumonia, other respiratory,
#   influenza), tuberculosis, typhus and typhoid, diarrhoea and enteritis,
#   "general diseases" (1933-40 "otras enfermedades generales y
#   envenenamientos cronicos", 1941- "avitaminosis y otras generales": the
#   rubric of pellagra and hunger oedema), nephritis, senility, cancer, and
#   other (the rest).
# ages. <1 and 1-4 (months and single years summed), 5-14, 15-24, 25-34,
#   35-44, 45-54, 55-59, 60+ (1933 prints 60+ only), unknown.
#
# 1. excess by cause, age and sex. Expected = deaths of that cause, age and
#    sex in 1933 + 1935 (mean), times the pre-war trend of all-cause deaths of
#    that sex (log-linear 1926-1935, as in 80 and 93). Ages and causes are
#    held at their pre-war mix: with two pre-war years nothing finer can be
#    estimated.
# 2. male excess by cause and age. With rho_ca the pre-war (1933 + 1935) sex
#    ratio of cause c at age a, and rho_a the all-cause ratio at age a,
#        K_a = M_a - rho_a F_a = sum_c (M_ca - rho_ca F_ca) + sum_c (rho_ca - rho_a) F_ca
#    every term measured against its pre-war mean, and converted to violent
#    deaths with the denominator of the estimator at that age,
#        H = K / (pi - rho_a (1 - pi)),  pi = 0.95.
#    rho_ca of a cell with fewer than 100 pre-war deaths of either sex is the
#    all-cause rho_a; so is the rho of registered violence, as in 93 (women
#    killed then count against it, not in the composition term). Summed over ages this is an age-standardised version of
#    the estimator (each age against its own pre-war ratio), not the same
#    number as the all-ages H of 80 and 93.
#
# input    data_input/reference/spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv
#          data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv
# output   output/tables/intl_spain_cause_age_excess.csv
#          output/tables/intl_spain_cause_age_male_excess.csv
#          figures/09_international/spain_cause_age_excess.png
#          figures/09_international/spain_cause_age_male_excess.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); gc(); source("code/00_setup.R")
options(width = 220)
pi_m <- 0.95
base_yrs <- c(1933, 1935)
yrs <- 1936:1946

cl <- c("Violencia registrada (homicidio, guerra, ejecución, accidentes)", "Suicidio", "Mal definidas y muerte repentina",
        "Corazón y circulatorio", "Respiratorias y gripe", "Tuberculosis", "Tifus y fiebre tifoidea",
        "Diarrea y enteritis", "Enfermedades generales y avitaminosis", "Nefritis", "Senilidad", "Cáncer", "Otras causas")
al <- c("0-4", "5-14", "15-24", "25-34", "35-44", "45-54", "55-59", "60+", "desconocida")

d <- read_csv("data_input/reference/spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv", show_col_types = FALSE,
              col_types = cols(cause_no = col_character())) |>
  filter(sex %in% c("male", "female"), age_group != "total", cause_no != "total")
old <- d$year <= 1940
n <- suppressWarnings(as.integer(d$cause_no))
d <- d |> mutate(cause = case_when(
  group %in% c(2, 4) ~ cl[1], group == 3 ~ cl[2], group == 6 ~ cl[3], group %in% c(7, 8) ~ cl[4],
  group %in% c(13, 14) ~ cl[5], old & n == 28 ~ cl[5], !old & n == 28 ~ cl[5],
  group %in% c(9, 10) ~ cl[6], group %in% c(11, 12) ~ cl[7], group == 15 ~ cl[8],
  n == 20 ~ cl[9], n == 33 ~ cl[10], group == 17 ~ cl[11], group == 18 ~ cl[12], .default = cl[13]),
  age = case_when(age_group %in% c("<1", "<1m", "1-2m", "3-5m", "6-11m", "1-4", "1", "2", "3", "4") ~ "0-4",
                  age_group %in% c("5-9", "10-14") ~ "5-14", age_group %in% c("15-19", "20-24") ~ "15-24",
                  age_group %in% c("25-29", "30-34") ~ "25-34", age_group %in% c("35-39", "40-44") ~ "35-44",
                  age_group %in% c("45-49", "50-54") ~ "45-54", age_group == "55-59" ~ "55-59",
                  age_group %in% c("60+", "60-64", "65-69", "70+") ~ "60+", age_group == "unknown" ~ "desconocida"))
stopifnot(!anyNA(d$age))
cat("labels mapped to the general-diseases and nephritis rubrics:\n")
print(distinct(d |> filter(cause %in% cl[9:10]), year <= 1940, cause_no, cause_label), n = 10)
x <- d |> summarise(deaths = sum(deaths), .by = c(year, sex, cause, age))

# national all-cause deaths by sex: check and pre-war trend
sp <- read_csv("data_input/reference/spain_ine_deaths_province_sex_1926-1946.csv", show_col_types = FALSE,
               col_types = cols(province_code = col_character())) |> filter(!is.na(province_code), sex != "total")
nt <- sp |> summarise(deaths = sum(deaths), .by = c(year, sex))
chk <- x |> summarise(d = sum(deaths), .by = c(year, sex)) |> left_join(nt, by = c("year", "sex"))
cat("cells (causes x ages) minus the province file, by year and sex:", paste(chk$year, chk$sex, chk$d - chk$deaths, collapse = "; "), "\n")
trend <- nt |> filter(year <= 1935) |> group_by(sex) |>
  group_modify(~ { f <- lm(log(deaths) ~ year, data = .x)
                   tibble(year = c(base_yrs, yrs), tr = exp(predict(f, tibble(year = c(base_yrs, yrs))))) }) |> ungroup() |>
  mutate(factor = tr / mean(tr[year %in% base_yrs]), .by = sex)

# 1. excess by cause, age and sex -------------------------------------------
pre <- x |> filter(year %in% base_yrs) |> summarise(pre = mean(deaths), .by = c(sex, cause, age))
ex <- x |> filter(year %in% yrs) |>
  left_join(pre, by = c("sex", "cause", "age")) |> mutate(pre = replace_na(pre, 0)) |>
  left_join(trend |> select(sex, year, factor), by = c("sex", "year")) |>
  mutate(expected = pre * factor, excess = deaths - expected,
         cause = factor(cause, cl), age = factor(age, al))
write_csv(ex |> select(year, sex, cause, age, deaths, expected, excess), "output/tables/intl_spain_cause_age_excess.csv")
cat("\n== excess deaths by age and sex, all causes (thousands) ==\n")
print(as.data.frame(ex |> summarise(v = round(sum(excess) / 1000, 1), .by = c(year, sex, age)) |> arrange(age) |>
                      mutate(k = paste0(year, substr(sex, 1, 1))) |> select(age, k, v) |> pivot_wider(names_from = k, values_from = v)), row.names = FALSE)

# 2. male excess by cause and age -------------------------------------------
w <- x |> pivot_wider(names_from = sex, values_from = deaths, values_fill = 0)
b <- w |> filter(year %in% base_yrs) |> summarise(m = sum(male), f = sum(female), .by = c(age, cause)) |>
  mutate(rho_a = sum(m) / sum(f), .by = age) |>
  mutate(rho_ca = ifelse(pmin(m, f) < 100 | cause == cl[1], rho_a, m / f))
k <- w |> left_join(b |> select(age, cause, rho_a, rho_ca), by = c("age", "cause")) |>
  mutate(rho_a = ave(rho_a, age, FUN = function(v) v[!is.na(v)][1]), rho_ca = coalesce(rho_ca, rho_a),
         K = male - rho_ca * female, comp = (rho_ca - rho_a) * female)
k0 <- k |> filter(year %in% base_yrs) |> summarise(K0 = mean(K), comp0 = mean(comp), .by = c(age, cause))
mk <- k |> filter(year %in% yrs) |> left_join(k0, by = c("age", "cause")) |>
  mutate(K = K - coalesce(K0, 0), comp = comp - coalesce(comp0, 0), denom = pi_m - rho_a * (1 - pi_m))
mk <- bind_rows(mk |> transmute(year, age, cause, H = K / denom),
                mk |> summarise(H = sum(comp / denom), .by = c(year, age)) |> mutate(cause = "Composición (no es violencia)")) |>
  mutate(cause = factor(cause, c(cl, "Composición (no es violencia)")), age = factor(age, al))
# check: parts add up to the all-cause estimator at each age
kt <- w |> summarise(m = sum(male), f = sum(female), .by = c(year, age)) |>
  left_join(b |> distinct(age, rho_a), by = "age") |> mutate(Ht = (m - rho_a * f) / (pi_m - rho_a * (1 - pi_m)))
kt0 <- kt |> filter(year %in% base_yrs) |> summarise(H0 = mean(Ht), .by = age)
ck <- mk |> summarise(s = sum(H), .by = c(year, age)) |> mutate(age = as.character(age)) |>
  left_join(kt |> left_join(kt0, by = "age") |> mutate(Ht = Ht - H0) |> select(year, age, Ht), by = c("year", "age"))
cat("\nparts add up to the all-cause estimator at each age (max abs difference):", round(max(abs(ck$s - ck$Ht)), 6), "\n")
write_csv(mk, "output/tables/intl_spain_cause_age_male_excess.csv")

cat("\n== male excess (violent-equivalent deaths) by age, all causes; the all-ages H of 93 for comparison ==\n")
print(as.data.frame(mk |> summarise(H = round(sum(H)), .by = c(year, age)) |> arrange(age) |> pivot_wider(names_from = year, values_from = H) |>
                      bind_rows(mk |> summarise(H = round(sum(H)), .by = year) |> mutate(age = "TOTAL") |> pivot_wider(names_from = year, values_from = H))),
      row.names = FALSE)

cat("\n== male excess by cause and broad age (violent-equivalent deaths) ==\n")
broad <- function(a) case_when(a %in% c("0-4", "5-14") ~ "0-14", a %in% c("15-24", "25-34", "35-44", "45-54") ~ "15-54",
                               a %in% c("55-59", "60+") ~ "55+", .default = "desc.")
mb <- mk |> mutate(b = broad(as.character(age))) |> summarise(H = sum(H), .by = c(year, cause, b))
print(as.data.frame(mb |> mutate(k = paste0(year, ":", b), H = round(H)) |> select(cause, k, H) |>
                      filter(!grepl("desc", k)) |> pivot_wider(names_from = k, values_from = H)), row.names = FALSE)

cat("\n== women: excess deaths by cause and broad age (thousands) - hunger shows here too, violence hardly ==\n")
print(as.data.frame(ex |> filter(sex == "female") |> mutate(b = broad(as.character(age))) |>
                      summarise(v = round(sum(excess) / 1000, 1), .by = c(year, cause, b)) |> filter(b != "desc.") |>
                      mutate(k = paste0(year, ":", b)) |> select(cause, k, v) |> pivot_wider(names_from = k, values_from = v)), row.names = FALSE)
cat("\n== men: excess deaths by cause and broad age (thousands) ==\n")
print(as.data.frame(ex |> filter(sex == "male") |> mutate(b = broad(as.character(age))) |>
                      summarise(v = round(sum(excess) / 1000, 1), .by = c(year, cause, b)) |> filter(b != "desc.") |>
                      mutate(k = paste0(year, ":", b)) |> select(cause, k, v) |> pivot_wider(names_from = k, values_from = v)), row.names = FALSE)

# figures ---------------------------------------------------------------------
f1 <- ex |> filter(age != "desconocida", year %in% c(1937, 1939:1943, 1946)) |> mutate(sex = factor(ifelse(sex == "male", "Hombres", "Mujeres"), c("Hombres", "Mujeres")))
p1 <- ggplot(f1, aes(age, excess / 1000, fill = sex)) +
  geom_col(position = position_dodge(width = 0.8), width = 0.75) +
  geom_hline(yintercept = 0, colour = "grey50") +
  facet_grid(cause ~ year, scales = "free_y", labeller = labeller(cause = label_wrap_gen(22))) +
  scale_fill_manual(values = c(Hombres = "#2a78d6", Mujeres = "#e07b39"), name = NULL) +
  labs(title = "España: exceso de muertes por causa, edad y sexo, 1937, 1939-1943 y 1946",
       subtitle = paste0("Muertes registradas menos esperadas. Esperadas: muertes de 1933 y 1935 de cada causa, edad y sexo, por la tendencia 1926-1935 del total de cada sexo.\n",
                         "La violencia deja exceso en hombres de 15 a 54 años; el hambre y las epidemias, en niños y viejos de ambos sexos. Escala vertical libre por causa."),
       x = "edad", y = "miles de muertes") +
  theme_minimal(base_size = 9) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"),
        strip.text.y = element_text(angle = 0, hjust = 0), strip.text.x = element_text(face = "bold"),
        axis.text.x = element_text(angle = 90, vjust = 0.5, hjust = 1, size = 7))
ggsave("figures/09_international/spain_cause_age_excess.png", p1, w = 18, h = 17, bg = "white", dpi = 150)

bl <- c("Violencia registrada (homicidio, guerra, ejecución, accidentes)", "Mal definidas y muerte repentina", "Corazón y circulatorio",
        "Respiratorias y gripe", "Tuberculosis", "Tifus y fiebre tifoidea", "Enfermedades generales y avitaminosis",
        "Otras causas, diarrea, nefritis, senilidad, cáncer, suicidio", "Composición (no es violencia)")
f2 <- mk |> filter(age != "desconocida") |>
  mutate(block = ifelse(as.character(cause) %in% bl, as.character(cause), bl[8])) |>
  summarise(H = sum(H), .by = c(year, age, block)) |> mutate(block = factor(block, rev(bl)))
tot2 <- f2 |> summarise(H = sum(H), .by = c(year, age))
cols <- setNames(c("#7f1d1d", "#f2a541", "#8e6bbf", "#2a78d6", "#5fa8d3", "#2e9e6b", "#a3c45a", "#b0b0b0", "#e6e6e6"), bl)
p2 <- ggplot(f2, aes(age, H / 1000, fill = block)) +
  geom_col(width = 0.7, colour = "white", linewidth = 0.2) +
  geom_point(data = tot2, aes(age, H / 1000), inherit.aes = FALSE, shape = 23, size = 2.4, fill = "black") +
  geom_hline(yintercept = 0, colour = "grey40") +
  facet_wrap(~year, nrow = 2) +
  scale_fill_manual(values = cols, breaks = bl, name = NULL, labels = label_wrap_gen(40)) +
  labs(title = "España: el exceso de muertes de hombres por edad y por la causa en que se registró",
       subtitle = paste0("Hombres por encima de la razón de sexos de 1933 y 1935 de cada causa y edad, en muertes violentas equivalentes (π = 0,95). Rombos: todas las causas.\n",
                         "Violencia oculta: exceso de hombres de 15 a 54 años en causas no violentas. Hambre: exceso en mayores, con las mujeres también por encima de lo esperado."),
       x = "edad", y = "miles") +
  theme_minimal(base_size = 10) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"),
        strip.text = element_text(face = "bold"), axis.text.x = element_text(angle = 90, vjust = 0.5, hjust = 1)) +
  guides(fill = guide_legend(ncol = 3))
ggsave("figures/09_international/spain_cause_age_male_excess.png", p2, w = 17, h = 11, bg = "white", dpi = 160)
cat("\nfigures written\n")
