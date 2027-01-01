# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 149. Spain: how far can the sex ratio of the non-violent deaths at ages 15-44
#      move in the years the estimates span, and what that does to the figures
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 91 keeps that ratio at its level of 1933 and 1935. 134 and 135 already let it
# change, along a line between before and after the war, for 1940-1946; the
# uncertainty of that line was not in any interval.
#
# 1. Five American countries, where the homicides are known: national ratio of
#    the non-homicide deaths at 15-44. For every start year t0, with the years
#    of Spain (base t0-1..t0+1; "war" t0+2..t0+5; "post-war" t0+6..t0+8;
#    reference from after t0+13..t0+16), the error, in logs, of
#      fixed  the ratio stays at the base          (91, 132)
#      line   straight line from base to after     (134, 135)
#    Accidents are inside the ratio there, so it moves more than in Spain,
#    where the violent causes, accidents included, are out. Brazil is repeated
#    with the natural and undetermined causes alone.
# 2. The calculation of 91 with the ratio of each province moved by the national
#    change of 1933+1935 to 1947-1950, all at once by 1936 or along the line.
# 3. The final figures of 132 and 135, rebuilt (they must come out the same), with
#    the expected deaths of men of 15-44 moved by a factor exp(e): R is measured
#    again each time, because it uses the same expected deaths. e is drawn from
#    the errors of 1, each country with the same weight. Also with an error that grows
#    with the years since 1934, and (only in the log) with R left as published.
#
# input  data_inter/intl_datasets.rds (72), output/tables/deaths_15_44_unit_year_1923-2019.csv, homicide_victims_unit_1979-2019.csv,
#        intl_brazil_deaths_state_year.csv, intl_spain_ages_15_44_national.csv (91), intl_spain_hunger_violence_national.csv (97),
#        intl_spain_violence_1936_1939.csv (132), intl_spain_violence_1940_1942_main.csv (135)
#        data_input/reference/: spain_ine_deaths_cause_sex_agegroup_national_*.csv, spain_ine_deaths_province_sex_age_cause_1933-1940.csv,
#        spain_ine_deaths_province_sex_age15-44_1933-1946.csv, spain_ine_deaths_province_sex_1926-1946.csv
# output output/tables/intl_spain_ratio_15_44_errors.csv, intl_spain_ratio_15_44_errors_summary.csv,
#        intl_spain_ratio_15_44_script91.csv, intl_spain_ratio_15_44_violence.csv
#        figures/09_international/spain_ratio_15_44_drift.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse)); options(width = 200, dplyr.summarise.inform = FALSE); set.seed(149)
nsim <- 5000; cy <- as.character
ref <- function(f, ...) suppressWarnings(read_csv(paste0("data_input/reference/", f), show_col_types = FALSE, progress = FALSE, ...))
tab <- function(f, ...) read_csv(paste0("output/tables/", f), show_col_types = FALSE, ...)
show <- function(d, k = 3) print(as.data.frame(d |> mutate(across(where(is.numeric), ~ round(.x, k)))), row.names = FALSE)

# 1. America ------------------------------------------------------------------------
io <- readRDS("data_inter/intl_datasets.rds")
am <- map_dfr(io$datasets, \(z) if (z$ages == "15-44" && z$country != "colombia") z$md$md |> transmute(country = z$country, unit = cy(unit), year, dm, df, hm, hf))
co <- tab("deaths_15_44_unit_year_1923-2019.csv") |> transmute(unit = cy(unit), year, dm = dm_15_44, df = df_15_44) |>
  inner_join(tab("homicide_victims_unit_1979-2019.csv") |> transmute(unit = cy(unit), year, hm = hom_male_15_44, hf = hom_15_44 - hom_male_15_44), by = c("unit", "year")) |> mutate(country = "colombia")
am <- bind_rows(am, co) |> filter(!is.na(dm), !is.na(df), !is.na(hm), !is.na(hf))
# only units with every year, so that the national ratio does not move with the units that report
am <- am |> mutate(ny = n_distinct(year), .by = country) |> mutate(k = n_distinct(year), .by = c(country, unit))
cat("units kept (every year) and share of deaths:\n"); show(am |> summarise(units = n_distinct(unit), kept = n_distinct(unit[k == ny]), share = sum((dm + df)[k == ny]) / sum(dm + df), from = min(year), to = max(year), .by = country))
S <- am |> filter(k == ny) |> summarise(m = sum(dm - hm), f = sum(df - hf), .by = c(country, year))
br <- tab("intl_brazil_deaths_state_year.csv") |> filter(age_band == "15-44", cause %in% c("other", "undetermined"), year %in% S$year[S$country == "brazil"]) |>
  summarise(d = sum(deaths), .by = c(year, sex)) |> pivot_wider(names_from = sex, values_from = d) |> transmute(country = "brazil, natural", year, m, f)
S <- bind_rows(S, br) |> mutate(ratio = m / f) |> arrange(country, year)
per <- list(`1936-39` = 2:5, `1940-42` = 6:8)
err <- function(z) { lr <- function(yy) { i <- match(yy, z$year); if (anyNA(i)) NA else log(sum(z$m[i]) / sum(z$f[i])) }
  map_dfr(z$year, \(t0) { b <- lr(t0 + -1:1); a <- lr(t0 + 13:16)
    map_dfr(names(per), \(p) { h <- per[[p]]; o <- lr(t0 + h); tibble(t0, period = p, change = a - b, fixed = o - b, line = o - (b + (a - b) * mean(h) / 14.5)) }) }) }
E <- S |> group_by(country) |> group_modify(\(z, k) err(z)) |> ungroup() |> filter(!is.na(line))     # same starts for both, so they compare
write_csv(E, "output/tables/intl_spain_ratio_15_44_errors.csv")
Es <- E |> summarise(starts = n(), median_abs_fixed = median(abs(fixed)), max_abs_fixed = max(abs(fixed)), median_abs_line = median(abs(line)), max_abs_line = max(abs(line)),
                     median_abs_change = median(abs(change)), .by = c(country, period))
write_csv(Es, "output/tables/intl_spain_ratio_15_44_errors_summary.csv"); cat("\n== error of the ratio (logs), by country ==\n"); show(Es)
C5 <- E |> filter(country != "brazil, natural")
cat("mean of the five medians:\n"); show(Es |> filter(country != "brazil, natural") |> summarise(across(starts_with("median"), mean), .by = period))

# 2. the calculation of 91 ----------------------------------------------------------
band <- function(a) { n <- suppressWarnings(as.integer(sub("[-+].*", "", a))); !grepl("m$|^<", a) & a != "unknown" & n %in% 15:44 }
nat <- map(c("1926-1932", "1933-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_cause_sex_agegroup_national_", y, ".csv"), col_types = cols(cause_no = "c", note = "c"))) |> list_rbind() |>
  filter(sex != "both", cause_no != "total", age_group != "total", year != 1934) |> transmute(year, n = as.integer(cause_no), sex, age = age_group, d = deaths)
x34 <- as_tibble(data.table::fread("data_input/reference/spain_ine_deaths_province_sex_age_cause_1933-1940.csv", encoding = "UTF-8", colClasses = list(character = "province_code"),
                                   select = c("year", "province_code", "cause", "sex", "age_group", "deaths"))) |>
  filter(year == 1934, province_code == "00", sex != "both", age_group != "total") |> transmute(year, n = as.integer(cause), sex, age = age_group, d = deaths)
x <- bind_rows(nat, x34) |> filter(year >= 1933, band(age)) |>
  mutate(k = case_when(year <= 1940 & n %in% 41:42 | year > 1940 & n %in% 41:43 ~ "violent", n %in% 35:36 ~ "maternal", n == 40 ~ "suicide",       # blocks of 135
                       n %in% c(20, 29, 26:28, 1:3, 10, 11, 13, 14, 37) & year <= 1940 | n %in% c(20, 29, 26:28, 1, 8, 11, 13, 14, 37, 6, 7) & year > 1940 ~ "hunger", .default = "rest"))
X <- xtabs(d ~ sex + k + year, x); stopifnot(all(cy(1933:1950) %in% dimnames(X)$year))
pool <- function(s, b, yy) sum(X[s, b, cy(yy)]) / length(yy)
nv <- c("hunger", "rest", "suicide", "maternal")                                      # 91 works with all the deaths: here the maternal ones are in
chg <- log(pool("male", nv, 1947:1950) / pool("female", nv, 1947:1950)) - log(pool("male", nv, c(1933, 1935)) / pool("female", nv, c(1933, 1935)))
nv0 <- setdiff(nv, "maternal"); chg0 <- log(pool("male", nv0, 1947:1950) / pool("female", nv0, 1947:1950)) - log(pool("male", nv0, 1933:1935) / pool("female", nv0, 1933:1935))
cat("\nSpain, change of the ratio 15-44 from before to after the war (logs): with maternal deaths", round(chg, 3), "| without", round(chg0, 3), "\n")
a <- ref("spain_ine_deaths_province_sex_age15-44_1933-1946.csv", col_types = cols(province_code = "c")) |> summarise(d = sum(deaths), .by = c(year, province_code, sex)) |> pivot_wider(names_from = sex, values_from = d)
a <- a |> left_join(a |> filter(year %in% c(1933, 1935)) |> summarise(r = sum(male) / sum(female), .by = province_code), by = "province_code") |> filter(year >= 1936)
H <- function(m, f, r) (m - r * f) / (0.95 - r * 0.05)
T91 <- a |> mutate(fixed = H(male, female, r), line = H(male, female, r * exp(chg * (year - 1934) / 14.5)), at_once = H(male, female, r * exp(chg))) |> summarise(across(c(fixed, line, at_once), sum), .by = year) |> arrange(year)
o91 <- tab("intl_spain_ages_15_44_national.csv"); stopifnot(max(abs(T91$fixed - o91$H_15_44[match(T91$year, o91$year)])) < 1)
write_csv(T91, "output/tables/intl_spain_ratio_15_44_script91.csv")
cat("== male excess at 15-44 (91), national, by what the ratio does ==\n"); show(T91, 0)
show(T91 |> mutate(p = case_when(year <= 1939 ~ "1936-39", year <= 1942 ~ "1940-42", .default = "1943-46")) |> summarise(across(-year, sum), .by = p), 0)

# the range of section 6.3 for 1940-1942. Low: only the excess at 15-44. High: all of 1940 and 1942, and 1941 as if the ages had the shares of the war
rng <- function(k) { o <- o91$H_other_ages[match(T91$year, o91$year)]; y <- T91[[k]]; w <- T91$year <= 1939; i <- \(t) match(t, T91$year); tot <- sum((y + o)[i(1940:1942)])
  hi <- sum((y + o)[i(c(1940, 1942))]) + y[i(1941)] / (sum(y[w]) / sum((y + o)[w])); lo <- sum(y[i(1940:1942)]); tibble(ratio = k, low = lo, high = hi, hunger_low = tot - hi, hunger_high = tot - lo) }
cat("== violence 1940-1942 by the test of ages (6.3) ==\n"); show(map_dfr(c("fixed", "line", "at_once"), rng), 0)

# 3. the final figures ------------------------------------------------------------------
pr <- ref("spain_ine_deaths_province_sex_1926-1946.csv", col_types = cols(province_code = "c")) |> filter(!is.na(province_code), !grepl("+", province_code, fixed = TRUE), sex != "total", year <= 1935) |>
  summarise(d = sum(deaths), .by = c(year, sex)) |> mutate(s = cov(year, log(d)) / var(year), .by = sex) |> distinct(sex, s) |> deframe()
all0 <- c("hunger", "rest"); D <- function(s, b, y) sum(X[s, b, cy(y)]); sx <- c("male", "female")
normal <- function(b, y, how) sapply(sx, \(s) switch(how, common = pool(s, b, 1933:1935) * exp((y - 1934) * pr[[s]]), between = pool(s, b, 1933:1935) * (pool(s, b, 1943:1945) / pool(s, b, 1933:1935))^((y - 1934) / 10)))
v97 <- tab("intl_spain_hunger_violence_national.csv") |> filter(grepl("joint", ages)) |> arrange(year)
# e: log error of the normal ratio, put on the men. Returns R and the hidden violence
fig <- function(yy, ry, how, e = 0, grow = FALSE, R0 = NULL) {
  ey <- function(y) if (grow) e * (y - 1934) / (mean(yy) - 1934) else e
  z <- sapply(ry, \(y) c(D("male", "hunger", y), D("female", "hunger", y), normal("hunger", y, how) * c(exp(ey(y)), 1))); R <- (sum(z[1, ]) / sum(z[3, ]) - 1) / (sum(z[2, ]) / sum(z[4, ]) - 1); if (!is.null(R0)) R <- R0
  v <- v97[match(yy, v97$year), ]; hid <- sapply(yy, \(y) { n <- normal(all0, y, how); Em <- n[["male"]] * exp(ey(y)); h <- (D("female", all0, y) / n[["female"]] - 1) * Em
    max(D("male", all0, y) - Em + D("male", "suicide", y) - pool("male", "suicide", 1933:1935) - ifelse(h > 0, R, 1) * h, 0) }) / v$s / v$denom
  c(R = R, hidden = sum(hid), registered = sum(v$V_reg)) }
W <- \(e = 0, ...) fig(1936:1939, 1937:1939, "common", e, ...); P <- \(e = 0, ...) fig(1940:1942, 1939:1940, "between", e, ...)
m132 <- tab("intl_spain_violence_1936_1939.csv") |> filter(R_from == "1937-1939", set == "C", factor == "common", men_1936 == "as the women"); m135 <- tab("intl_spain_violence_1940_1942_main.csv")[1, ]
cat("\nrebuilt against 132 and 135:", round(c(W()[["hidden"]], m132$hidden, P()[["hidden"]], m135$hidden)), "| R", round(c(W()[["R"]], m132$R, P()[["R"]], m135$R), 3), "\n")
stopifnot(abs(W()[["hidden"]] - m132$hidden) < 1, abs(P()[["hidden"]] - m135$hidden) < 1)
draw <- function(p, col) { z <- split(C5[[col]][C5$period == p], C5$country[C5$period == p]); map_dbl(sample(length(z), nsim, TRUE), \(i) z[[i]][sample.int(length(z[[i]]), 1)]) }
one <- function(p, f, m, col, mu = 0, grow = FALSE) {   # the published interval and the error of the ratio, independent
  e <- mu + draw(p, col); v <- sapply(e, \(u) { r <- f(u, grow = grow); r[["registered"]] + r[["hidden"]] }); q <- function(w) unname(quantile(w, c(0.05, 0.95)))
  # noise of the published interval: a split normal, added to the total before cutting at what is registered is not possible here, so it is added after
  n <- abs(rnorm(nsim)); u <- v + ifelse(runif(nsim) < 0.5, -n * (m$violence - m$lo), n * (m$hi - m$violence)) / 1.645
  tibble(period = p, ratio = col, grows = grow, centre = sum(f(mu, grow = grow)[2:3]), ratio_lo = q(v)[1], ratio_hi = q(v)[2], published = m$violence, published_lo = m$lo, published_hi = m$hi, both_lo = q(u)[1], both_hi = q(u)[2]) }
# the war years of 132 keep the pre-war ratio: also with the line (mu = where the line is in 1937.5)
V <- bind_rows(one("1936-39", W, m132, "fixed"), one("1936-39", W, m132, "line", chg0 * 3.5 / 14.5), one("1940-42", P, m135, "line"), one("1940-42", P, m135, "fixed"),
               one("1936-39", W, m132, "fixed", grow = TRUE), one("1940-42", P, m135, "line", grow = TRUE))
write_csv(V, "output/tables/intl_spain_ratio_15_44_violence.csv"); cat("\n== violence with the error of the ratio ==\n"); show(V, 0)
g <- c(-.15, -.1, -.05, 0, .05, .1, .15); cat("\nviolence by error of the ratio:\n"); print(rbind(e = g, war = round(sapply(g, \(e) sum(W(e)[2:3]))), R_war = round(sapply(g, \(e) W(e)[[1]]), 2), post = round(sapply(g, \(e) sum(P(e)[2:3]))), R_post = round(sapply(g, \(e) P(e)[[1]]), 2),
  war_growing = round(sapply(g, \(e) sum(W(e, grow = TRUE)[2:3]))), post_growing = round(sapply(g, \(e) sum(P(e, grow = TRUE)[2:3]))),
  war_R_kept = round(sapply(g, \(e) sum(W(e, R0 = W()[["R"]])[2:3]))), post_R_kept = round(sapply(g, \(e) sum(P(e, R0 = P()[["R"]])[2:3])))))

# figure -----------------------------------------------------------------------------------
nm <- c(colombia = "Colombia", brazil = "Brasil", mexico = "México", us = "EE. UU.", ecuador = "Ecuador")
f1 <- C5 |> pivot_longer(c(fixed, line)) |> mutate(name = factor(c(fixed = "Razón fija en la base", line = "Línea entre antes y después")[name], c("Razón fija en la base", "Línea entre antes y después")), country = factor(nm[country], rev(nm)), period = paste("Años de", sub("-", "–", period)))
p1 <- ggplot(f1, aes(100 * (exp(value) - 1), country, colour = name)) + geom_vline(xintercept = 0, colour = "grey50") + geom_point(alpha = 0.55, size = 1.8, position = position_dodge(width = 0.6)) + facet_wrap(~period, ncol = 1) +
  scale_colour_manual(values = c("#e07b39", "#2a78d6"), name = NULL) + labs(title = "Error al suponer la razón de sexos no violenta", subtitle = "15–44 años, total del país. Un punto por año de comienzo", x = "% por encima o por debajo de lo supuesto", y = NULL)
f2 <- T91 |> pivot_longer(c(fixed, line)) |> mutate(name = factor(c(fixed = "Razón fija en la base", line = "Línea entre antes y después")[name], c("Razón fija en la base", "Línea entre antes y después")))
p2 <- ggplot(f2, aes(factor(year), value / 1000, fill = name)) + geom_col(position = position_dodge(width = 0.75), width = 0.7) + scale_fill_manual(values = c("#e07b39", "#2a78d6"), name = NULL) +
  labs(title = "España: exceso de hombres a los 15–44 años (script 91)", subtitle = "Con la razón de 1933 y 1935, y pasando poco a poco a la de 1947–50", x = NULL, y = "miles de muertes")
th <- theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), strip.text = element_text(face = "bold"), plot.title.position = "plot")
ggsave("figures/09_international/spain_ratio_15_44_drift.png", patchwork::wrap_plots(p1 + th, p2 + th), width = 13, height = 6.5, bg = "white", dpi = 150); cat("figure written\n")
