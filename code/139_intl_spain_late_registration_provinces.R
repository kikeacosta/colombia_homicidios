# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 139. Spain 1940-1961: deaths of the war registered late, by province (report, 4.6)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 113 has them for the country only. By province the war deaths are printed apart
# until 1940; in 1941-1950 they are inside cause 43, "other violent or accidental
# deaths", with the judicial executions and the accidents.
#
# 1. what is known in 1941-1950: cause 43 of each province (men), and for the
#    country the war deaths and executions, so also the accidents (the rest).
#    share_p = part of the country's accidents of men that falls in province p,
#    from 1933-1935 and 1948-1950 (their mean; the war deaths left in 1948-1950
#    are taken out with their pattern of 1941-1946). Then
#        w_p = max(0, cause43_p - a share_p),   a such that sum(w_p) = war + executions
#    Years are pooled in 1941-42 and 1943-46. In 1947-50 the war deaths are too few to
#    be seen above the accidents (test below): they take the pattern of 1941-46.
# 2. blind test: in 1939 and 1940 the war deaths and executions by province are
#    known. They are hidden inside the accidents, as in 1941, and estimated. Again
#    with the war deaths and executions scaled down to their weight in each period, and
#    with the pattern of the year before. The intervals are checked there too.
# 3. executions: their provincial pattern of 1940 (known), never above w_p; the rest
#    of w_p is war. Test: executions of 1940 from the pattern of 1939. Other rules:
#    the same share everywhere.
# 4. L_p (deaths of the war registered after 1939), with the two rules of 113:
#      low  = war deaths of 1940 (known) + 1941-1950 (estimated) + 1951-1961 (country
#             total, with the pattern of 1941-1950)
#      high = registered violence of 1940-1946 - executions + war deaths of 1947-1961
#    floor of the war in p = registered as violent in 1936-1939 (known) + L_p low.
#    violence of the war in p = basic estimator (80), scaled to the country without
#    hunger (132), + L_p. The hunger of each province apart is unstable (132).
#    Intervals: the shares are drawn with the error seen between 1933-35 and
#    1948-50 and in the blind test, and the deaths as Poisson.
# 5. against Salas: his war wounds by province, less those registered in 1936-1939,
#    are his late registrations. He has the same source, so it tests the sharing out,
#    not the registry. For the country it says where the gap with him lies.
#    His executions "in the Nationalist zone" in the 14 provinces that were Republican until
#    1938-39 are set against the judicial executions registered there in 1939-1946: they
#    match, so his figure for the war holds executions of the postwar years.
#
# input  data_input/reference: spain_ine_deaths_province_sex_age_cause_1933-1940.csv,
#        spain_ine_deaths_province_cause_sex_1933-1942.csv, spain_ine_deaths_province_cause44_sex_*.csv,
#        spain_ine_deaths_violent_causes_detailed_national_*.csv, spain_literature_deaths_province.csv
#        output/tables: intl_spain_late_registration.csv and _bounds.csv (113), intl_spain_state_space.csv (87), intl_spain_hunger_violence_1940_1942.csv (97),
#        intl_spain_violence_1936_1939_provinces.csv (132), intl_spain_excess_male_1936-1946.csv (80)
# output output/tables/intl_spain_late_registration_provinces.csv, _provinces_test.csv, _provinces_salas.csv, _salas_gap.csv, _salas_executions.csv, _salas_postwar.csv
#        figures/09_international/spain_late_registration_provinces.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse))
options(width = 200, dplyr.summarise.inform = FALSE); set.seed(139); nsim <- 2000
ref <- function(f) read_csv(paste0("data_input/reference/", f), show_col_types = FALSE, col_types = cols(.default = "c")) |> mutate(across(any_of(c("year", "deaths")), as.numeric))
tab <- function(f) read_csv(paste0("output/tables/intl_spain_", f, ".csv"), show_col_types = FALSE, col_types = cols(.default = "?")) |> mutate(across(any_of("province_code"), ~ sprintf("%02d", as.integer(.x))))
ci <- function(v) unname(quantile(v, c(0.05, 0.95)))

# data ---------------------------------------------------------------------------
names80 <- tab("excess_male_1936-1946") |> distinct(province_code, province); P <- sort(names80$province_code); stopifnot(length(P) == 50)
vec <- function(d, v = "deaths") { x <- d[[v]][match(P, d$province_code)]; stopifnot(!anyNA(x)); x }
known <- ref("spain_ine_deaths_province_cause_sex_1933-1942.csv") |> filter(item %in% 196:198, province_code %in% P)             # war, killings of civilians, executions
c42 <- ref("spain_ine_deaths_province_sex_age_cause_1933-1940.csv") |> filter(age_group == "total", cause == "42", province_code %in% P)
c43 <- map(c("1941-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_province_cause44_sex_", y, ".csv"))) |> list_rbind() |> filter(cause_no == "43")
det <- map(c("1941-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_violent_causes_detailed_national_", y, ".csv"))) |> list_rbind() |>
  filter(group %in% c("war", "execution"), sex != "both") |> summarise(n = sum(deaths), .by = c(year, sex, group))
kn <- function(y, i, s) known |> filter(year %in% y, item %in% i, sex %in% s) |> summarise(deaths = sum(deaths), .by = province_code) |> vec()
nat <- function(y, g, s = "male") sum(det$n[det$year %in% y & det$group %in% g & det$sex %in% s])
D43 <- function(y) c43 |> filter(year == y, sex == "male") |> vec()
D <- sapply(as.character(1941:1950), \(y) D43(as.numeric(y)))
acc <- sapply(as.character(1933:1940), \(y) vec(c42 |> filter(year == as.numeric(y), sex == "male")) - kn(as.numeric(y), 196:198, "male"))   # accidents of men, known
stopifnot(all(acc >= 0))

# 1. method ----------------------------------------------------------------------
share <- function(x) x / sum(x)
split_out <- function(d, W, s) {                        # deaths above the accidents, adding up to W
  r <- sort(d / s); f <- \(a) sum(pmax(d - a * s, 0)) - W
  a <- uniroot(f, c(0, max(r)), tol = 1e-9)$root; pmax(d - a * s, 0) }
s0 <- share(rowSums(acc[, c("1933", "1934", "1935")])); y3 <- as.character(1948:1950); d3 <- rowSums(D[, y3])
d46 <- rowSums(D[, as.character(1941:1946)]); W46 <- nat(1941:1946, c("war", "execution")); W3 <- nat(1948:1950, c("war", "execution"))
s1 <- s0; for (i in 1:50) s1 <- share(pmax(d3 - W3 * share(split_out(d46, W46, (s0 + s1) / 2)), 1))
sh <- (s0 + s1) / 2
cat("accidents by province, 1933-35 against 1948-50: r =", round(cor(s0, s1), 3), "| misplaced", round(100 * sum(abs(s0 - s1)) / 2, 1), "%\n")

# 2. blind test --------------------------------------------------------------------
per <- list(`1941-1942` = 1941:1942, `1943-1946` = 1943:1946, `1947-1950` = 1947:1950)
W <- sapply(per, \(y) nat(y, c("war", "execution"))); DD <- sapply(per, \(y) rowSums(D[, as.character(y)])); weight <- W / (colSums(DD) - W)
err <- function(e, t) tibble(correlation = cor(e, t), spearman = cor(e, t, method = "spearman"), misplaced = sum(abs(e - t)) / 2 / sum(t))
test <- expand_grid(year = c("1939", "1940"), case = c("as it was", names(per)), shares = c("1933-1935", "main")) |> pmap(\(year, case, shares) {
  t <- kn(as.numeric(year), 196:198, "male"); a <- acc[, year]; if (case != "as it was") t <- t * weight[[case]] * sum(a) / sum(t)
  tibble(year, case, shares, ratio = sum(t) / sum(a)) |> bind_cols(err(split_out(a + t, sum(t), if (shares == "main") sh else s0), t),
    misplaced_equal = sum(abs(mean(t) - t)) / 2 / sum(t)) }) |> list_rbind()
prev <- tibble(year = "1940", case = "pattern of 1939, as in 1947-1950", shares = "none", ratio = NA) |> bind_cols(err(kn(1939, 196:198, "male") * sum(kn(1940, 196:198, "male")) / sum(kn(1939, 196:198, "male")), kn(1940, 196:198, "male")))
test <- bind_rows(test, prev)
pat <- function(tot, w, p) { x <- pmin(tot * p / sum(p), w); for (i in 1:200) { r <- tot - sum(x); if (r < 1e-6) break; q <- p * (x < w - 1e-9); if (sum(q) == 0) q <- w - x; x <- pmin(x + r * q / sum(q), w) }; x }  # executions, capped
e39 <- kn(1939, 198, "male"); e40 <- kn(1940, 198, "male"); w40 <- kn(1940, 196:198, "male")
test_ex <- bind_rows(tibble(rule = "pattern of the year before") |> bind_cols(err(pat(sum(e40), w40, e39), e40)), tibble(rule = "same share everywhere") |> bind_cols(err(w40 * sum(e40) / sum(w40), e40)))
write_csv(bind_rows(test |> mutate(test = "war deaths and executions, all together"), test_ex |> transmute(test = "executions of 1940 inside them", shares = rule, correlation, spearman, misplaced)) |> relocate(test), "output/tables/intl_spain_late_registration_provinces_test.csv")
cat("\n== blind test ==\n"); print(as.data.frame(test |> mutate(across(where(is.numeric), ~ round(.x, 2)))), row.names = FALSE); print(as.data.frame(test_ex))

# 3-4. L by province -----------------------------------------------------------------
vb <- tab("late_registration_bounds") |> filter(bound != "ceiling"); lt <- read_csv("output/tables/intl_spain_late_registration.csv", show_col_types = FALSE)
lw <- function(y, g) sum(lt[[g]][lt$year %in% y], na.rm = TRUE)
both <- c("male", "female"); war40 <- kn(1940, 196, both); ex40 <- kn(1940, 198, both)
Vy <- function(y) tab("state_space") |> filter(year %in% y) |> summarise(deaths = sum(violent_reg), .by = province_code) |> vec()                # registered as violent
V42 <- Vy(1940:1942); v42 <- (tab("hunger_violence_1940_1942") |> filter(grepl("joint", ages)))$V_reg; stopifnot(abs(v42 / sum(V42) - 1) < 0.01); V <- V42 * v42 / sum(V42) + Vy(1943:1946)   # to the total of 97, as in 113
h36 <- tab("violence_1936_1939_provinces"); reg36 <- Vy(1936:1939)   # homicide, war and executions
H <- vec(h36, "H_80") * (vb$war[1] - vb$L[1]) / sum(h36$H_80)
up <- sapply(names(per), \(p) sapply(c("war", "execution"), \(g) nat(per[[p]], g, both) / nat(per[[p]], g)))          # the few women follow the men
run <- function(DD, s, e = e40, rule = "pattern") {
  w <- sapply(names(per)[1:2], \(p) split_out(DD[, p], W[[p]], s)); w <- cbind(w, `1947-1950` = W[[3]] * share(rowSums(w)))
  ex <- sapply(names(per), \(p) { tot <- nat(per[[p]], "execution"); if (rule == "pattern") pat(tot, w[, p], e) else w[, p] * tot / W[[p]] })
  war <- (w - ex) %*% diag(up["war", ]); ex <- ex %*% diag(up["execution", ])
  l50 <- rowSums(war); after <- war[, 3] + lw(1951:1961, "war") * share(l50)
  list(w = w, war4146 = war[, 1] + war[, 2], after = after, exec = ex40 + ex[, 1] + ex[, 2], low = war40 + war[, 1] + war[, 2] + after) }
m <- run(DD, sh)
high <- function(r) V - r$exec + r$after
stopifnot(abs(sum(m$low) - vb$L[1]) < 1, abs(sum(high(m)) - vb$L[2]) < 1)                                      # the country of 113
cat("\nsum of the provinces, low and high:", round(sum(m$low)), round(sum(high(m))), "| 113:", round(vb$L), "| provinces with high below low:", sum(high(m) < m$low), "\n")

# error of the shares: spread of the log ratio of the accidents over the shares used, less its Poisson part, in 1939-40 and between 1933-35 and 1948-50
sdl <- function(n, s) { e <- sum(n) * s; sqrt(max(0, weighted.mean((n / e - 1)^2 - 1 / e, e))) }
tau <- c(`1933-1935` = sdl(rowSums(acc[, c("1933", "1934", "1935")]), sh), `1939-1940` = sdl(rowSums(acc[, c("1939", "1940")]), sh))
cat("error of the shares:", paste(names(tau), round(tau, 2)), "\n")
tau_m <- max(tau)                                  # the larger: the accidents of 1941-46 may also hold violence, as in 1939-40
cover <- expand_grid(year = c("1939", "1940"), p = names(per)[1:2]) |> pmap(\(year, p) { t <- kn(as.numeric(year), 196:198, "male"); a <- acc[, year]; t <- t * weight[[p]] * sum(a) / sum(t)
  z <- apply(replicate(400, { d <- rpois(50, a + t); split_out(d, sum(t) * sum(d) / sum(a + t), share(sh * exp(rnorm(50, 0, tau_m)))) }), 1, ci); tibble(year, p, covered = mean(t >= z[1, ] - 1 & t <= z[2, ] + 1), deaths_covered = sum(t[t >= z[1, ] - 1 & t <= z[2, ] + 1]) / sum(t)) }) |> list_rbind()
cat("90 % intervals in the blind test:\n"); print(as.data.frame(cover))
sims <- replicate(nsim, { d <- DD; d[] <- rpois(length(DD), DD); for (p in names(per)) d[, p] <- d[, p] * (sum(DD[, p]) / sum(d[, p]))
  r <- run(d, share(sh * exp(rnorm(50, 0, tau_m))), e40 * exp(rnorm(50, 0, 0.5))); c(r$low, r$war4146) }); q <- apply(sims, 1, ci)
alt <- run(DD, sh, rule = "same"); alt0 <- run(DD, s0)
reg196 <- kn(1936:1939, 196, both)
o <- tibble(province_code = P, province = names80$province[match(P, names80$province_code)], war_1940 = war40, war_1941_1946 = m$war4146, war_1947_1961 = m$after, late_low = m$low, late_lo90 = q[1, 1:50], late_hi90 = q[2, 1:50],
            late_low_same_share = alt$low, late_low_prewar_accidents = alt0$low, executions_1940_1946 = m$exec, registered_1940_1946 = V, late_high = pmax(high(m), m$low),
            registered_1936_1939 = reg36, floor_war = reg36 + late_low, violence_1936_1939 = H, war_low = H + late_low, war_high = H + late_high, postwar_registered_low = V - (late_high - m$after), postwar_registered_high = V - (late_low - m$after), rise = late_low / reg36)
stopifnot(abs(sum(o$floor_war) - vb$war_floor[1]) < 1, abs(sum(o$war_low) - vb$war[1]) < 1, abs(sum(o$war_high) - vb$war[2]) < 1)
write_csv(o, "output/tables/intl_spain_late_registration_provinces.csv")
cat("\n== provinces, by late registrations ==\n"); print(as.data.frame(o |> arrange(-late_low) |> select(-province_code, -starts_with("postwar")) |> mutate(rise = round(100 * rise), across(where(is.numeric), round))), row.names = FALSE)
cat("first ten:", round(100 * sum(sort(o$late_low, TRUE)[1:10]) / sum(o$late_low)), "% | correlation of the war by province before and after:", round(cor(o$registered_1936_1939, o$floor_war), 3), "| other rules (misplaced): same share", round(100 * sum(abs(alt$low - m$low)) / 2 / sum(m$low), 1), "%, pre-war accidents", round(100 * sum(abs(alt0$low - m$low)) / 2 / sum(m$low), 1), "%\n")

# 5. Salas ---------------------------------------------------------------------------
lit <- ref("spain_literature_deaths_province.csv") |> mutate(value = as.numeric(value), province = recode(province, Alava = "Álava", Avila = "Ávila")) |> inner_join(names80, by = "province")
ops <- lit |> filter(source_short == "Salas1977_military_ops") |> vec("value"); exn <- lit |> filter(source_short == "Salas1977_exec_nationalist_zone") |> vec("value")
sal <- tibble(province_code = P, province = o$province, salas_war = ops, registered_1936_1939 = reg196, salas_late = ops - reg196, late_low = o$late_low, with_late = reg196 + o$late_low, ratio_before = reg196 / ops, ratio_after = with_late / ops)
write_csv(sal, "output/tables/intl_spain_late_registration_provinces_salas.csv")
stopifnot(sum(ops) == 136913); ins <- sal$salas_late >= o$late_lo90 & sal$salas_late <= o$late_hi90; cat("late registrations of Salas inside our 90 % interval:", sum(ins), "provinces; outside:", sal$province[!ins], "\n")
lg <- function(a, b) sqrt(weighted.mean(log(pmax(a, 1) / b)^2, b))
cat("\n== war wounds: Salas", sum(ops), "| registered 1936-39", sum(reg196), "| + late", round(sum(sal$with_late)), "\n")
cat("late, ours against Salas less 1936-39: r =", round(cor(sal$salas_late, sal$late_low), 2), "Spearman", round(cor(sal$salas_late, sal$late_low, method = "spearman"), 2), "\nlog error against Salas: without late", round(lg(reg196, ops), 2), "| with late", round(lg(sal$with_late, ops), 2),
    "| with late shared out as 1936-39", round(lg(reg196 * sum(sal$with_late) / sum(reg196), ops), 2), "\nwithin 25 % of Salas:", sum(abs(sal$ratio_before - 1) < 0.25), "->", sum(abs(sal$ratio_after - 1) < 0.25), "provinces\n")
print(as.data.frame(sal |> mutate(gap = salas_war - with_late) |> arrange(-abs(gap)) |> head(16) |> mutate(across(starts_with("ratio"), ~ round(.x, 2)), across(where(is.numeric) & !starts_with("ratio"), round))), row.names = FALSE)
k <- known |> filter(year %in% 1936:1939) |> summarise(n = sum(deaths), .by = item); hom <- sum(lt$homicide[lt$year %in% 1936:1939])
g3 <- c("homicide", "execution_civilians", "execution"); kl <- \(y) sum(sapply(g3, \(g) lw(y, g))); stopifnot(kl(1936:1939) == hom + sum(k$n[k$item != 196]))
gap <- tibble(deaths = c("war wounds", "killings and executions"), salas = c(sum(ops), 57662 + 72344), registered_1936_1939 = c(sum(reg196), kl(1936:1939)), registered_later = c(lw(1940:1961, "war"), kl(1940:1946))) |>
  mutate(not_found_1936_1939 = salas - registered_1936_1939, not_found = not_found_1936_1939 - registered_later)
stopifnot(abs(sum(gap$not_found_1936_1939) - (vb$salas_late[1] + 19)) < 2)                       # 113 rounds the total of Salas to 266,900
write_csv(gap, "output/tables/intl_spain_late_registration_salas_gap.csv"); print(as.data.frame(gap))
# Salas counted 22,641 judicial executions in 1939-1950 (M. Platon, interview in Revue Conflits, not the book). They
# are the series of the INE. If his 57,662 of the Nationalist zone hold them, what is left is the war (35,500 in the
# other version of his tables). Both sides are then compared without them; those of 1939 are inside 1936-39.
ex3950 <- lw(1939:1950, "execution"); stopifnot(ex3950 == 22641); ex39 <- lw(1939, "execution")
pw <- tibble(executions_1939_1950 = ex3950, executions_1940_1950 = ex3950 - ex39, nationalist_war = 57662 - ex3950, late_all = sum(gap$not_found_1936_1939),
  late_without_postwar = late_all - executions_1940_1950, killings_not_found_1936_1939 = gap$not_found_1936_1939[2] - executions_1940_1950,
  killings_not_found_min = killings_not_found_1936_1939 - lw(1940:1946, "homicide") - lw(1940, "execution_civilians"))
write_csv(pw, "output/tables/intl_spain_late_registration_salas_postwar.csv"); cat("\n== the postwar executions inside Salas ==\n"); print(as.data.frame(pw))

rear <- c("28", "08", "43", "17", "25", "12", "46", "03", "30", "04", "23", "13", "02", "16"); i <- match(rear, P)       # Republican until 1938-39
xs <- tibble(province_code = rear, province = o$province[i], salas_nationalist = exn[i], executions_1936_1938 = kn(1936:1938, 198, both)[i], executions_1939 = kn(1939, 198, both)[i], executions_1940 = ex40[i],
             executions_1941_1946 = m$exec[i] - ex40[i], executions_1939_1946 = executions_1939 + executions_1940 + executions_1941_1946)
write_csv(xs, "output/tables/intl_spain_late_registration_salas_executions.csv")
cat("\n== executions of Salas in the Nationalist zone, 14 provinces Republican until 1938-39 ==\n"); print(as.data.frame(xs |> arrange(-salas_nationalist) |> mutate(across(where(is.numeric), round))), row.names = FALSE)
print(round(colSums(xs[, -(1:2)]))); cat("r with the executions of 1939-1946:", round(cor(xs$salas_nationalist, xs$executions_1939_1946), 2), "| with 1939 only:", round(cor(xs$salas_nationalist, xs$executions_1939), 2), "\n")

# figure -----------------------------------------------------------------------------
top <- o |> arrange(-late_low) |> head(25) |> mutate(province = fct_reorder(province, late_low))
fl <- top |> select(province, `1940 (dato)` = war_1940, `1941–46 (estimado)` = war_1941_1946, `1947–61 (estimado)` = war_1947_1961) |> pivot_longer(-province) |> mutate(name = factor(name, c("1947–61 (estimado)", "1941–46 (estimado)", "1940 (dato)")))
g <- ggplot(fl, aes(value, province)) + geom_col(aes(fill = name), width = 0.72) + geom_errorbar(data = top, aes(xmin = late_lo90, xmax = late_hi90, y = province), inherit.aes = FALSE, width = 0.25, orientation = "y", colour = "grey25") +
  geom_point(data = sal |> filter(province %in% top$province), aes(salas_late, province, shape = "Lo que se deduce de Salas"), fill = "white", size = 2.6, stroke = 0.9) + scale_shape_manual(values = 23, name = NULL) +
  scale_fill_manual(values = c(`1940 (dato)` = "#1c4f8f", `1941–46 (estimado)` = "#5b9be0", `1947–61 (estimado)` = "#bcd7f3"), breaks = c("1940 (dato)", "1941–46 (estimado)", "1947–61 (estimado)"), name = NULL) +
  scale_x_continuous(labels = \(x) format(x, big.mark = ".", decimal.mark = ",", trim = TRUE)) +
  labs(title = "Muertes de guerra inscritas después de 1939, por provincia de inscripción", subtitle = "Las 25 provincias con más. Barra: intervalo del 90 %. Rombo: heridas de guerra según Salas menos las inscritas en 1936–39.", x = "Muertes", y = NULL) +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), plot.title.position = "plot")
ggsave("figures/09_international/spain_late_registration_provinces.png", g, width = 10.5, height = 7.5, bg = "white", dpi = 140)
