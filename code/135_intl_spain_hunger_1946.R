# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 135. Spain 1940-1942: the hunger ratio R tested with a second hunger, 1946,
#      when there was little violence
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# R = (relative excess of men) / (relative excess of women), same age (118). The
# violence of 1940-1942 rests on the R of 1939-1940 holding in 1941-1942. 134
# found that 1946 was another year of hunger, and that the normal sex ratio had
# changed by 1943. Two uses of that:
#
# 1. R in 1946. Expected deaths of 1946: geometric mean of 1945 and 1947 (same
#    list of causes, no trend to carry); or a log-linear trend through
#    1943-1945 and 1947-1950. Sets of causes A-F as in 118, and C and F without
#    tuberculosis, which was falling fast, faster in women.
# 2. The same R in 1939-1940 and 1941-1942 with three normal levels: "common"
#    (118; the pre-war one), "between" (log-linear from 1933-1935 to
#    1943-1945; MAIN, the one that agrees with 134) and "after" (the level of
#    1943-1945 already in 1940).
# 3. R shared by 1939-1940 and 1946: the value that makes rm - R rf closest to
#    zero in both, weighted by its variance.
# 4. Violence 1940-1942 = registered + hidden as in 118, with each R.
#
# 90 % intervals, 2,000 draws: Poisson deaths and a shock per year common to
# the sexes and ages (residuals of 1926-1935 around the trend), and for
# "common" the error of the trend. Where the women hardly rose the ratio has no
# upper limit, so the interval of R is the set of values with rm - R rf
# compatible with zero (Fieller), cut at 10.
#
# input  data_input/reference/: spain_ine_deaths_cause_sex_agegroup_national_1926-1932.csv, _1933-1946.csv, _1947-1950.csv,
#        spain_ine_deaths_province_sex_age_cause_1933-1940.csv (1934), spain_ine_deaths_province_sex_1926-1946.csv
#        output/tables: intl_spain_hunger_violence_national.csv, intl_spain_hunger_violence_1940_1942.csv (97), intl_spain_violence_1940_1942_ratio.csv,
#        intl_spain_hunger_ratio_causes.csv, intl_spain_hunger_ratio_transport.csv (118)
# output output/tables/intl_spain_hunger_ratio_1946.csv, intl_spain_violence_1940_1942_hunger_1946.csv,
#        intl_spain_violence_1940_1942_main.csv (used by 113 and 119)
#        figures/09_international/spain_hunger_1946.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse))
options(width = 220, dplyr.summarise.inform = FALSE); set.seed(135)
nsim <- 2000; base <- 1933:1935; pre <- 1926:1935; cap <- 10
ref <- function(f, ...) suppressWarnings(read_csv(paste0("data_input/reference/", f), show_col_types = FALSE, progress = FALSE, ...))
tab <- function(f, ...) read_csv(paste0("output/tables/", f), show_col_types = FALSE, ...)
ci <- function(v) unname(quantile(v, c(0.05, 0.95), na.rm = TRUE)); cy <- as.character
show <- function(d, k = 2) print(as.data.frame(d |> mutate(across(where(is.numeric), ~ round(.x, k)))), row.names = FALSE)

# data: deaths by year, sex, age and block of causes (blocks of 118; "t" is tuberculosis, inside its block b) ---------
band <- function(a) { n <- suppressWarnings(as.integer(sub("[-+].*", "", a))); case_when(grepl("m$|^<", a) | a == "unknown" ~ "other", n %in% 15:44 ~ "15-44", n %in% 45:59 ~ "45-59", .default = "other") }
rest <- function(n, b, tb) case_when(n %in% tb ~ "t", n %in% c(20, 29) ~ "a", n %in% b ~ "b", n %in% 26:28 ~ "c", n %in% c(22, 24, 25, 32, 33) ~ "d", n %in% 35:36 ~ "maternal", n == 40 ~ "suicide", .default = "e")
block <- function(y, n) case_when(y <= 1930 ~ case_when(n %in% 31:32 ~ "maternal", n == 35 ~ "violent", n == 36 ~ "suicide", n == 38 ~ "f", .default = "e"),
                                  y <= 1940 ~ case_when(n == 43 ~ "f", n %in% 41:42 ~ "violent", .default = rest(n, c(1:3, 13, 14, 37), 10:11)),
                                  .default = case_when(n == 44 ~ "f", n %in% 41:43 ~ "violent", .default = rest(n, c(1, 8, 11, 13, 14, 37), 6:7)))
sets <- list(A = "a", B = c("a", "b", "t"), C = c("a", "b", "t", "c"), D = c("a", "b", "t", "c", "d"), E = c("a", "b", "t", "c", "d", "e"), F = c("a", "b", "t", "c", "d", "e", "f"),
             `C-TB` = c("a", "b", "c"), `F-TB` = c("a", "b", "c", "d", "e", "f"))
set_lab <- c(A = "A. Carencias y diarrea", B = "B. A + infecciones y tuberculosis", C = "C. B + respiratorias", D = "D. C + corazón, nefritis, digestivas", E = "E. Todas las naturales", F = "F. E + mal definidas",
             `C-TB` = "C sin tuberculosis", `F-TB` = "F sin tuberculosis")
nat <- map(c("1926-1932", "1933-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_cause_sex_agegroup_national_", y, ".csv"), col_types = cols(cause_no = "c", note = "c"))) |> list_rbind() |>
  filter(sex != "both", cause_no != "total", age_group != "total", year != 1934) |> transmute(year, n = as.integer(cause_no), sex, age = band(age_group), d = deaths)
x34 <- as_tibble(data.table::fread("data_input/reference/spain_ine_deaths_province_sex_age_cause_1933-1940.csv", encoding = "UTF-8", colClasses = list(character = "province_code"),
                                   select = c("year", "province_code", "cause", "sex", "age_group", "deaths"))) |>
  filter(year == 1934, province_code == "00", sex != "both", age_group != "total") |> transmute(year, n = as.integer(cause), sex, age = band(age_group), d = deaths)
x <- bind_rows(nat, x34) |> filter(age != "other") |> mutate(b = block(year, n), g = paste(sex, age)); stopifnot(setequal(unique(x$year), 1926:1950))
gs <- c("male 15-44", "female 15-44", "male 45-59", "female 45-59"); X3 <- xtabs(d ~ g + b + year, x)[gs, , ]
Ds <- map(sets, \(s) apply(X3[, s, , drop = FALSE], c(1, 3), sum))     # group x year
allsex <- ref("spain_ine_deaths_province_sex_1926-1946.csv", col_types = cols(province_code = "c")) |> filter(!is.na(province_code), !grepl("+", province_code, fixed = TRUE), sex != "total") |>
  summarise(d = sum(deaths), .by = c(year, sex)) |> pivot_wider(names_from = sex, values_from = d) |> arrange(year)
La <- t(log(as.matrix(allsex[allsex$year %in% pre, c("male", "female")])))[c(1, 2, 1, 2), ]; dimnames(La) <- list(gs, pre)

# shocks: residuals of 1926-1935 around the trend, redrawn by year, all groups together --------------------------------
tt <- pre - 1930.5; res <- function(L) t(apply(L, 1, \(v) resid(lm(v ~ tt)))) * sqrt(10 / 8); ES <- res(log(Ds$F[, cy(pre)])); EA <- res(La)
slope <- apply(La, 1, \(v) coef(lm(v ~ tt))[[2]])
yall <- 1933:1950; SH <- array(ES[, sample(10, length(yall) * nsim, TRUE)], c(4, length(yall), nsim), list(gs, yall, NULL))
kb <- array(EA[, sample(10, 10 * nsim, TRUE)], c(4, 10, nsim)); dslope <- apply(kb, 3, \(m) m %*% tt) / sum(tt^2)       # 4 x nsim
# relative excess of a year: point (sim = FALSE) or draws; D group x year
rel <- function(D, y, how, sim = FALSE) {
  k <- if (sim) nsim else 1; d <- function(t) matrix(if (sim) rpois(4 * nsim, D[, cy(t)]) * exp(SH[, cy(t), ]) else D[, cy(t)], 4)
  m <- function(yy) Reduce(`+`, map(yy, d)) / length(yy); gm <- function(yy) Reduce(`+`, map(yy, \(t) log(d(t)))) / length(yy)
  E <- switch(how, common = log(m(base)) + (y - 1934) * (slope + if (sim) dslope else 0), between = log(m(base)) + (log(m(1943:1945)) - log(m(base))) * (y - 1934) / 10, after = log(m(1943:1945)),
              neighbours = gm(c(1945, 1947)), trend = { u <- c(1943:1945, 1947:1950); v <- u - mean(u); gm(u) + (y - mean(u)) * Reduce(`+`, map2(u, v, \(t, w) w * log(d(t)))) / sum(v^2) })
  dimnames(E) <- list(gs, NULL); list(E = exp(E), r = `rownames<-`(d(y) / exp(E) - 1, gs), X = `rownames<-`(d(y) - exp(E), gs))
}
rg <- seq(0, cap, 0.01); rk <- seq(0, cap, 0.05)   # fine grid for the point, coarse for the intervals
pooled <- function(D, y, how, a, sim) {   # several years: summed excess over summed expected
  z <- map(y, \(t) rel(D, t, how, sim)); g <- paste(c("male", "female"), a); f <- function(i) Reduce(`+`, map(z, \(k) k$X[i, ])) / Reduce(`+`, map(z, \(k) k$E[i, ])); list(rm = f(g[1]), rf = f(g[2])) }
fieller <- function(m, f) { ok <- map_lgl(rk, \(R) { v <- m - R * f; mean(v <= 0) >= 0.05 & mean(v >= 0) >= 0.05 }); if (any(ok)) range(rk[ok]) else c(NA, NA) }
bl <- c("common", "between", "after"); per <- list(`1939-40` = 1939:1940, `1941-42` = 1941:1942, `1946` = 1946)
gr <- expand_grid(set = names(sets), age = c("15-44", "45-59"), bind_rows(expand_grid(period = c("1939-40", "1941-42"), how = bl), tibble(period = "1946", how = c("neighbours", "trend"))))
RL <- pmap(gr, \(set, age, period, how) { p <- pooled(Ds[[set]], per[[period]], how, age, FALSE); s <- pooled(Ds[[set]], per[[period]], how, age, TRUE); q <- fieller(s$rm, s$rf)
  list(row = tibble(set, age, period, baseline = how, rm = p$rm, rm_lo = ci(s$rm)[1], rm_hi = ci(s$rm)[2], rf = p$rf, rf_lo = ci(s$rf)[1], rf_hi = ci(s$rf)[2], R = ifelse(p$rf > 0.01, p$rm / p$rf, NA), lo = q[1], hi = q[2]), s = s) })
Rt <- map_dfr(RL, "row"); names(RL) <- with(gr, paste(set, age, period, how, sep = "|")); write_csv(Rt, "output/tables/intl_spain_hunger_ratio_1946.csv")
r118 <- bind_rows(tab("intl_spain_hunger_ratio_causes.csv") |> filter(provinces == "Todas", years == "1939-1940"), tab("intl_spain_hunger_ratio_transport.csv") |> filter(test == "national", years == "1941-1942")) |>
  filter(factor %in% c("common", "between")) |> transmute(set, age, baseline = factor, period = ifelse(years == "1939-1940", "1939-40", "1941-42"), R118 = rm / rf)
ck <- inner_join(Rt |> mutate(r = rm / rf), r118, by = c("set", "age", "baseline", "period")) |> filter(baseline == "common" | set == "F")   # "between" in 118 has one factor, that of set F, for every set; here each set has its own
cat("R against 118:", nrow(ck), "cells, largest difference", signif(max(abs(ck$r - ck$R118)), 2), "\n"); stopifnot(nrow(ck) == 28, max(abs(ck$r - ck$R118)) < 0.01)
fm <- function(R, lo, hi) sprintf("%s (%.1f-%s)", ifelse(is.na(R), "--", sprintf("%.1f", R)), lo, ifelse(hi >= cap, ">10", sprintf("%.1f", hi)))
cat("\n== R by causes, period and baseline ==\n"); print(as.data.frame(Rt |> mutate(v = fm(R, lo, hi), k = paste(period, baseline)) |> select(age, set, k, v) |> pivot_wider(names_from = k, values_from = v) |> arrange(age)), row.names = FALSE)
cat("\n== relative excess, 1946 ==\n"); show(Rt |> filter(period == "1946"), 3)

# 3. one R for 1939-1940 and 1946 ---------------------------------------------------------------------------------------
one <- function(set, how, h46, age = "15-44") {
  a <- RL[[paste(set, age, "1939-40", how, sep = "|")]]; b <- RL[[paste(set, age, "1946", h46, sep = "|")]]
  l <- map_dbl(rg, \(R) (a$row$rm - R * a$row$rf)^2 / var(a$s$rm - R * a$s$rf) + (b$row$rm - R * b$row$rf)^2 / var(b$s$rm - R * b$s$rf)); i <- which.min(l)
  tibble(set, baseline = how, base46 = h46, R = rg[i], lo = min(rg[l <= l[i] + 2.706]), hi = max(rg[l <= l[i] + 2.706]), chi2_equal = l[i], p_equal = pchisq(l[i], 1, lower.tail = FALSE)) }
P1 <- pmap_dfr(expand_grid(set = names(sets), how = c("common", "between"), h46 = c("neighbours", "trend")), one); cat("\n== one R for 1939-1940 and 1946, 15-44 ==\n"); show(P1)

# 4. violence 1940-1942 ---------------------------------------------------------------------------------------------------
v97 <- tab("intl_spain_hunger_violence_national.csv") |> filter(grepl("joint", ages), year %in% 1940:1942) |> arrange(year); den <- v97$s * v97$denom; Vreg <- sum(v97$V_reg)
su <- X3["male 15-44", "suicide", cy(1940:1942)] - mean(X3["male 15-44", "suicide", cy(base)])
hid <- function(how, sim) { z <- map(1940:1942, \(t) rel(Ds$F, t, how, sim)); list(xs = map2(z, su, \(k, u) k$X["male 15-44", ] + u), h = map(z, \(k) k$r["female 15-44", ] * k$E["male 15-44", ])) }
HP <- map(set_names(bl), hid, sim = FALSE); HS <- map(set_names(bl), hid, sim = TRUE)
dV <- rnorm(nsim, 0, 1.15 * sqrt(sum(X3[c("male 15-44", "male 45-59"), "violent", cy(1940:1942)])))   # noise of the registered violence, as in 118
Htot <- tab("intl_spain_hunger_violence_1940_1942.csv")$H_total[1]; hf <- function(z, r) sapply(1:3, \(i) pmax(z$xs[[i]] - r * z$h[[i]], 0) / den[i])
viol <- function(how, R, dr) { p <- sum(hf(HP[[how]], R)); q <- rowSums(hf(HS[[how]], dr)); tibble(violence = Vreg + p, lo = ci(Vreg + dV + q)[1], hi = ci(Vreg + dV + q)[2], hidden = p, hidden_lo = ci(q)[1], hidden_hi = ci(q)[2], other_men = Htot - Vreg - p) }
spl <- function(R, lo, hi) pmax(0, ifelse(runif(nsim) < 0.5, R - abs(rnorm(nsim)) * (R - lo) / 1.645, R + abs(rnorm(nsim)) * (hi - R) / 1.645))   # draws of R from its interval
own <- pmap_dfr(expand_grid(period = c("1939-40", "1941-42"), set = c("A", "C", "C-TB", "E", "F"), how = bl), \(period, set, how) { z <- RL[[paste(set, "15-44", period, how, sep = "|")]]
  bind_cols(tibble(R_from = period, set, baseline = how, R = z$row$R), viol(how, z$row$R, ifelse(z$s$rf > 0.01, z$s$rm / z$s$rf, NA))) })
oth <- bind_rows(P1 |> filter(set %in% c("A", "C", "C-TB")) |> transmute(R_from = paste("1939-40 + 1946", base46), set, baseline, R, lo, hi),
                 Rt |> filter(age == "15-44", period == "1946", set == "A") |> transmute(R_from = paste("1946", baseline), set, R, lo, hi) |> cross_join(tibble(baseline = bl)))
Vt <- bind_rows(own, bind_cols(oth |> select(-lo, -hi), pmap_dfr(list(oth$baseline, oth$R, oth$lo, oth$hi), \(b, R, lo, hi) viol(b, R, spl(R, lo, hi)))))
v118 <- tab("intl_spain_violence_1940_1942_ratio.csv") |> filter(R_from == "1939-1940", set == "C", provinces == "Todas", factor == "common"); k <- own |> filter(R_from == "1939-40", set == "C", baseline == "common")
cat("\nagainst 118:", round(c(k$violence, v118$violence, k$lo, v118$lo, k$hi, v118$hi)), "\n"); stopifnot(abs(k$violence - v118$violence) < 1, abs(k$lo - v118$lo) < 1000, abs(k$hi - v118$hi) < 1000)
cat("\n== violence 1940-1942 (registered", round(Vreg), ") ==\n"); show(Vt |> mutate(across(violence:other_men, round)))
Rs <- c(0.8, 1.3, 1.4, 1.6, 1.8, 2, 2.2, 2.4, 2.8); cat("\nviolence by R:\n"); print(sapply(set_names(bl), \(b) sapply(set_names(Rs), \(R) round(Vreg + sum(hf(HP[[b]], R))))))
cat("hidden by year, main (between, C):", round(hf(HP$between, own$R[own$R_from == "1939-40" & own$set == "C" & own$baseline == "between"])), "| men 15-44 in the change of the normal level, 1940-1942:", round(sum((map_dbl(HP$common$xs, 1) - map_dbl(HP$between$xs, 1)) / den)), "\n")
cat("expected men and women 15-44, 1940-1942, by baseline:\n"); print(sapply(bl, \(b) sapply(1940:1942, \(t) round(rel(Ds$F, t, b)$E[1:2, ]))))
write_csv(Vt, "output/tables/intl_spain_violence_1940_1942_hunger_1946.csv")

# main estimate, for 113 and 119: baseline "between", R of 1939-1940 in the causes linked to hunger -----------------------
mn <- own |> filter(R_from == "1939-40", set == "C", baseline == "between")
top <- tab("intl_spain_violence_1940_1942_ratio.csv") |> filter(provinces == "regresión entre provincias", R_from == "1941-1942") |> pull(violence)   # high end: R between provinces, 1941-1942, pre-war level
y15 <- sapply(1:3, \(i) HP$between$xs[[i]] - mn$R * HP$between$h[[i]]); fa <- sapply(1940:1942, \(t) rel(Ds$F, t, "between")$E[1:2, ] / rel(Ds$F, t, "common")$E[1:2, ])
write_csv(tibble(year = 1940:1942, factor_male = fa[1, ], factor_female = fa[2, ], hidden_men_1544 = y15, hidden_year = y15 / den) |> cross_join(mn |> select(R, violence:other_men)) |> mutate(high_other = top), "output/tables/intl_spain_violence_1940_1942_main.csv")
cat("\nmain:", round(mn$violence), "(", round(mn$lo), "-", round(mn$hi), ") | high end with other assumptions", round(top), "| hidden men 15-44 by year, not scaled:", round(y15), "| with the pre-war level:",
    round(sapply(1:3, \(i) HP$common$xs[[i]] - k$R * HP$common$h[[i]])), "\n")

# figure -------------------------------------------------------------------------------------------------------------------
hc <- 8; pl <- c(`1939-40` = "1939–40", `1941-42` = "1941–42", `1946` = "1946"); cl <- c(`1939–40` = "#7f1d1d", `1941–42` = "#2a78d6", `1946` = "#e07b39")
fd <- Rt |> filter(baseline %in% c("between", "trend"), set %in% c("A", "C", "C-TB", "E", "F")) |> mutate(p = factor(pl[period], rev(pl)), lab = factor(set_lab[set], rev(set_lab)), age = paste(sub("-", "–", age), "años"), up = hi > hc, hi = pmin(hi, hc), R = ifelse(R > hc, NA, R))
p1 <- ggplot(fd, aes(R, lab, colour = p)) + geom_vline(xintercept = 1, linetype = "dashed", colour = "grey50") + geom_linerange(aes(xmin = lo, xmax = hi), linewidth = 0.9, position = position_dodge(width = 0.65)) +
  geom_point(size = 2.4, position = position_dodge(width = 0.65), na.rm = TRUE) + facet_wrap(~age, ncol = 1) + scale_colour_manual(values = cl, breaks = pl, name = NULL) + coord_cartesian(xlim = c(0, hc)) +
  labs(title = "R en tres momentos de hambre", subtitle = "Cuántas veces más subieron las muertes de los hombres que las de las mujeres.\nBarras: intervalo del 90 %, cortado en 8", x = "R", y = NULL) +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), strip.text = element_text(face = "bold"), plot.title.position = "plot")
bn <- c(common = "El de antes de la guerra", between = "Cambio gradual, 1934–44 (principal)", after = "El de 1943–45 desde 1940"); bc <- set_names(c("#8a8a8a", "#7f1d1d", "#2a78d6"), bn)
cv <- expand_grid(b = bl, R = seq(0.8, 3, 0.05)) |> mutate(v = map2_dbl(b, R, \(b, R) Vreg + sum(hf(HP[[b]], R))), b = factor(bn[b], bn))
pt <- own |> filter(R_from == "1939-40", set == "C") |> mutate(b = factor(bn[baseline], bn))
p2 <- ggplot(cv, aes(R, v / 1000, colour = b)) + geom_hline(yintercept = Vreg / 1000, linetype = "dashed", colour = "grey50") + annotate("text", x = 0.8, y = Vreg / 1000 - 0.7, label = "Registrado como violento", hjust = 0, size = 3.4, colour = "grey30") +
  geom_line(linewidth = 0.9) + geom_linerange(data = pt, aes(y = violence / 1000, ymin = lo / 1000, ymax = hi / 1000), linewidth = 0.8) + geom_point(data = pt, aes(y = violence / 1000), size = 3) +
  scale_colour_manual(values = bc, name = "Nivel normal") + guides(colour = guide_legend(nrow = 3)) + labs(title = "Violencia de 1940–42 según R y el nivel normal (miles)", subtitle = "Puntos: R medido en 1939–40 con cada nivel, e intervalo del 90 %", x = "R a los 15–44 años", y = NULL) +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), plot.title.position = "plot")
ggsave("figures/09_international/spain_hunger_1946.png", patchwork::wrap_plots(p1, p2), width = 13, height = 7, bg = "white", dpi = 150); cat("figure written\n")
