# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 113. Spain 1936-1961: war deaths registered late, and what they imply for the
#      violence of the war and of the postwar years (report, section 4.4)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# L(t) = deaths of the war (1936-1939) registered in year t > 1939.
#
# 1. War deaths and executions by year of registration, both sexes:
#    1936-1940 detailed list by province (83); 1941-1950 detailed national list
#    (104, 105); 1951-1961 WHO, where executions are inside homicide (112).
#    "war" is war wounds (rubric 196) in 1936-1940 and soldiers + civilians
#    killed in war (196 + 197) from 1941. In 1936-1940 rubric 197 is "execution
#    of civilians by the belligerent armies"; it is counted as execution, as in
#    the report. Taking it as war would raise the 1940 floor by 2,147.
#
# 2. Does war + execution explain the male excess in "accidents and other
#    violent deaths" of 1941-1946 (93)? Both in men, not rescaled.
#
# 3. Bounds. Registered as violent in 1940-1946 = V (the figure of the report:
#    97 for 1940-1942, 87 for 1943-1946); hidden = violence of 1940-1942 under
#    disease (118; the figure of 97 until 28 Dec 2026) and of 1943-1946 (134).
#      L low   = deaths registered as war after 1939
#      L high  = V - judicial executions of 1940-1946 + war after 1946
#      ceiling = V + war after 1946 (no violence at all after the war)
#    war = violence 1936-39 without hunger (132) + L;  postwar = V + hidden - L(1940-46)
#    Low and high are bounds under these rules, not a confidence interval; the
#    error of the violence of 1936-39 is added to them (war_lo90 ... war_blind). The
#    rest of the male excess of 1943-1946 is not violence: see 134 and section 6.11.
#
# 4. Deaths in prisons by year (104, 105), and the male excess by cause of the
#    provinces above Salas (table XXIII, 102).
#
# output   output/tables/intl_spain_late_registration.csv
#          output/tables/intl_spain_late_registration_check.csv
#          output/tables/intl_spain_late_registration_bounds.csv
#          output/tables/intl_spain_provinces_above_salas_causes.csv
#          figures/09_international/spain_late_registration.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
suppressMessages(library(tidyverse))
ref <- function(f, ...) read_csv(paste0("data_input/reference/", f), show_col_types = FALSE, ...)
tab <- function(f) read_csv(paste0("output/tables/", f), show_col_types = FALSE)

# 1. by year of registration ---------------------------------------------------
a <- ref("spain_ine_deaths_province_cause_sex_1933-1942.csv", col_types = cols(item = "c")) |>
  filter(province == "TOTALES", year %in% 1936:1940, item %in% c(173:175, 196:198)) |>
  mutate(group = case_when(item == "196" ~ "war", item == "197" ~ "execution_civilians", item == "198" ~ "execution", TRUE ~ "homicide")) |>
  select(year, sex, group, deaths)
b <- map(c("1941-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_violent_causes_detailed_national_", y, ".csv"), col_types = cols(cause_no = "c"))) |>
  list_rbind() |> filter(sex != "both", group %in% c("war", "execution", "homicide")) |> select(year, sex, group, deaths)
w <- ref("spain_who_deaths_violent_causes_sex_age_national_1951-1979.csv") |>
  filter(age_group == "total", group == "war", year <= 1961) |> select(year, sex, group, deaths)
prison <- map(c("1933-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_prison_province_", y, ".csv"))) |>
  list_rbind() |> filter(province_code == "00", sex == "both") |> select(year, prison = deaths)
long <- bind_rows(a, b, w) |> summarise(deaths = sum(deaths), .by = c(year, sex, group))
stopifnot(all(1936:1961 %in% long$year))
late <- long |> summarise(deaths = sum(deaths), .by = c(year, group)) |>
  pivot_wider(names_from = group, values_from = deaths) |> left_join(prison, by = "year") |> arrange(year)
write_csv(late, "output/tables/intl_spain_late_registration.csv")
print(as.data.frame(late))

# 2. against the male excess of 93 ---------------------------------------------
chk <- long |> filter(year %in% 1941:1946, sex == "male", group %in% c("war", "execution")) |>
  pivot_wider(names_from = group, values_from = deaths) |>
  left_join(tab("intl_spain_cause_male_excess.csv") |> filter(group == 4) |> select(year, excess_men = K), by = "year") |>
  mutate(share = (war + execution) / excess_men) |> select(-sex)
write_csv(chk, "output/tables/intl_spain_late_registration_check.csv")
print(as.data.frame(chk)); cat("1941-46:", round(sum(chk$war + chk$execution)), "of", round(sum(chk$excess_men)), "=", round(100 * sum(chk$war + chk$execution) / sum(chk$excess_men)), "%\n")

# 3. bounds --------------------------------------------------------------------
ss <- tab("intl_spain_state_space_national.csv"); hv <- tab("intl_spain_hunger_violence_1940_1942.csv") |> filter(ages == "joint 15-44 + 45-59")
hv$hidden <- tab("intl_spain_violence_1940_1942_ratio.csv") |> filter(R_from == "1939-1940", set == "C", provinces == "Todas", factor == "common") |> pull(hidden)   # R of 118, not that of 97
H <- tab("intl_spain_violence_1936_1939.csv") |> filter(R_from == "1937-1939", set == "C", factor == "common", men_1936 == "as the women")   # hunger taken out (132); H_direct of 87 until 29 Dec 2026
stopifnot(nrow(H) == 1); H90 <- c(H$lo, H$hi); H <- H$violence
V <- hv$V_reg + ss$registered[ss$period == "1943-1946"]
v43 <- tab("intl_spain_violence_1943_1946.csv") |> filter(reference == "line"); stopifnot(nrow(v43) == 2)   # hidden violence of 1943-1946 (134): point, and top of its range
h43 <- v43$hidden[!v43$with_1946]; h43_hi <- v43$hidden_hi[v43$with_1946]
s <- function(g, y) sum(late[[g]][late$year %in% y], na.rm = TRUE)
L46 <- c(low = s("war", 1940:1946), high = V - s("execution", 1940:1946), ceiling = V)
after <- s("war", 1947:1961)
bounds <- tibble(bound = names(L46), L_1940_1946 = L46, L_after_1946 = after, L = L46 + after, war = H + L, postwar = V + hv$hidden + h43 - L46,
                 salas_late = 266900 - ss$registered[ss$period == "1936-1939"]) |> mutate(salas_not_found = salas_late - L)
# the error of the violence of 1936-1939 on top of the two rules: 90 % interval of 132, and the reasonable range of the report
# (what was registered as violent; the 25 % error of the blind test, 82). The ends of both add up, so it is an envelope, not an interval.
reg36 <- ss$registered[ss$period == "1936-1939"]; blind <- 0.25
bounds <- bounds |> mutate(war_lo90 = H90[1] + L, war_hi90 = H90[2] + L, war_floor = reg36 + L, war_blind = H * (1 + blind) + L)
# the same for the postwar years, with the interval of 118 and its other values of R
v42 <- tab("intl_spain_violence_1940_1942_ratio.csv"); m42 <- v42 |> filter(R_from == "1939-1940", set == "C", provinces == "Todas", factor == "common"); stopifnot(nrow(m42) == 1)
bounds <- bounds |> mutate(postwar_lo90 = postwar - h43 + m42$lo - m42$violence, postwar_hi90 = postwar - h43 + h43_hi + m42$hi - m42$violence,
                           postwar_low_R = postwar - h43 - m42$hidden, postwar_high_R = postwar - h43 + h43_hi + max(v42$violence) - m42$violence)
write_csv(bounds, "output/tables/intl_spain_late_registration_bounds.csv")
with(bounds, cat("war, from the low to the high rule:", round(war[1]), "-", round(war[2]), "| with the 90 % interval:", round(war_lo90[1]), "-", round(war_hi90[2]),
                 "| with the reasonable range:", round(war_floor[1]), "-", round(war_blind[2]), "\npostwar:", round(postwar[2]), "-", round(postwar[1]), "| 90 %:", round(postwar_lo90[2]), "-", round(postwar_hi90[1]),
                 "| other R:", round(postwar_low_R[2]), "-", round(postwar_high_R[1]), "\n"))
cat("H", round(H), " V", round(V), " hidden", round(hv$hidden), "\n"); print(as.data.frame(bounds |> mutate(across(where(is.numeric), round))))

# 4. provinces above Salas: male excess 1936-1939 by cause ----------------------
# men above the 1933-1935 sex ratio of the cause in the province, shrunk to the
# national ratio with 20 deaths; violent causes: men above the 1933-1935 mean
p <- ref("spain_ine_deaths_province_sex_age_cause_1933-1940.csv", col_types = cols(note = "c", printed = "c")) |> filter(age_group == "total", sex != "both")
w2 <- function(d) d |> pivot_wider(names_from = sex, values_from = n)
base <- p |> filter(year <= 1935) |> summarise(n = sum(deaths), .by = c(province, cause, sex)) |> w2() |> rename(m0 = male, f0 = female)
nat <- p |> filter(year <= 1935, province_code == "00") |> summarise(n = sum(deaths), .by = c(cause, sex)) |> w2() |> transmute(cause, rn = male / pmax(female, 1))
prov <- p |> filter(year %in% 1936:1939, province %in% c("Albacete", "Cuenca", "Cáceres", "Lugo")) |>
  summarise(n = sum(deaths), .by = c(province, cause, sex)) |> w2() |> left_join(base, by = c("province", "cause")) |> left_join(nat, by = "cause") |>
  mutate(K = if_else(cause %in% 41:42, male - m0 * 4 / 3, male - (m0 + 20 * rn) / (f0 + 20) * female),
         group = case_when(cause %in% 41:42 ~ "violent", cause == 43 ~ "ill-defined", TRUE ~ "other causes")) |>
  summarise(excess_men = sum(K), .by = c(province, group)) |> mutate(share = excess_men / sum(excess_men), .by = province)
stopifnot(n_distinct(prov$province) == 4)
write_csv(prov, "output/tables/intl_spain_provinces_above_salas_causes.csv"); print(as.data.frame(prov))

# figure -------------------------------------------------------------------------
fd <- long |> filter(year >= 1940, group != "homicide") |> summarise(deaths = sum(deaths), .by = c(year, group)) |>
  mutate(group = factor(group, c("execution", "execution_civilians", "war"), c("Ejecuciones judiciales", "Ejecución de civiles por los ejércitos (solo 1940)", "Muertes de guerra")))
g <- ggplot(fd, aes(year, deaths, fill = group)) + geom_col(width = 0.75) +
  annotate("text", x = 1951.5, y = 1700, label = "1951–52:\ncaída sin explicar", size = 3, colour = "grey35", lineheight = 0.95) +
  scale_fill_manual(values = c("Muertes de guerra" = "#2a78d6", "Ejecuciones judiciales" = "#e07b39", "Ejecución de civiles por los ejércitos (solo 1940)" = "#f0b98e"), name = NULL) +
  scale_x_continuous(breaks = seq(1940, 1961, 3)) + scale_y_continuous(labels = \(x) format(x, big.mark = ".", decimal.mark = ",", trim = TRUE)) +
  labs(title = "Muertes de guerra y ejecuciones inscritas después de la guerra", x = "Año de registro", y = "Muertes inscritas",
       caption = "INE, Movimiento natural de la población (1940–1950); OMS (1951–1961). Desde 1951 las ejecuciones no se separan del homicidio.") +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"))
ggsave("figures/09_international/spain_late_registration.png", g, w = 10, h = 5.2, bg = "white", dpi = 160)
