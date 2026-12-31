# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 143. Spain 1936-1939: is the peak of young men in the non-violent causes hidden
#      violence, or soldiers and prisoners dead of disease?
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 142 separates hunger (a smooth curve over the ages 5-69) from a peak with the ages of
# violence. In 1939 the peak is larger than the hidden violence of 132, and age cannot
# tell a sick soldier from a man shot. The causes can (report, section 4.9):
#   disease  infections, tuberculosis, respiratory, diarrhoea and deficiency: what kills
#            in barracks, trenches and camps. Hard to use for a violent death.
#   suspect  ill-defined, heart, other circulatory, cerebral haemorrhage, nervous system:
#            where a violent death can be written down as "heart failure" or "haemorrhage".
#   rest     every other cause.
# 1. The peak of each group of causes, by year, 1936-1940 (fit of 142 within the group:
#    the women of the same group and age give the hunger curve). Quadratic curve; cubic as
#    sensitivity; normal level "between" (MAIN), "before" and "after" as in 135. Also the
#    ages of the men above the curve in each group.
# 2. Provinces, 1936-1939: men's excess at 15-44 in each group (per expected death) on the
#    women's excess, on the war wounded who died (rubric 196) and on homicides and executions
#    (173-175, 197, 198). Disease should follow the war deaths; hidden violence the killings.
#    Provinces resampled, 2,000 draws.
# 3. Violence 1936-1939 = registered (132) + suspect [+ rest] [+ disease], against 132.
# 90 % intervals: 2,000 draws as in 142.
#
# input  data_input/reference/: spain_ine_deaths_cause_sex_agegroup_national_*.csv, spain_ine_deaths_province_sex_age_cause_1933-1940.csv,
#        spain_ine_deaths_province_cause_sex_1933-1942.csv
#        output/tables: intl_spain_hunger_violence_national.csv (97), intl_spain_violence_1936_1939_years.csv (132)
# output output/tables/intl_spain_hidden_war_years_causes.csv, _violence.csv, _ages.csv, _provinces.csv (intl_spain_hidden_war_years_*)
#        figures/09_international/spain_hidden_war_years.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse)); options(width = 220, dplyr.summarise.inform = FALSE); set.seed(143)
nsim <- 2000; cy <- as.character; ci <- function(v) unname(quantile(v, c(0.05, 0.95), na.rm = TRUE)); yrs <- 1936:1940
ref <- function(f, ...) as_tibble(data.table::fread(paste0("data_input/reference/", f), encoding = "UTF-8", ...))
tab <- function(f) read_csv(paste0("output/tables/", f), show_col_types = FALSE)
show <- function(d, k = 2) print(as.data.frame(d |> mutate(across(where(is.numeric), ~ round(.x, k)))), row.names = FALSE)
A <- c("5-9", paste0(seq(10, 65, 5), "-", seq(14, 69, 5))); mid <- seq(7.5, 67.5, 5); ag <- (mid - 40) / 30; sx <- c("male", "female")
out33 <- c(35, 36, 40, 41, 42); out41 <- c(35, 36, 40, 41, 42, 43)   # maternal, suicide, violent
grp <- function(n) case_when(n %in% c(1:3, 10, 11, 13, 14, 20, 26:29, 37) ~ "disease", n %in% c(22:25, 43) ~ "suspect", .default = "rest")
fine <- function(n) case_when(n %in% 1 ~ "typhoid", n %in% 10:11 ~ "tuberculosis", n %in% c(2, 3, 13, 14, 37) ~ "other infections", n %in% 26:28 ~ "respiratory", n %in% c(20, 29) ~ "diarrhoea and deficiency", n == 43 ~ "ill-defined", n %in% 24:25 ~ "heart and circulation", n %in% 22:23 ~ "brain and nerves", .default = "rest")

# data: deaths by age, sex, cause and year ----------------------------------------------------------------------------
pc <- ref("spain_ine_deaths_province_sex_age_cause_1933-1940.csv", colClasses = list(character = "province_code"), select = c("year", "province_code", "cause", "sex", "age_group", "deaths")) |>
  filter(sex != "both", age_group %in% A) |> transmute(year, province_code, n = as.integer(cause), sex, age = age_group, d = as.numeric(deaths))
na <- map(c("1926-1932", "1933-1946"), \(y) ref(paste0("spain_ine_deaths_cause_sex_agegroup_national_", y, ".csv"), colClasses = list(character = "cause_no"))) |> list_rbind() |>
  filter(sex != "both", cause_no != "total", age_group %in% A, year != 1934) |> transmute(year, n = as.integer(cause_no), sex, age = age_group, d = as.numeric(deaths))
keep <- function(y, n) case_when(y <= 1930 ~ !n %in% c(31, 32, 35, 36), y <= 1940 ~ !n %in% out33, .default = !n %in% out41)
AL <- xtabs(d ~ factor(age, A) + factor(sex, sx) + year, bind_rows(na, pc |> filter(province_code == "00", year == 1934) |> select(-province_code)) |> filter(keep(year, n)))
m <- function(t) apply(AL[, , cy(t)], 1:2, mean); FB <- (m(1943:1945) / m(1933:1935))                  # change of the normal level, all causes
sub <- pc |> filter(!n %in% out33) |> mutate(g = grp(n), f = fine(n))
G <- c("disease", "suspect", "rest"); N <- xtabs(d ~ factor(age, A) + factor(sex, sx) + factor(g, G) + year, sub |> filter(province_code == "00"))
stopifnot(max(abs(apply(N, c(1, 2, 4), sum) - AL[, , cy(1933:1940)])) <= 1)   # one death of women of 50-59 in 1938 is in another age group, as in 132
vi <- xtabs(d ~ factor(age, A) + year, pc |> filter(province_code == "00", sex == "male", n %in% 41:42)); wt <- function(y) { w <- pmax(vi[, cy(y)] - rowMeans(vi[, cy(1933:1935)]), 0); w / sum(w) }

# shocks of 1926-1935, as in 142 ------------------------------------------------------------------------------------------
tt <- 1926:1935 - 1930.5; RS <- apply(log(AL[1:11, , cy(1926:1935)]), 1:2, \(v) resid(lm(v ~ tt))) * sqrt(10 / 8); RS <- RS[, c(1:11, 11, 11), ]
dr <- matrix(sample(10, 8 * nsim, TRUE), 8, dimnames = list(1933:1940, NULL)); shock <- function(y) { s <- array(0, c(13, 2, nsim)); for (g in 1:2) s[, g, ] <- exp(t(RS[dr[cy(y), ], , g])); s }
SH <- map(set_names(cy(1933:1940)), shock)
draws <- function(M) { z <- map(set_names(cy(1933:1940)), \(y) array(rpois(26 * nsim, M[, , y]), c(13, 2, nsim)) * SH[[y]]); z }
lev <- function(y, how) switch(how, before = 1, between = FB^((y - 1934) / 10), after = FB)
peak <- function(M, S, y, how, deg, tot, Stot) {   # M, tot: age x sex x year; S, Stot: draws; the hunger curve scales the women's excess of the group to men with all the causes
  pw <- outer(ag, 0:deg, `^`); w <- wt(y); j <- seq_len(deg + 1)
  one <- function(d, b, T0, k) { X <- d - b; M <- pw * (X[, 2] / T0[, 2] * T0[, 1]); cf <- .lm.fit(cbind(M, w) * k, X[, 1] * k)$coefficients; r <- X[, 1] - drop(M %*% cf[j]); c(cf[deg + 2], sum(r[3:5]), sum(r[6:8]), sum(r[9:11])) }   # H; men above the curve at 15-29, 30-44, 45-59
  l <- c(lev(y, how)) * matrix(1, 13, 2); b <- apply(M[, , cy(1933:1935)], 1:2, mean) * l; T0 <- apply(tot[, , cy(1933:1935)], 1:2, mean) * l
  Sb <- Reduce(`+`, S[1:3]) / 3 * c(l); St <- Reduce(`+`, Stot[1:3]) / 3 * c(l); Sy <- S[[cy(y)]]
  sdv <- apply(Sy[, 1, ] - Sb[, 1, ] - 1.5 * (Sy[, 2, ] - Sb[, 2, ]) / St[, 2, ] * St[, 1, ], 1, sd); k <- 1 / sdv
  p <- one(M[, , cy(y)], b, T0, k); s <- vapply(seq_len(nsim), \(i) one(Sy[, , i], Sb[, , i], St[, , i], k), numeric(4)); list(p = p[1], s = s[1, ], pa = p[2:4], sa = s[2:4, ]) }
arr <- function(q) xtabs(d ~ factor(age, A) + factor(sex, sx) + year, q); D0 <- arr(sub |> filter(province_code == "00")); S0 <- draws(D0)
fl <- setdiff(unique(sub$f), "rest"); Gs <- c(set_names(map(G, \(x) arr(sub |> filter(province_code == "00", g == x))), G), set_names(map(fl, \(x) arr(sub |> filter(province_code == "00", f == x))), paste0("  ", fl))); GS <- map(Gs, draws)
conv <- (tab("intl_spain_hunger_violence_national.csv") |> filter(grepl("joint", ages), year %in% 1936:1939) |> arrange(year))$denom; stopifnot(length(conv) == 4)

# 1. peak by cause and year -------------------------------------------------------------------------------------------------
run <- function(how, deg, who = names(Gs)) map(set_names(who), \(g) map(set_names(cy(yrs)), \(y) peak(Gs[[g]], GS[[g]], as.integer(y), how, deg, D0, S0)))
P <- run("between", 2); alt <- list(`cubic curve` = run("between", 3, G), `normal level before the war` = run("before", 2, G), `normal level of 1943-45` = run("after", 2, G))
tb <- function(R, lab) imap_dfr(R, \(z, g) bind_rows(imap_dfr(z, \(q, y) tibble(period = y, H_men = q$p, lo = ci(q$s)[1], hi = ci(q$s)[2])),
  { q <- z[cy(1936:1939)]; s <- Reduce(`+`, map(q, "s")); tibble(period = "1936-39", H_men = sum(map_dbl(q, "p")), lo = ci(s)[1], hi = ci(s)[2]) }) |> mutate(variant = lab, group = trimws(g), detail = grepl("^ ", g), .before = 1))
Ct <- bind_rows(tb(P, "main: curve"), imap_dfr(alt, tb)); write_csv(Ct, "output/tables/intl_spain_hidden_war_years_causes.csv")
cat("\n== peak of young men (men 5-69 with the ages of violence), main ==\n"); show(Ct |> filter(variant == "main: curve") |> mutate(v = sprintf("%.0f (%.0f to %.0f)", H_men, lo, hi)) |> select(group, period, v) |> pivot_wider(names_from = period, values_from = v))
cat("\n== other variants, 1936-39 ==\n"); show(Ct |> filter(period == "1936-39", variant != "main: curve"), 0)

# ages of the men above the curve: soldiers are younger than the men executed (references of 141, ages 15 and over: soldiers 56, 24, 19 %; executed 33, 46, 22 %)
ay <- cy(1937:1939); Ag <- map_dfr(c(G[1:2], "  ill-defined", "  tuberculosis"), \(g) { p <- Reduce(`+`, map(P[[g]][ay], "pa")); s <- Reduce(`+`, map(P[[g]][ay], "sa")); s <- t(t(s) / colSums(s)); tibble(group = trimws(g), men = sum(p), age = c("15-29", "30-44", "45-59"), share = p / sum(p), lo = apply(s, 1, ci)[1, ], hi = apply(s, 1, ci)[2, ]) })
cat("\n== ages of the men above the hunger curve, 1937-1939 ==\n"); show(Ag); write_csv(Ag, "output/tables/intl_spain_hidden_war_years_ages.csv")

# 2. provinces -----------------------------------------------------------------------------------------------------------------
yo <- A[3:8]; pr <- sub |> filter(province_code != "00", age %in% yo, year <= 1939) |> summarise(d = sum(d), .by = c(year, province_code, sex, g))
bs <- pr |> filter(year <= 1935) |> summarise(b = sum(d) / 3, .by = c(province_code, sex, g)); lv <- map_dfr(1936:1939, \(y) { l <- lev(y, "between"); w <- m(1933:1935); tibble(year = y, sex = sx, f = colSums((w * l)[3:8, ]) / colSums(w[3:8, ])) })
z <- pr |> filter(year >= 1936) |> left_join(bs, by = c("province_code", "sex", "g")) |> left_join(lv, by = c("year", "sex")) |> summarise(x = sum(d - b * f), e = sum(b * f), .by = c(province_code, sex, g)) |> mutate(et = sum(e), .by = c(province_code, sex)) |>
  mutate(r = x / et) |> select(province_code, sex, g, r, et, x) |> pivot_wider(names_from = sex, values_from = c(r, et, x))
rb <- ref("spain_ine_deaths_province_cause_sex_1933-1942.csv", colClasses = list(character = c("province_code", "item"))) |> filter(sex == "male", province_code %in% sprintf("%02d", 1:50), year %in% 1936:1939, item %in% c("173", "174", "175", "196", "197", "198")) |>
  summarise(d = sum(deaths), .by = c(province_code, item)) |> summarise(war = sum(d[item == "196"]), kill = sum(d[item != "196"]), .by = province_code); stopifnot(nrow(rb) == 50, n_distinct(z$province_code) == 50)
z <- z |> left_join(rb, by = "province_code") |> mutate(war = war / et_male, kill = kill / et_male); cat("\nwar wounds and killings of men, 1936-1939:", round(sum(rb$war)), round(sum(rb$kill)), "| correlation between provinces, per expected death:", with(z |> filter(g == "rest"), round(cor(war, kill), 2)), "\n")
ids <- unique(z$province_code); bi <- replicate(nsim, sample(ids, replace = TRUE)); reg <- function(d) { X <- cbind(1, d$r_female, d$war, d$kill); w <- sqrt(d$et_male); .lm.fit(X * w, d$r_male * w)$coefficients }
Pv <- map_dfr(list(all = character(0), `without Madrid and Barcelona` = c("28", "08")), \(ex) map_dfr(G, \(k) { d <- z |> filter(g == k, !province_code %in% ex); b <- reg(d); s <- apply(bi, 2, \(i) reg(d[match(i[!i %in% ex], d$province_code), ])); q <- apply(s, 1, ci)
  tibble(group = k, provinces = nrow(d), men_extra = sum(d$x_male), term = c("women", "war wounds", "homicides and executions"), coef = b[2:4], lo = q[1, 2:4], hi = q[2, 2:4], men_explained = c(NA, b[3] * sum(d$war * d$et_male), b[4] * sum(d$kill * d$et_male))) }), .id = "sample")
write_csv(Pv, "output/tables/intl_spain_hidden_war_years_provinces.csv"); cat("\n== provinces: extra men 15-44 per registered death ==\n"); show(Pv, 3)

# 3. violence 1936-1939 -----------------------------------------------------------------------------------------------------------
y132 <- tab("intl_spain_violence_1936_1939_years.csv"); s5 <- { a <- ref("spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv", colClasses = list(character = "cause_no")) |> filter(year %in% 1936:1939, sex == "male", cause_no %in% c("41", "42"), !age_group %in% c("total", "unknown")) |> summarise(p = sum(deaths[age_group %in% A]) / sum(deaths), .by = year) |> arrange(year); a$p }
k <- 1 / (s5 * conv); cat("\nshare of the registered violent men aged 5-69:", round(s5, 3), "| men to violent deaths:", round(k, 3), "\n"); y9 <- cy(1936:1939)
tot <- function(R, gs) { p <- Reduce(`+`, map(gs, \(g) map_dbl(R[[g]][y9], "p"))) * k; s <- Reduce(`+`, map(gs, \(g) t(sapply(R[[g]][y9], `[[`, "s")))) * k; list(p = p, s = colSums(s)) }
rows <- list(`suspect causes` = "suspect", `suspect + rest` = c("suspect", "rest"), `every cause, disease included` = G)
Vt <- imap_dfr(c(list(`main: curve` = P), alt), \(R, v) imap_dfr(rows, \(gs, lab) { q <- tot(R, gs); tibble(variant = v, counted = lab, `1936` = q$p[1], `1937` = q$p[2], `1938` = q$p[3], `1939` = q$p[4], hidden = sum(q$p), lo = ci(q$s)[1], hi = ci(q$s)[2], violence = sum(y132$registered) + hidden) })) |>
  bind_rows(tibble(variant = "script 132 (report)", counted = "hidden", `1936` = y132$hidden[1], `1937` = y132$hidden[2], `1938` = y132$hidden[3], `1939` = y132$hidden[4], hidden = sum(y132$hidden), violence = sum(y132$violence)))
write_csv(Vt, "output/tables/intl_spain_hidden_war_years_violence.csv"); cat("\n== hidden violence 1936-1939; registered", round(sum(y132$registered)), "==\n"); show(Vt, 0)

# figure --------------------------------------------------------------------------------------------------------------------------
lb <- c(disease = "Infecciones, tuberculosis, respiratorias y diarrea", suspect = "Mal definidas, corazón, cerebro y nervios", rest = "Las demás"); cl <- set_names(c("#2a78d6", "#7f1d1d", "#9a9a9a"), lb)
fd <- Ct |> filter(variant == "main: curve", group %in% G, period != "1936-39") |> mutate(g = factor(lb[group], lb))
p <- ggplot(fd, aes(period, H_men, fill = g)) + geom_col(position = position_dodge(0.8), width = 0.75) + geom_errorbar(aes(ymin = lo, ymax = hi), position = position_dodge(0.8), width = 0.2, colour = "grey35") + geom_hline(yintercept = 0, colour = "grey40") +
  scale_fill_manual(values = cl, name = NULL) + guides(fill = guide_legend(nrow = 3)) + scale_y_continuous(labels = \(v) format(v, big.mark = ".", decimal.mark = ",")) +
  labs(title = "En la guerra, el pico de hombres jóvenes es sobre todo enfermedad", subtitle = "España, hombres de más con edades de violencia en causas no violentas, por grupo de causas\n(barras: intervalo del 90 %)", x = NULL, y = "Hombres", caption = "Fuente: INE, Movimiento natural de la población. Script 143.") +
  theme_minimal(base_size = 12) + theme(legend.position = "top", legend.justification = "left", panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(), plot.title.position = "plot")
ggsave("figures/09_international/spain_hidden_war_years.png", p, width = 9, height = 6, bg = "white", dpi = 140); cat("figure written\n")
