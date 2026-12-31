# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 142. Spain 1940-1942: hunger and hidden violence told apart by the shape of
#      the male excess with age
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 135 takes one R (relative excess of men over that of women, 15-44) from the causes
# linked to hunger in 1939-1940. Here R is not carried from another year: it is solved
# from the year itself with all the ages from 5 to 69 (report, section 6.13).
#
#   Xm(a) = R(a) x rf(a) x Em(a) + H x w(a)
#
# Xm excess of men in all the causes that are not violent, maternal or suicide (set F
# of 118); E expected deaths; rf relative excess of the women; R(a) a smooth curve
# (MAIN quadratic; also a line and a constant); w(a) the ages of the men registered as
# violent deaths that year. Hunger kills at every age, violence between 20 and 45, so H
# is the part of the excess with the ages of violence. Deaths of prisoners from hunger
# or disease have older ages (26-60 in Valdenoceda) and mostly stay in the hunger part.
#
# 1. R by age; 2. fit by year, with variants: curve, causes, normal level, ages used;
# 3. violence 1940-1942 = registered (97) + H / share of men / share of ages 5-69;
# 4. is the high R at 45-64 due to prisons? The same R by groups of provinces with many
#    and few deaths in prison; 5. figure.
# 90 % intervals: 2,000 draws as in 135 (Poisson, and residuals of 1926-1935 redrawn by
# year, all ages and both sexes together; 60-69 take those of 55-59).
#
# input  data_input/reference/: spain_ine_deaths_cause_sex_agegroup_national_*.csv, spain_ine_deaths_province_sex_age_cause_1933-1940.csv,
#        spain_ine_deaths_province_sex_age_1933-1946.csv, spain_ine_deaths_province_cause44_sex_1941-1946.csv, spain_ine_deaths_prison_province_1933-1946.csv
#        output/tables: intl_spain_hunger_violence_national.csv (97), intl_spain_violence_1940_1942_main.csv (135), intl_spain_prison_national.csv (119)
# output output/tables/intl_spain_hunger_age_ratio.csv, _fits.csv, _violence.csv, _prison.csv (intl_spain_hunger_age_*)
#        figures/09_international/spain_hunger_age_profile.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse)); options(width = 220, dplyr.summarise.inform = FALSE); set.seed(142)
nsim <- 2000; cy <- as.character; ci <- function(v) unname(quantile(v, c(0.05, 0.95), na.rm = TRUE))
ref <- function(f, ...) as_tibble(data.table::fread(paste0("data_input/reference/", f), encoding = "UTF-8", ...))
tab <- function(f) read_csv(paste0("output/tables/", f), show_col_types = FALSE)
show <- function(d, k = 2) print(as.data.frame(d |> mutate(across(where(is.numeric), ~ round(.x, k)))), row.names = FALSE)
A <- c("5-9", paste0(seq(10, 65, 5), "-", seq(14, 69, 5))); mid <- seq(7.5, 67.5, 5); sx <- c("male", "female")

# blocks of causes, as in 135 --------------------------------------------------------------------------------------
rest <- function(n, b) case_when(n %in% c(20, 29) ~ "hunger", n %in% c(b, 26:28) ~ "hunger", n %in% 35:36 ~ "maternal", n == 40 ~ "suicide", .default = "other")
block <- function(y, n) case_when(y <= 1930 ~ case_when(n %in% 31:32 ~ "maternal", n == 35 ~ "violent", n == 36 ~ "suicide", n == 38 ~ "ill", .default = "other"),
                                  y <= 1940 ~ case_when(n == 43 ~ "ill", n %in% 41:42 ~ "violent", .default = rest(n, c(1:3, 13, 14, 37, 10, 11))),
                                  .default = case_when(n == 44 ~ "ill", n %in% 41:43 ~ "violent", .default = rest(n, c(1, 8, 11, 13, 14, 37, 6, 7))))
nat <- map(c("1926-1932", "1933-1946"), \(y) ref(paste0("spain_ine_deaths_cause_sex_agegroup_national_", y, ".csv"), colClasses = list(character = "cause_no"))) |> list_rbind() |>
  filter(sex != "both", cause_no != "total", year != 1934) |> transmute(year, n = as.integer(cause_no), sex, age = age_group, d = as.numeric(deaths))
pc <- ref("spain_ine_deaths_province_sex_age_cause_1933-1940.csv", colClasses = list(character = "province_code"), select = c("year", "province_code", "cause", "sex", "age_group", "deaths")) |>
  filter(sex != "both", age_group %in% A) |> transmute(year, province_code, n = as.integer(cause), sex, age = age_group, d = as.numeric(deaths))
x <- bind_rows(nat, pc |> filter(year == 1934, province_code == "00") |> select(-province_code)) |> filter(age %in% A) |> mutate(b = block(year, n))
X <- xtabs(d ~ factor(age, A) + factor(sex, sx) + b + year, x); stopifnot(setequal(dimnames(X)[[4]], 1926:1946))
sets <- list(F = c("hunger", "other", "ill"), E = c("hunger", "other"), C = "hunger"); D <- map(sets, \(s) apply(X[, , s, , drop = FALSE], c(1, 2, 4), sum))
stopifnot(all(D$F[12:13, , cy(1926:1932)] == 0), all(D$F[1:11, , ] > 0))
main135 <- tab("intl_spain_violence_1940_1942_main.csv")

# excess by age, point or draws -------------------------------------------------------------------------------------
tt <- 1926:1935 - 1930.5; L <- log(D$F[1:11, , cy(1926:1935)]); RS <- apply(L, 1:2, \(v) resid(lm(v ~ tt))) * sqrt(10 / 8)   # year x age x sex
RS <- RS[, c(1:11, 11, 11), ]; yy <- 1933:1946; draw <- array(sample(10, length(yy) * nsim, TRUE), c(length(yy), nsim), list(yy, NULL))
SIM <- map(D, \(d) { z <- array(0, c(13, 2, length(yy), nsim), list(A, sx, yy, NULL)); for (y in cy(yy)) for (g in 1:2) z[, g, y, ] <- rpois(13 * nsim, d[, g, y]) * exp(t(RS[draw[y, ], , g])); z })
excess <- function(d, y, how) { g <- function(t) array(d[, , cy(t), ], dim(d)[c(1, 2, 4)]); m <- function(t) Reduce(`+`, map(t, g)) / length(t); e0 <- m(1933:1935); e1 <- m(1943:1945)   # d: age x sex x year x draw
  E <- switch(how, before = e0, between = e0 * exp(log(e1 / e0) * (y - 1934) / 10), after = e1); list(E = E, X = g(y) - E) }
as4 <- function(d) array(d[, , cy(yy)], c(13, 2, length(yy), 1), list(A, sx, yy, NULL)); PT <- map(D, as4)
vio <- X[, "male", "violent", ]; wt <- function(y) { w <- pmax(vio[, cy(y)] - rowMeans(vio[, cy(1933:1935)]), 0); w / sum(w) }
all_v <- nat |> filter(sex == "male", block(year, n) == "violent", age != "total", age != "unknown") |> summarise(d = sum(d), .by = c(year, age)); s5 <- sapply(1940:1942, \(y) sum(vio[, cy(y)]) / sum(all_v$d[all_v$year == y]))
cat("men registered as violent deaths, share aged 5-69:", round(s5, 3), "| ages of violence, %:\n"); print(sapply(1939:1942, \(y) round(100 * wt(y))) |> `dimnames<-`(list(A, 1939:1942)))

# 1. R by age ---------------------------------------------------------------------------------------------------------
gA <- factor(c("5-14", "5-14", rep("15-44", 6), rep("45-59", 3), "60-69", "60-69"), c("5-14", "15-44", "45-59", "60-69"))
rat <- function(P, lab, groups, set, how = "between") { f <- function(src) { z <- map(P, \(y) excess(src[[set]], y, how)); s <- \(k, g) rowsum(Reduce(`+`, map(z, \(u) matrix(u[[k]][, g, ], 13))), groups, reorder = FALSE); list(rm = s("X", 1) / s("E", 1), rf = s("X", 2) / s("E", 2), xm = s("X", 1)) }
  p <- f(PT); q <- f(SIM); r <- ifelse(q$rf > 0, q$rm / q$rf, Inf); tibble(set, period = lab, age = unique(as.character(groups)), men_extra = p$xm[, 1], rm = p$rm[, 1], rf = p$rf[, 1], R = rm / rf, lo = apply(r, 1, quantile, 0.05), hi = apply(r, 1, quantile, 0.95)) }
per <- list(`1939` = 1939, `1940` = 1940, `1941` = 1941, `1942` = 1942, `1941-42` = 1941:1942)
Rt <- map_dfr(names(sets), \(s) imap_dfr(per, \(P, l) bind_rows(rat(P, l, gA, s) |> mutate(width = "wide"), rat(P, l, factor(A, A), s) |> mutate(width = "5 years")))); write_csv(Rt, "output/tables/intl_spain_hunger_age_ratio.csv")
cat("\n== R by age, every cause that is not violent (F) and causes linked to hunger (C) ==\n"); show(Rt |> filter(width == "wide", set != "E") |> mutate(v = sprintf("%.1f (%.1f-%.1f)", R, lo, hi)) |> select(set, period, age, v) |> pivot_wider(names_from = age, values_from = v))

# 2. fits ---------------------------------------------------------------------------------------------------------------
ag <- (mid - 40) / 30; pris <- dnorm(mid, 42, 11); pris <- pris / sum(pris)       # ages of prisoners: guess around Valdenoceda (26-60)
fit <- function(set, y, how, deg, use = 1:13, w = wt(y)) {
  z <- excess(SIM[[set]], y, how); p <- excess(PT[[set]], y, how); xm <- z$X[, 1, ]; hu <- z$X[, 2, ] / z$E[, 2, ] * z$E[, 1, ]; r0 <- 1.5; v <- apply(xm - r0 * hu, 1, var); k <- 1 / sqrt(v[use])   # weights: variance of the excess not explained
  one <- function(xm, hu) { M <- cbind(outer(ag[use], 0:deg, `^`) * hu[use], w[use]); q <- .lm.fit(M * k, xm[use] * k); stopifnot(!q$pivoted); c(q$coefficients, sum(q$residuals^2)) }
  P <- one(p$X[, 1, 1], p$X[, 2, 1] / p$E[, 2, 1] * p$E[, 1, 1]); Q <- sapply(seq_len(nsim), \(i) one(xm[, i], hu[, i])); n <- deg + 2
  list(H = P[n], sim = Q[n, ], chi2 = P[n + 1], df = length(use) - n, b = P[seq_len(deg + 1)], hunger = p$X[, 2, 1] / p$E[, 2, 1] * p$E[, 1, 1] * drop(outer(ag, 0:deg, `^`) %*% P[seq_len(deg + 1)]), viol = P[n] * w, X = p$X[, 1, 1], E = p$E[, 1, 1], sd = sqrt(v)) }
V <- tribble(~variant, ~set, ~how, ~deg, ~use, ~w,
             "main: curve", "F", "between", 2, 1:13, "reg", "straight line", "F", "between", 1, 1:13, "reg", "one R at every age", "F", "between", 0, 1:13, "reg", "cubic curve", "F", "between", 3, 1:13, "reg",
             "without the ill-defined", "E", "between", 2, 1:13, "reg", "causes linked to hunger", "C", "between", 2, 1:13, "reg", "normal level before the war", "F", "before", 2, 1:13, "reg", "normal level of 1943-45", "F", "after", 2, 1:13, "reg",
             "without 20-24 (soldiers)", "F", "between", 2, setdiff(1:13, 4), "reg", "without 5-9 and 65-69", "F", "between", 2, 2:12, "reg", "ages of prisoners", "F", "between", 2, 1:13, "pris")
F3 <- pmap(V, \(variant, set, how, deg, use, w) map(set_names(1939:1942), \(y) fit(set, y, how, deg, use, if (w == "reg") wt(y) else pris)))
Ft <- map2_dfr(V$variant, F3, \(v, f) imap_dfr(f, \(z, y) tibble(variant = v, year = as.integer(y), H_men = z$H, lo = ci(z$sim)[1], hi = ci(z$sim)[2], chi2 = z$chi2, df = z$df, p = pchisq(z$chi2, z$df, lower.tail = FALSE)))); write_csv(Ft, "output/tables/intl_spain_hunger_age_fits.csv")
cat("\n== hidden men (5-69) with the ages of violence ==\n"); show(Ft |> mutate(v = sprintf("%.0f (%.0f to %.0f) p=%.2f", H_men, lo, hi, p)) |> select(variant, year, v) |> pivot_wider(names_from = year, values_from = v))
cat("fitted R of the main curve at 10, 30, 50, 65:\n"); print(sapply(F3[[1]], \(z) round(sapply((c(10, 30, 50, 65) - 40) / 30, \(a) sum(z$b * a^(0:2))), 1)))

aic <- Ft |> filter(year >= 1940, variant %in% V$variant[1:4]) |> summarise(chi2 = sum(chi2), df = sum(df), p = pchisq(sum(chi2), sum(df), lower.tail = FALSE), .by = variant) |> mutate(aic = chi2 - 2 * df - min(chi2 - 2 * df))
cat("\nthe four curves, 1940-1942 together:\n"); show(aic, 4)

# 3. violence 1940-1942 --------------------------------------------------------------------------------------------------
v97 <- tab("intl_spain_hunger_violence_national.csv") |> filter(grepl("joint", ages), year %in% 1940:1942) |> arrange(year); Vreg <- sum(v97$V_reg); k <- 1 / (s5 * v97$denom)
dV <- rnorm(nsim, 0, 1.15 * sqrt(sum(vio[, cy(1940:1942)])))
Vt <- map2_dfr(V$variant, F3, \(v, f) { h <- sum(sapply(1:3, \(i) f[[i + 1]]$H * k[i])); q <- rowSums(sapply(1:3, \(i) f[[i + 1]]$sim * k[i])); tibble(variant = v, hidden = h, hidden_lo = ci(q)[1], hidden_hi = ci(q)[2], violence = Vreg + max(h, 0), lo = ci(Vreg + dV + pmax(q, 0))[1], hi = ci(Vreg + dV + pmax(q, 0))[2], p_worst = min(sapply(f[2:4], \(z) pchisq(z$chi2, z$df, lower.tail = FALSE)))) })
pn <- tab("intl_spain_prison_national.csv") |> filter(year %in% 1940:1942); cat("\nregistered:", round(Vreg), "| hidden in 135:", round(main135$hidden[1]), "| extra deaths of men in prison 1940, 1941, 1942:", round(pn$prison_extra), "\n")
cat("\n== violence 1940-1942 ==\n"); show(Vt |> mutate(across(hidden:hi, round))); write_csv(Vt |> mutate(registered = Vreg, main_135 = main135$violence[1]), "output/tables/intl_spain_hunger_age_violence.csv")

# 4. is the high R of 45-64 prison? groups of provinces, 1941-1942 ----------------------------------------------------------
pa <- ref("spain_ine_deaths_province_sex_age_1933-1946.csv", colClasses = list(character = c("province_code", "age"))) |> mutate(a = suppressWarnings(as.integer(age))) |> filter(!is.na(a), a %in% 5:69, sex %in% sx, province_code != "00") |>
  summarise(d = sum(deaths), .by = c(year, province_code, sex, a)) |> mutate(age = as.character(gA)[(a - 5) %/% 5 + 1]) |> summarise(d = sum(d), .by = c(year, province_code, sex, age))
out <- c("violent", "maternal", "suicide"); wide <- setNames(as.character(gA), A)
p1 <- pc |> filter(province_code != "00", year <= 1935, block(year, n) %in% out) |> mutate(age = wide[age]) |> summarise(o = sum(d), .by = c(year, province_code, sex, age))
c44 <- ref("spain_ine_deaths_province_cause44_sex_1941-1946.csv", colClasses = list(character = c("province_code", "cause_no"))) |> filter(cause_no != "total", province_code != "00", sex %in% sx, year <= 1945) |> mutate(b = block(year, as.integer(cause_no))) |> filter(b %in% out) |>
  summarise(o = sum(deaths), .by = c(year, province_code, sex, b))
sh <- nat |> filter(year %in% 1941:1945, age != "total") |> mutate(b = block(year, n), g = wide[age]) |> filter(b %in% out) |> summarise(d = sum(d), .by = c(year, sex, b, g)) |> mutate(s = if (sum(d) > 0) d / sum(d) else 0, .by = c(year, sex, b)) |> filter(!is.na(g)) |> select(year, sex, b, age = g, s)
p2 <- c44 |> inner_join(sh, by = c("year", "sex", "b"), relationship = "many-to-many") |> summarise(o = sum(o * s), .by = c(year, province_code, sex, age))   # province deaths by cause, spread over the ages as in the country
pz <- pa |> filter(year %in% c(1933:1935, 1941:1945)) |> left_join(bind_rows(p1, p2), by = c("year", "province_code", "sex", "age")) |> mutate(d = d - coalesce(o, 0))
chk <- pz |> filter(sex == "male", age == "45-59", year == 1941) |> pull(d) |> sum(); cat("\ncheck, men 45-59 in 1941: provinces", round(chk), "country", sum(D$F[9:11, "male", "1941"]), "\n"); stopifnot(abs(chk / sum(D$F[9:11, "male", "1941"]) - 1) < 0.01)
pr <- ref("spain_ine_deaths_prison_province_1933-1946.csv", colClasses = list(character = "province_code")) |> filter(sex == "both", province_code != "00", year %in% 1941:1942) |> summarise(prison = sum(deaths), .by = province_code)
em <- pz |> filter(year <= 1935, sex == "male", age != "5-14") |> summarise(e = sum(d) / 3 * 2, .by = province_code); noret <- c("29", "37", "47")   # Málaga, Salamanca, Valladolid: no returns (119)
gp <- pr |> left_join(em, by = "province_code") |> filter(!province_code %in% noret) |> arrange(-prison / e) |> mutate(group = c(rep("most prison deaths (10)", 10), rep("middle (17)", 17), rep("fewest prison deaths (20)", 20)))
pe <- pz |> inner_join(gp |> select(province_code, group), by = "province_code"); xt <- xtabs(d ~ province_code + age + sex + year, pe); gg <- set_names(gp$group, gp$province_code)[dimnames(xt)[[1]]]
xm2 <- matrix(xt, nrow(xt)); rg <- function(ids) { s <- array(tabulate(factor(ids, rownames(xt)), nrow(xt)) %*% xm2, dim(xt)[-1], dimnames(xt)[-1]); m <- \(y) apply(s[, , cy(y)], 1:2, mean); e0 <- m(1933:1935); e1 <- m(1943:1945); E <- Reduce(`+`, map(1941:1942, \(y) e0 * (e1 / e0)^((y - 1934) / 10))); r <- (s[, , "1941"] + s[, , "1942"]) / E - 1; cbind(rm = r[, "male"], rf = r[, "female"], R = r[, "male"] / r[, "female"], xm = r[, "male"] * E[, "male"]) }
Pt <- map_dfr(unique(gp$group), \(g) { ids <- names(gg)[gg == g]; p <- rg(ids); q <- replicate(1000, rg(sample(ids, replace = TRUE))[, "R"]); as_tibble(p, rownames = "age") |> mutate(group = g, lo = apply(q, 1, quantile, 0.05), hi = apply(q, 1, quantile, 0.95), prison = sum(gp$prison[gp$group == g]), .before = 1) })
write_csv(Pt, "output/tables/intl_spain_hunger_age_prison.csv"); cat("\n== R in 1941-1942 by group of provinces ==\n"); show(Pt)

# 5. figure ---------------------------------------------------------------------------------------------------------------
fd <- map_dfr(as.character(1939:1942), \(y) { z <- F3[[1]][[y]]; tibble(year = y, age = factor(sub("-", "–", A), sub("-", "–", A)), X = z$X, sd = z$sd, h = z$hunger, v = z$viol) }) |> mutate(tot = h + v)
fl <- fd |> pivot_longer(c(h, tot), names_to = "k", values_to = "y") |> mutate(k = c(h = "Hambre y enfermedad (curva)", tot = "Más la violencia oculta")[k])
gp5 <- ggplot(fd, aes(age, X)) + geom_col(fill = "grey82", width = 0.8) + geom_errorbar(aes(ymin = X - 1.645 * sd, ymax = X + 1.645 * sd), width = 0.25, colour = "grey55") + geom_line(data = fl, aes(y = y, colour = k, group = k), linewidth = 1.1) + geom_hline(yintercept = 0, colour = "grey40") +
  facet_wrap(~year, ncol = 2) + scale_colour_manual(values = c("Hambre y enfermedad (curva)" = "#2a78d6", "Más la violencia oculta" = "#7f1d1d"), name = NULL) + scale_x_discrete(guide = guide_axis(angle = 45)) + scale_y_continuous(labels = \(v) format(v, big.mark = ".", decimal.mark = ",")) +
  labs(title = "La violencia oculta deja un pico en los jóvenes; el hambre, no", subtitle = "España, hombres de más en causas no violentas, por edad (barras grises, con intervalo del 90 %)", x = "Edad", y = "Hombres de más", caption = "Fuente: INE, Movimiento natural de la población. Script 142.") +
  theme_minimal(base_size = 12) + theme(legend.position = "top", panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(), strip.text = element_text(face = "bold"), plot.title.position = "plot")
ggsave("figures/09_international/spain_hunger_age_profile.png", gp5, width = 9.5, height = 7, bg = "white", dpi = 140); cat("figure written\n")
