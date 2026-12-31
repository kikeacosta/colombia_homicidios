# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 141. Spain 1940-1946: how many of the homicides and executions registered after
#      the war were deaths of the war (report, section 4.8)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 113 leaves the violence registered in 1940-1946 (V, 78,800) between two rules:
# only what was registered as war (35,000), or everything but the judicial
# executions (64,800). Here V is split by rubric and each part is judged alone.
#
# 1. V by rubric. The rest (V less the four rubrics) is ordinary homicide and the rise
#    of the accidents; only the rubrics without a defined cause could hide the war.
# 2. Killings of civilians "by the belligerent armies" (rubric 197), 1940: war, as 113
#    counts the same rubric from 1941, but not in Guadalajara and Toledo: 973 in 1940 with
#    9 judicial executions, where hundreds were executed after the war. They look like
#    postwar executions under another name. So do the 447 deaths "of unknown nature" of Jaen.
# 3. Homicide above its ordinary level (1933-1935). Whose deaths are they?
#    a. Where: provinces always in the Nationalist zone, split, or Republican until 1938-39.
#    b. Against the counts by name of the Republican repression: does the sum of
#       1936-46 fit them better than that of 1936-39?
#    c. Women: their share in the late homicides against that of 1936-39 and that of
#       the judicial executions. A mixture gives the share that is of the war.
#    d. Age: the late homicides against those of 1936-39.
#    e. By province: late homicides on the Republican repression and on the postwar executions.
# 4. Judicial executions. In the provinces Republican until 1938-39 they are set against
#    the counts by name of the Francoist repression, almost all after the war there: if
#    the registry has fewer, it holds no room for executions of the war. In the other
#    provinces nothing tells them apart: from none to all of them.
# 5. L and the violence of the war and of the postwar, with 113 for the rest.
#    central = the mean of c and d for the homicides, and half-way for what cannot be told apart.
#    Low and high are extremes of rules, not an interval.
#
# input  data_input/reference: spain_ine_deaths_province_cause_sex_1933-1942.csv,
#        spain_ine_deaths_province_cause44_sex_*.csv, spain_ine_deaths_violent_causes_detailed_national_*.csv,
#        spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv, spain_literature_deaths_province.csv
#        output/tables: intl_spain_late_registration_bounds.csv (113), intl_spain_late_registration_salas_executions.csv (139)
# output output/tables/intl_spain_late_homicides.csv, _rubrics.csv, _provinces.csv, _tests.csv
#        figures/09_international/spain_late_homicides.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse)); options(width = 200, dplyr.summarise.inform = FALSE); set.seed(141)
ref <- function(f) read_csv(paste0("data_input/reference/", f), show_col_types = FALSE, col_types = cols(.default = "c")) |> mutate(across(any_of(c("year", "deaths", "value")), as.numeric))
tab <- function(f) read_csv(paste0("output/tables/intl_spain_", f, ".csv"), show_col_types = FALSE)
late <- 1940:1946; war <- 1936:1939; pre <- 1933:1935

p40 <- ref("spain_ine_deaths_province_cause_sex_1933-1942.csv") |> filter(year <= 1940)
nat40 <- p40 |> filter(province == "TOTALES")
det <- map(c("1941-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_violent_causes_detailed_national_", y, ".csv"))) |> list_rbind() |> filter(sex != "both")
c44 <- map(c("1941-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_province_cause44_sex_", y, ".csv"))) |> list_rbind() |> filter(cause_no == "41")
nat <- bind_rows(nat40 |> filter(item %in% c(173:175, 195:198)) |> mutate(rubric = case_when(item %in% 173:175 ~ "homicide", item == "195" ~ "undefined", item == "196" ~ "war", item == "197" ~ "civilians", TRUE ~ "execution")),
                 det |> filter(group %in% c("homicide", "war", "execution") | cause_no == "195") |> mutate(rubric = if_else(cause_no == "195", "undefined", group))) |>
  summarise(n = sum(deaths), .by = c(year, rubric, sex))
N <- function(y, r, s = c("male", "female")) sum(nat$n[nat$year %in% y & nat$rubric %in% r & nat$sex %in% s])

# 1-2. V by rubric --------------------------------------------------------------------
b <- tab("late_registration_bounds"); V <- b$L_1940_1946[b$bound == "ceiling"]; after <- b$L_after_1946[1]
stopifnot(abs(N(late, "war") - b$L_1940_1946[b$bound == "low"]) < 1, abs(V - N(late, "execution") - b$L_1940_1946[b$bound == "high"]) < 1)
ord <- N(pre, "homicide") / 3; hx <- N(late, "homicide") - 7 * ord                                   # homicide above the ordinary level
undef <- (N(1940, "undefined") - N(pre, "undefined") / 3) + sum(pmax(0, sapply(1941:1946, \(y) N(y, "undefined")) - N(1947:1950, "undefined") / 4))   # "unknown nature" in 1940, "other accidents" from 1941
rub <- tibble(rubric = c("war", "killings of civilians by the armies (1940)", "homicide above 1933-1935", "judicial executions", "violent without a defined cause, above normal", "ordinary homicide and other accidents"),
              deaths = c(N(late, "war"), N(1940, "civilians"), hx, N(late, "execution"), undef, NA)) |> mutate(deaths = if_else(is.na(deaths), V - sum(deaths, na.rm = TRUE), deaths), share = deaths / V)
stopifnot(all(rub$deaths > 0)); write_csv(rub, "output/tables/intl_spain_late_homicides_rubrics.csv"); cat("== V 1940-46 by rubric ==\n"); print(as.data.frame(rub |> mutate(deaths = round(deaths), share = round(share, 2))))
cat("homicide by year above", round(ord), ":", paste(late, round(sapply(late, \(y) N(y, "homicide")) - ord)), "| level of 1947-50:", N(1947:1950, "homicide") / 4, "\n")

# 3. homicide --------------------------------------------------------------------------
rear <- c("28", "08", "43", "17", "25", "12", "46", "03", "30", "04", "23", "13", "02", "16")                       # Republican until 1938-39, as in 139
nacional <- c("01", "05", "07", "09", "10", "11", "15", "21", "26", "27", "31", "32", "34", "35", "36", "37", "38", "40", "41", "42", "47", "49")
hp <- bind_rows(p40 |> filter(item %in% 173:175), c44) |> filter(province_code %in% sprintf("%02d", 1:50)) |> summarise(n = sum(deaths), .by = c(province_code, year))
stopifnot(nrow(hp) == 50 * 18, all(sapply(1933:1950, \(y) sum(hp$n[hp$year == y]) == N(y, "homicide"))))
nm <- p40 |> filter(year == 1933, province != "TOTALES") |> distinct(province_code, province)
H <- hp |> summarise(ordinary = sum(n[year %in% pre]) / 3, war = sum(n[year %in% war]) - 4 * ordinary, late = sum(n[year %in% late]) - 7 * ordinary, .by = province_code) |> left_join(nm, by = "province_code") |>
  mutate(zone = case_when(province_code %in% rear ~ "Republican until 1938-39", province_code %in% nacional ~ "Nationalist from 1936", TRUE ~ "split, or taken in 1937-38"))
stopifnot(abs(sum(H$late) - hx) < 1e-6)
ex <- p40 |> filter(item == "198", year %in% 1939:1940, province_code %in% H$province_code) |> summarise(executions_1939_1940 = sum(deaths), .by = province_code); H <- H |> left_join(ex, by = "province_code")
za <- H |> summarise(provinces = n(), war = sum(war), late = sum(late), executions_1939_1940 = sum(executions_1939_1940), .by = zone); cat("\n== a. by zone ==\n"); print(as.data.frame(za))

lit <- ref("spain_literature_deaths_province.csv") |> filter(concept == "republican_repression"); stopifnot(sum(is.na(lit$value)) == 0)
fix <- c("Castellón de la Plana" = "12", "Almería" = "04", "Jaén" = "23", "Cáceres" = "10", "Córdoba" = "14", "Cádiz" = "11", "Málaga" = "29", "Lérida" = "25", "Logroño" = "26")
nom <- lit |> filter(province != "TOTAL") |> mutate(province_code = coalesce(fix[province], nm$province_code[match(province, nm$province)])); stopifnot(!anyNA(nom$province_code))
nom <- nom |> filter(!province_code %in% c("25")) |> summarise(republican = median(value), .by = province_code)                   # Lerida goes with Catalonia (8,352, Sole and Villarroya)
cata <- c("08", "17", "25", "43"); U <- H |> mutate(unit = if_else(province_code %in% cata, "CAT", province_code)) |> summarise(name = if (n() > 1) "Cataluña" else province[1], across(c(war, late, executions_1939_1940), sum), .by = unit) |>
  left_join(bind_rows(nom |> rename(unit = province_code), tibble(unit = "CAT", republican = 8352)), by = "unit")
W <- U |> filter(!is.na(republican), republican > 0); fit <- function(d, v) c(r_log = cor(log(pmax(d[[v]], 1)), log(d$republican)), ratio = sum(d[[v]]) / sum(d$republican), log_error = median(abs(log(pmax(d[[v]], 1) / d$republican))))
W <- W |> mutate(all = war + late)
tb <- bind_rows(expand_grid(units = c("all", "without Madrid"), sum = c("war", "all")) |> pmap(\(units, sum) { d <- if (units == "all") W else filter(W, unit != "28"); tibble(units, n = nrow(d), homicides = if (sum == "war") "1936-39" else "1936-46") |> bind_cols(as_tibble(as.list(fit(d, sum)))) }))
cat("\n== b. against the Republican repression by name ==\n"); print(as.data.frame(tb)); print(as.data.frame(W |> arrange(-republican) |> mutate(across(where(is.numeric), round))))
cat("country: homicides above ordinary 1936-39", round(sum(H$war)), "| 1936-46", round(sum(H$war) + hx), "| by name (Ledesma) 49,272\n")

fs <- function(y, r, k) { o <- if (r == "homicide") sapply(c("male", "female"), \(s) N(pre, r, s) / 3) else c(0, 0); x <- sapply(c("male", "female"), \(s) N(y, r, s)); c((x - length(y) * o), x) }
w1 <- fs(war, "homicide"); l1 <- fs(late, "homicide"); e1 <- fs(1939:1946, "execution"); f <- function(x) x[2] / (x[1] + x[2])
mix <- function(l, w, e) (f(l) - f(e)) / (f(w) - f(e)); sim <- replicate(5000, { d <- \(x) { z <- rpois(2, x[3:4]); z - (x[3:4] - x[1:2]) }; mix(d(l1), d(w1), d(e1)) })
sh <- c(mix(l1, w1, e1), quantile(sim, c(0.05, 0.95))); yr <- sapply(late, \(y) f(fs(y, "homicide")))
cat("\n== c. share of women: homicide 1936-39", round(100 * f(w1), 2), "| late", round(100 * f(l1), 2), "| executions", round(100 * f(e1), 2), "| share of the war", round(sh, 2), "\nby year:", paste(late, round(100 * yr, 1)), "| 1936-39:", round(100 * sapply(war, \(y) f(fs(y, "homicide"))), 1), "\n")

# d. age, with three possible groups: victims like those registered as homicide in 1936-39, soldiers, and the executed. The age of the last two
#    comes from cause 42 of 1936-1940 by province, regressed on the war wounds, the killings of civilians and the executions registered there
A <- c("15-29", "30-44", "45+"); ageg <- function(a) case_when(a %in% c("15-19", "20-24", "25-29") ~ A[1], a %in% c("30-34", "35-39", "40-44") ~ A[2], a %in% c("45-49", "50-54", "55-59", "60-64", "65-69", "70+") ~ A[3])
pc <- function(v) v / sum(v)
ag <- ref("spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv") |> filter(grepl("^Homicid", cause_label), sex == "male") |> mutate(g = ageg(age_group)) |> filter(!is.na(g)) |> summarise(n = sum(deaths), .by = c(year, g))
A_n <- function(y) sapply(A, \(k) sum(ag$n[ag$year %in% y & ag$g == k])); o3 <- A_n(1934:1935) / 2; Ax <- function(y) A_n(y) - length(y) * o3                 # 1933 has 60+ in one group
z <- ref("spain_ine_deaths_province_sex_age_cause_1933-1940.csv") |> filter(cause %in% 41:42, sex == "male", province_code %in% H$province_code) |> mutate(g = ageg(age_group)) |> filter(!is.na(g)) |> summarise(n = sum(deaths), .by = c(province_code, year, cause, g))
known <- p40 |> filter(item %in% 196:198, sex == "male", year %in% 1936:1940, province_code %in% H$province_code) |> mutate(item = paste0("i", item)) |> select(province_code, year, item, deaths) |> pivot_wider(names_from = item, values_from = deaths)
b42 <- z |> filter(cause == "42", year %in% c(1933, 1935)) |> summarise(b = sum(n) / 2, .by = c(province_code, g))
c42 <- z |> filter(cause == "42", year >= 1936) |> left_join(b42, by = c("province_code", "g")) |> left_join(known, by = c("province_code", "year")) |> mutate(e = n - b, w = 1 / pmax(20, i196 + i197 + i198)); stopifnot(!anyNA(c42$e), !anyNA(c42$i198))
refs <- function(d) { m <- sapply(A, \(a) coef(lm(e ~ 0 + i196 + i197 + i198, filter(d, g == a), weights = w))); list(soldiers = pc(pmax(m["i196", ], 0)), executed = pc(pmax(m["i198", ], 0)), sums = rowSums(m)) }
R0 <- refs(c42); stopifnot(all(abs(R0$sums - 1) < 0.25))                                                                       # one registered death, about one more death of cause 42
gr <- list(`2` = cbind(seq(0, 1, 0.001), 1 - seq(0, 1, 0.001)), `3` = { g <- expand.grid(a = seq(0, 1, 0.01), b = seq(0, 1, 0.01)); g <- g[g$a + g$b <= 1 + 1e-9, ]; cbind(g$a, g$b, pmax(0, 1 - g$a - g$b)) })
em <- function(l, P) { G <- gr[[as.character(ncol(P))]]; setNames(G[which.max(log(pmax(G %*% t(P), 1e-12)) %*% l), ], colnames(P)) }                       # maximum likelihood on a grid
mk <- function(l, w, R, three = TRUE) em(l, if (three) cbind(victims = pc(w), soldiers = R$soldiers, executed = R$executed) else cbind(victims = pc(w), executed = R$executed))
a3 <- mk(Ax(late), Ax(war), R0); a2 <- mk(Ax(late), Ax(war), R0, FALSE)
cl <- split(c42, c42$province_code); bt <- replicate(300, { R <- refs(bind_rows(cl[sample(length(cl), replace = TRUE)])); l <- rpois(3, A_n(late)) - 7 * o3; w <- rpois(3, A_n(war)) - 4 * o3; c(three = 1 - mk(l, w, R)[["executed"]], two = mk(l, w, R, FALSE)[["victims"]]) })
ages <- rbind(`homicide 1936-39` = pc(Ax(war)), `homicide 1940` = pc(Ax(1940)), `homicide 1941-42` = pc(Ax(1941:1942)), `homicide 1943-46` = pc(Ax(1943:1946)), `homicide 1940-46` = pc(Ax(late)), soldiers = R0$soldiers, executed = R0$executed)
cat("\n== d. age of the men, % ==\n"); print(round(100 * ages, 1)); cat("three groups:", paste(names(a3), round(a3, 2)), "| war", round(1 - a3[["executed"]], 2), "90 %", round(quantile(bt["three", ], c(.05, .95)), 2), "| without soldiers:", round(a2[["victims"]], 2), "90 %", round(quantile(bt["two", ], c(.05, .95)), 2), "\n")
yo <- z |> filter(cause == "41", year %in% 1936:1940) |> mutate(period = if_else(year == 1940, "n1940", "n1936_1939")) |> summarise(n = sum(n), .by = c(province_code, period, g)) |> mutate(total = sum(n), under30 = 100 * n / total, .by = c(province_code, period)) |> filter(g == "15-29") |>
  select(province_code, period, total, under30) |> pivot_wider(names_from = period, values_from = c(total, under30)) |> left_join(nm, by = "province_code") |> filter(total_n1940 >= 100) |> arrange(-total_n1940); print(as.data.frame(yo |> mutate(across(where(is.numeric), round))))

d <- U |> filter(!is.na(republican)); m <- lm(late ~ 0 + republican + executions_1939_1940, d); m2 <- lm(late ~ 0 + republican + executions_1939_1940, filter(d, unit != "28"))
cat("\n== e. late homicides on both ==\n"); print(rbind(all = coef(m), no_madrid = coef(m2))); print(summary(m2)$coefficients); expl <- c(war = sum(coef(m2)[1] * d$republican), postwar = sum(coef(m2)[2] * d$executions_1939_1940)); print(round(expl / sum(expl), 2))

# 4. judicial executions ----------------------------------------------------------------
fr <- ref("spain_literature_deaths_province.csv") |> filter(concept == "francoist_repression", value > 0)
pick <- tribble(~province_code, ~source_short, ~province, "28", "Holgado2018_MadridCity", "Madrid", "08", "Gil2008_Barcelona", "Barcelona", "43", "Espinosa2008", "Tarragona", "17", "Espinosa2008", "Gerona", "25", "Mir2014_Lleida", "Lérida", "12", "Espinosa2008", "Castellón de la Plana",
  "46", "Espinosa2008", "Valencia", "03", "OrsMontenegro1994", "Alicante", "30", "EspinosaLedesma2012", "Murcia", "04", "Espinosa2008", "Almería", "23", "Espinosa2008", "Jaén", "13", "LopezGarcia2018", "Ciudad Real", "02", "Espinosa2008", "Albacete", "16", "GonzalezMadrid2008", "Cuenca") |>
  left_join(fr |> select(source_short, province, period, by_name = value), by = c("source_short", "province")); stopifnot(nrow(pick) == 14, !anyNA(pick$by_name))
xs <- read_csv("output/tables/intl_spain_late_registration_salas_executions.csv", show_col_types = FALSE)
J <- xs |> select(province_code, executions_1939_1946, executions_1940, executions_1941_1946) |> left_join(pick, by = "province_code") |> mutate(room = pmax(0, executions_1939_1946 - by_name)); stopifnot(nrow(J) == 14)
ex_rear <- sum(J$executions_1940 + J$executions_1941_1946); ex_other <- N(late, "execution") - ex_rear
cat("\n== 4. judicial executions: registered 1939-46 and counts by name, provinces Republican until 1938-39 ==\n"); print(as.data.frame(J |> select(province, executions_1939_1946, by_name, source_short, period, room) |> mutate(across(where(is.numeric), round))))
cat("sum:", round(sum(J$executions_1939_1946)), "registered,", sum(J$by_name), "by name | room for the war", round(sum(J$room)), "| registered 1940-46 in the others:", round(ex_other), "\nPlaton: 22,641 -", "15,000 =", 22641 - 15000, "in 1939-1950, of them before 1940 or late\n")

# postwar executions under another name: many in 1940 where almost no judicial execution was registered
pr <- function(y, i, pc) sum(p40$deaths[p40$year %in% y & p40$item == i & p40$province_code %in% pc]); odd <- c("19", "45")
odd_civ <- pr(1940, "197", odd); odd_unk <- pr(1940, "195", "23") - pr(1938, "195", "23"); cat("killings of civilians 1940 in Guadalajara and Toledo:", odd_civ, "with", pr(1940, "198", odd), "judicial executions | of unknown nature in Jaen 1936-38, 1939, 1940:", pr(1936:1938, "195", "23"), pr(1939, "195", "23"), pr(1940, "195", "23"), "\n")
stopifnot(odd_civ == 973, odd_unk > 400)

# 5. L ------------------------------------------------------------------------------------
sw <- c(low = unname(quantile(bt["two", ], 0.05)), central = mean(c(sh[1], 1 - a3[["executed"]])), high = 1)              # central: mean of women and age; low: age without soldiers
parts <- tibble(rubric = rub$rubric[1:5], deaths = rub$deaths[1:5], low = c(1, 1 - odd_civ / N(1940, "civilians"), sw[["low"]], 0, 0), high = c(1, 1, 1, ex_other / N(late, "execution"), 1 - odd_unk / undef)) |>
  mutate(central = if_else(grepl("^homicide", rubric), sw[["central"]], (low + high) / 2), .before = high)
L <- colSums(parts$deaths * parts[c("low", "central", "high")]); H36 <- b$war[1] - b$L[1]; tot <- b$postwar[1] + b$L_1940_1946[1]                         # tot = V + hidden, the violence of 1940-46
res <- tibble(rule = names(L), homicides_of_war = sw[names(L)], L_1940_1946 = L, L_after_1946 = after, war = H36 + L + after, war_lo90 = war + b$war_lo90[1] - b$war[1], war_hi90 = war + b$war_hi90[1] - b$war[1], postwar = tot - L,
              postwar_lo90 = postwar + b$postwar_lo90[1] - b$postwar[1], postwar_hi90 = postwar + b$postwar_hi90[1] - b$postwar[1],
              war_floor = war + b$war_floor[1] - b$war[1], war_blind = war + b$war_blind[1] - b$war[1])
stopifnot(all(L > b$L_1940_1946[1]), all(L < V), abs(diff(range(res$war + res$postwar))) < 1e-6)
write_csv(res, "output/tables/intl_spain_late_homicides.csv"); cat("\n== 5. parts and L ==\n"); print(as.data.frame(parts |> mutate(across(where(is.numeric), ~ round(.x, 2))))); print(as.data.frame(res |> mutate(homicides_of_war = round(homicides_of_war, 2), across(-c(rule, homicides_of_war), round))))
write_csv(bind_rows(tb |> transmute(test = paste("by name,", units, homicides), value = ratio, note = paste("sum / counts by name; median log error", round(log_error, 2))),
  tibble(test = c("women: share of the war", "age, three groups: share of the war", "age, without soldiers: share of the war", "by province, without Madrid: share of the war"), value = c(sh[1], 1 - a3[["executed"]], a2[["victims"]], expl[["war"]] / sum(expl)),
         lo90 = c(sh[2], quantile(bt["three", ], .05), quantile(bt["two", ], .05), NA), hi90 = c(sh[3], quantile(bt["three", ], .95), quantile(bt["two", ], .95), NA))), "output/tables/intl_spain_late_homicides_tests.csv")

# figure -----------------------------------------------------------------------------------
fg <- hp |> filter(year %in% 1936:1946) |> left_join(H |> select(province_code, zone, ordinary), by = "province_code") |> summarise(n = sum(n - ordinary), .by = c(year, zone)) |>
  mutate(zone = factor(zone, c("Republican until 1938-39", "split, or taken in 1937-38", "Nationalist from 1936"), c("Republicanas hasta 1938–39 (14)", "Divididas o tomadas en 1937–38 (14)", "Siempre en zona nacional (22)")))
g <- ggplot(fg, aes(year, pmax(n, 0) / 1000, fill = zone)) + geom_col(width = 0.75) + geom_vline(xintercept = 1939.5, linetype = 2, colour = "grey40") + annotate("text", x = 1939.65, y = 13.5, label = "inscritos después de la guerra", hjust = 0, size = 3.4, colour = "grey30") +
  scale_x_continuous(breaks = 1936:1946) + scale_fill_manual(values = c("#2a78d6", "#e07b39", "#7a7a7a"), name = NULL) + labs(x = "Año de inscripción", y = "Homicidios (miles)", title = "Los homicidios inscritos tarde están donde hubo zona republicana", subtitle = "España, homicidios por encima del nivel de 1933–1935, por zona de la provincia", caption = "Fuente: INE, Movimiento natural de la población. Script 141.") +
  theme_minimal(base_size = 12) + theme(legend.position = "top", panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(), plot.background = element_rect(fill = "white", colour = NA))
ggsave("figures/09_international/spain_late_homicides.png", g, width = 8.5, height = 5, dpi = 150)
write_csv(H, "output/tables/intl_spain_late_homicides_provinces.csv")
