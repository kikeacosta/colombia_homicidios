# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 134. Spain 1943-1946: is the unexplained excess of men violence, or a pre-war
#      reference that no longer holds? A reference from after the war, 1947-1950
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# The estimator of 80 leaves 40,100 men above the pre-war sex ratio in
# 1943-1946, and only 26,800 are registered as violent. The report (6.11) left
# the other 13,000-18,000 unexplained.
#
# 1. If that excess were violence it should fade with it. The estimator of 80,
#    with its pre-war ratios, is carried on to 1947-1950.
# 2. The sex ratio of the non-violent deaths by age, 1926-1960, without the
#    deaths of pregnancy and childbirth: they halved after the war, and fewer
#    women dying looks like more men dying. 1951-1960 from the WHO files (not
#    versioned; the script goes on without them).
# 3. The excess of men in the non-violent causes of 1943-1950, by age, against
#    three references: before the war (1933-1935), after it (1947-1950) and
#    the straight line between them (in logs, 1934 to 1948.5).
# 4. Violence 1943-1946 = registered + hidden, hidden being the excess at 15-44
#    over the reference, scaled to all ages as in 97 and 118. The post-war
#    reference takes the hidden violence of 1947-1950 as part of the normal
#    level, so it gives a low figure; the pre-war one a high figure.
# 5. 1946 by cause and age, against 1947-1950 (same list of causes since 1941),
#    beside 1941, the year of hunger.
#
# 90 % intervals, 2,000 draws: Poisson deaths and the year-to-year variation of
# the ratio in 1926-1935 (residuals around its trend), in the year and in the
# reference.
#
# input  data_input/reference/: spain_ine_deaths_cause_sex_agegroup_national_1926-1932.csv, _1933-1946.csv, _1947-1950.csv,
#        spain_ine_deaths_province_sex_age_cause_1933-1940.csv (1934), spain_ine_deaths_province_sex_1926-1946.csv, _1947-1950.csv
#        output/tables: intl_spain_excess_male_1936-1946.csv (80), intl_spain_hunger_violence_national.csv (97), intl_spain_state_space_national.csv (87)
#        data_input/who_mdb/morticd07.zip (WHO, not versioned)
# output output/tables/intl_spain_nonviolent_sex_ratio_1926_1960.csv, intl_spain_excess_1943_1950.csv,
#        intl_spain_violence_1943_1946.csv, intl_spain_excess_1946_causes.csv
#        figures/09_international/spain_postwar_reference.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse))
options(width = 220, dplyr.summarise.inform = FALSE); set.seed(134)
nsim <- 2000; pi_m <- 0.95; pre <- 1933:1935; post <- 1947:1950; yrs <- 1943:1950
ref <- function(f, ...) suppressWarnings(read_csv(paste0("data_input/reference/", f), show_col_types = FALSE, progress = FALSE, ...))
tab <- function(f, ...) read_csv(paste0("output/tables/", f), show_col_types = FALSE, ...)
ci <- function(v) unname(quantile(v, c(0.05, 0.95), na.rm = TRUE))
show <- function(d, k = 0) print(as.data.frame(d |> mutate(across(where(is.numeric), ~ round(.x, k)))), row.names = FALSE)
ab <- c("0-14", "15-44", "45-59", "60+", "unknown")
band <- function(a) { n <- suppressWarnings(as.integer(sub("[-+].*", "", a)))
  case_when(a == "unknown" ~ "unknown", grepl("m$|^<", a) | n < 15 ~ "0-14", n < 45 ~ "15-44", n < 60 ~ "45-59", n >= 60 ~ "60+") }

# data ----------------------------------------------------------------------------
kind <- function(y, n) case_when(y <= 1930 & n == 35 ~ "violent", y > 1930 & y <= 1940 & n %in% 41:42 ~ "violent", y > 1940 & n %in% 41:43 ~ "violent",
                                 y <= 1930 & n %in% 31:32 ~ "maternal", y > 1930 & n %in% 35:36 ~ "maternal", .default = "nonviolent")
nat0 <- map(c("1926-1932", "1933-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_cause_sex_agegroup_national_", y, ".csv"), col_types = cols(cause_no = "c", note = "c"))) |> list_rbind() |>
  filter(sex != "both", cause_no != "total", age_group != "total") |> transmute(year, n = as.integer(cause_no), cause_label, sex, age = band(age_group), d = deaths)
x34 <- as_tibble(data.table::fread("data_input/reference/spain_ine_deaths_province_sex_age_cause_1933-1940.csv", encoding = "UTF-8", colClasses = list(character = "province_code"),
                                   select = c("year", "province_code", "cause", "sex", "age_group", "deaths"))) |>
  filter(year == 1934, province_code == "00", sex != "both", age_group != "total") |> transmute(year, n = as.integer(cause), sex, age = band(age_group), d = deaths)
x <- bind_rows(nat0 |> filter(year != 1934), x34) |> mutate(k = kind(year, n)) |> summarise(d = sum(d), .by = c(year, sex, age, k))
stopifnot(!anyNA(x$age), setequal(unique(x$year), 1926:1950))
pr <- map(c("1926-1946", "1947-1950"), \(y) ref(paste0("spain_ine_deaths_province_sex_", y, ".csv"), col_types = cols(province_code = "c", note = "c", printed = "c"))) |> list_rbind() |>
  filter(!is.na(province_code), province_code != "00", !grepl("+", province_code, fixed = TRUE), sex != "total") |> select(year, province_code, sex, deaths)
ck <- x |> summarise(a = sum(d), .by = c(year, sex)) |> left_join(pr |> summarise(b = sum(deaths), .by = c(year, sex)), by = c("year", "sex")) |> filter(year >= 1933)
cat("deaths by cause and age against the provinces, 1933-1950: largest difference", max(abs(ck$a - ck$b)), "\n"); print(as.data.frame(filter(ck, a != b)), row.names = FALSE); stopifnot(max(abs(ck$a / ck$b - 1)) < 0.001)

# 1. the estimator of 80 carried on to 1950 ------------------------------------------
h80 <- tab("intl_spain_excess_male_1936-1946.csv", col_types = cols(.default = "?", province_code = "c")) |> filter(scenario == "pi = 0.95"); rho <- h80 |> distinct(province_code, rho)
H <- pr |> pivot_wider(names_from = sex, values_from = deaths) |> inner_join(rho, by = "province_code") |> filter(year >= 1936) |> mutate(H = (male - rho * female) / (pi_m - rho * (1 - pi_m))) |> summarise(H = sum(H), .by = year)
stopifnot(max(abs(H$H[H$year <= 1946] - (h80 |> summarise(H = sum(H), .by = year) |> arrange(year))$H)) < 1)

# 2. sex ratio of the non-violent deaths, 1926-1960 -----------------------------------
who <- Filter(dir.exists, c("data_input/who_mdb", "../../../data_input/who_mdb")); w <- NULL
if (length(who)) {   # ICD-7, list A: A138-A150 external (A148 suicide is kept, as before 1951), A115-A120 pregnancy and childbirth
  tmp <- tempfile("who"); z <- data.table::fread(unzip(file.path(who[1], "morticd07.zip"), "MortIcd7", exdir = tmp), colClasses = "character"); unlink(tmp, recursive = TRUE)
  z <- as_tibble(z) |> filter(Country == "4280", Sex %in% c("1", "2"), Year %in% 1951:1960, grepl("^A[0-9]{3}$", Cause), Cause != "A000"); stopifnot(all(z$Frmat == "01"))
  a22 <- c("0", "1", "2", "3", "4", "5-9", "10-14", "15-19", "20-24", "25-29", "30-34", "35-39", "40-44", "45-49", "50-54", "55-59", "60-64", "65-69", "70-74", "75-79", "80-84", "85+")
  w <- z |> select(Year, Cause, Sex, all_of(paste0("Deaths", 2:23))) |> pivot_longer(starts_with("Deaths"), values_to = "d") |>
    mutate(year = as.integer(Year), sex = ifelse(Sex == "1", "male", "female"), age = band(a22[as.integer(sub("Deaths", "", name)) - 1]), n = as.integer(substr(Cause, 2, 4)), d = coalesce(as.numeric(d), 0),
           k = case_when(n %in% 115:120 ~ "maternal", n %in% setdiff(138:150, 148) ~ "violent", .default = "nonviolent"), tb = n %in% 1:5)
  chk <- ref("spain_who_deaths_violent_causes_sex_age_national_1951-1979.csv") |> filter(year <= 1960, group == "all causes", !age_group %in% c("total", "unknown")) |> summarise(d = sum(deaths), .by = year)
  stopifnot(all(chk$d == (w |> summarise(d = sum(d), .by = year) |> arrange(year))$d))
}
rr <- bind_rows(x |> filter(k == "nonviolent") |> mutate(source = "INE"), if (!is.null(w)) w |> filter(k == "nonviolent") |> summarise(d = sum(d), .by = c(year, sex, age)) |> mutate(source = "OMS")) |>
  select(year, source, sex, age, d) |> pivot_wider(names_from = sex, values_from = d) |> mutate(ratio = male / female) |> arrange(year)
tbc <- bind_rows(nat0 |> filter(year >= 1933) |> mutate(tb = ifelse(year <= 1940, n %in% 10:11, n %in% 6:7), k = kind(year, n)) |> select(year, sex, age, k, tb, d), if (!is.null(w)) w |> select(year, sex, age, k, tb, d)) |>
  filter(k == "nonviolent", age %in% c("15-44", "45-59")) |> summarise(d = sum(d), .by = c(year, sex, age, tb)) |> pivot_wider(names_from = sex, values_from = d)
rr <- rr |> left_join(tbc |> filter(!tb) |> transmute(year, age, ratio_without_tb = male / female), by = c("year", "age")) |>
  left_join(tbc |> summarise(tb_share_men = male[tb] / sum(male), .by = c(year, age)), by = c("year", "age"))
write_csv(rr, "output/tables/intl_spain_nonviolent_sex_ratio_1926_1960.csv")
per <- function(y) case_when(y %in% pre ~ "1933-35", y %in% 1943:1945 ~ "1943-45", y == 1946 ~ "1946", y %in% post ~ "1947-50", y %in% 1951:1955 ~ "1951-55", y %in% 1956:1960 ~ "1956-60")
cat("\n== men per woman in the non-violent deaths, without maternal deaths ==\n")
show(rr |> mutate(p = per(year)) |> filter(!is.na(p), age != "unknown") |> summarise(r = sum(male) / sum(female), .by = c(p, age)) |> pivot_wider(names_from = p, values_from = r), 3)
cat("the same without tuberculosis, and share of tuberculosis in the men's deaths:\n")
show(tbc |> mutate(p = per(year)) |> filter(!is.na(p)) |> summarise(r = sum(male[!tb]) / sum(female[!tb]), sh = sum(male[tb]) / sum(male), .by = c(p, age)) |> mutate(v = sprintf("%.3f | %.0f%%", r, 100 * sh)) |>
       select(p, age, v) |> pivot_wider(names_from = p, values_from = v))

# 3. excess of men over three references ------------------------------------------------
nv <- x |> filter(k == "nonviolent") |> pivot_wider(names_from = sex, values_from = d) |> mutate(age = factor(age, ab)) |> arrange(age, year)
M <- xtabs(male ~ age + year, nv); Fe <- xtabs(female ~ age + year, nv); cy <- function(y) as.character(y)
lr <- function(m, f, y) log(rowSums(m[, cy(y)]) / rowSums(f[, cy(y)]))
refs <- c("pre", "line", "post"); rlab <- c(pre = "Antes de la guerra, 1933-35", line = "Línea entre las dos", post = "Después de la guerra, 1947-50")
mix <- function(y) (y - 1934) / (1948.5 - 1934)
rho_of <- function(r, a, b, y) switch(r, pre = a + 0 * y, post = b + 0 * y, line = a + (b - a) * mix(y))
den <- pi_m - exp(lr(M, Fe, pre)) * (1 - pi_m)
Hx <- function(m, f, a, b, r) sapply(yrs, \(y) (m[, cy(y)] - exp(rho_of(r, a, b, y)) * f[, cy(y)]) / den)
P <- map(set_names(refs), \(r) `colnames<-`(Hx(M, Fe, lr(M, Fe, pre), lr(M, Fe, post), r), yrs))
# draws: Poisson and a shock per age and year with the sd of the peace years beyond Poisson
L <- log(M[, cy(1926:1935)] / Fe[, cy(1926:1935)]); tt <- 1926:1935 - 1930.5
sdx <- sapply(ab, \(a) { e <- resid(lm(L[a, ] ~ tt)); sqrt(max(0, sum(e^2) / 8 - mean(1 / M[a, cy(1926:1935)] + 1 / Fe[a, cy(1926:1935)]))) }); cat("\nyear-to-year sd of the log ratio beyond Poisson, 1926-1935:", paste(ab, round(sdx, 4)), "\n")
use <- cy(c(pre, yrs)); DR <- map(set_names(refs), \(r) array(0, c(5, length(yrs), nsim), list(ab, yrs, NULL)))
for (i in seq_len(nsim)) {
  m <- M[, use]; f <- Fe[, use]; m[] <- rpois(length(m), m) * exp(rnorm(length(m), 0, sdx)); f[] <- rpois(length(f), f)
  a <- lr(m, f, pre); b <- lr(m, f, post); for (r in refs) DR[[r]][, , i] <- Hx(m, f, a, b, r)
}
# registered violence and maternal deaths, on the same scale
v <- x |> filter(k == "violent") |> pivot_wider(names_from = sex, values_from = d) |> mutate(age = factor(age, ab)); Mv <- xtabs(male ~ age + year, v); Fv <- xtabs(female ~ age + year, v); r0 <- exp(lr(M, Fe, pre))
Kv <- (Mv - r0 * Fv) / den; Vr <- colSums(Kv)[cy(yrs)] - mean(colSums(Kv)[cy(pre)])
mt <- x |> filter(k == "maternal", sex == "female", age %in% c("15-44", "45-59")) |> mutate(age = factor(age, ab)); Mt <- xtabs(d ~ age + year, mt); Km <- colSums(r0 * Mt / den); Vm <- mean(Km[cy(pre)]) - Km[cy(yrs)]
ex <- tibble(year = yrs, H_80 = H$H[match(yrs, H$year)], registered = Vr, fewer_maternal = Vm) |>
  bind_cols(map_dfc(refs, \(r) tibble(!!paste0("young_", r) := P[[r]]["15-44", ], !!paste0("mid_", r) := P[[r]]["45-59", ], !!paste0("rest_", r) := colSums(P[[r]][c("0-14", "60+", "unknown"), ]))))
cat("\n== excess of men, violent-equivalent deaths, by year ==\n"); show(ex)
pp <- list(`1943-45` = 1943:1945, `1946` = 1946, `1943-46` = 1943:1946, `1947-50` = post)
ep <- map_dfr(names(pp), \(p) { j <- cy(pp[[p]]); bind_cols(tibble(period = p, years = length(j), H_80 = sum(ex$H_80[ex$year %in% pp[[p]]]), registered = sum(Vr[j]), fewer_maternal = sum(Vm[j])),
  map_dfc(refs, \(r) { q <- apply(DR[[r]][, j, , drop = FALSE], 3, sum); qy <- apply(DR[[r]]["15-44", j, , drop = FALSE], 3, sum)
    set_names(tibble(sum(P[[r]][, j]), ci(q)[1], ci(q)[2], sum(P[[r]]["15-44", j]), ci(qy)[1], ci(qy)[2]), paste0(c("all_", "all_lo_", "all_hi_", "young_", "young_lo_", "young_hi_"), r)) })) })
cat("\n== by period: non-violent causes, all ages and 15-44, with each reference ==\n"); show(ep)
write_csv(bind_rows(ex |> mutate(period = cy(year)) |> relocate(period), ep), "output/tables/intl_spain_excess_1943_1950.csv")

# 4. violence 1943-1946 -------------------------------------------------------------------
v97 <- tab("intl_spain_hunger_violence_national.csv") |> filter(grepl("joint", ages), year %in% 1943:1946) |> arrange(year); s <- v97$s
Vreg <- tab("intl_spain_state_space_national.csv") |> filter(period == "1943-1946") |> pull(registered)   # the 26,800 of the report
vio <- map_dfr(refs, \(r) map_dfr(c(TRUE, FALSE), \(w46) { u <- if (w46) 1:4 else 1:3
  h <- sum(pmax(P[[r]]["15-44", u], 0) / s[u]); hd <- apply(DR[[r]]["15-44", u, ], 2, \(q) sum(pmax(q, 0) / s[u]))
  tibble(reference = r, with_1946 = w46, registered = Vreg, hidden = h, hidden_lo = ci(hd)[1], hidden_hi = ci(hd)[2], violence = Vreg + h, lo = Vreg + ci(hd)[1], hi = Vreg + ci(hd)[2]) }))
cat("\n== violence 1943-1946: registered + hidden (with_1946: the men of 15-44 of 1946 counted as violence, or as hunger) ==\n"); show(vio)
write_csv(vio, "output/tables/intl_spain_violence_1943_1946.csv")

# 5. 1946 by cause and age, beside 1941 ------------------------------------------------------
cg <- function(n) case_when(n == 20 ~ "Avitaminosis y otras generales", n == 29 ~ "Diarrea y enteritis", n %in% c(6, 7) ~ "Tuberculosis", n %in% c(22, 24, 25) ~ "Corazón y cerebrovasculares", n %in% 26:28 ~ "Respiratorias",
                            n == 33 ~ "Nefritis", n %in% 30:32 ~ "Digestivas e hígado", n == 44 ~ "Mal definidas", .default = "Otras no violentas")
c4 <- nat0 |> filter(year >= 1941, kind(year, n) == "nonviolent", age %in% c("15-44", "45-59", "60+")) |> mutate(g = cg(n)) |> summarise(d = sum(d), .by = c(year, sex, age, g)) |> complete(year, sex, age, g, fill = list(d = 0))
rc <- c4 |> left_join(c4 |> filter(year %in% post) |> summarise(e = mean(d), .by = c(sex, age, g)), by = c("sex", "age", "g")) |> filter(year %in% c(1941, 1946))
# neighbours as the expected level of 1946: 1945 and 1947
nb <- c4 |> filter(year %in% c(1945, 1947)) |> summarise(e46 = mean(d), .by = c(sex, age, g))
c6 <- rc |> left_join(nb, by = c("sex", "age", "g")) |> mutate(excess = d - ifelse(year == 1946, e46, e)) |> select(year, age, cause = g, sex, excess) |> pivot_wider(names_from = sex, values_from = excess, names_prefix = "excess_")
write_csv(c6, "output/tables/intl_spain_excess_1946_causes.csv")
cat("\n== deaths above the expected: 1946 against 1945 and 1947; 1941 against 1947-1950 ==\n")
show(c6 |> summarise(across(starts_with("excess"), sum), .by = c(year, age)) |> pivot_wider(names_from = year, values_from = starts_with("excess")))
show(c6 |> summarise(across(starts_with("excess"), sum), .by = c(year, cause)) |> pivot_wider(names_from = year, values_from = starts_with("excess")) |> arrange(-excess_male_1946))

# 6. the same change of reference in the earlier years: how much hidden violence would go -------
# (the line between the two references instead of the pre-war one, men of 15-44; 118 already tried it for 1940-1942 as the factor "between")
sh <- tab("intl_spain_hunger_violence_national.csv") |> filter(grepl("joint", ages), year %in% 1936:1942) |> arrange(year)
la <- lr(M, Fe, pre)[["15-44"]]; lb <- lr(M, Fe, post)[["15-44"]]
less <- (exp(la + (lb - la) * mix(1936:1942)) - exp(la)) * Fe["15-44", cy(1936:1942)] / den[["15-44"]] / sh$s
hid <- c(tab("intl_spain_violence_1936_1939_years.csv")$hidden); cat("\nhidden violence that would go with the line: 1936-1939", round(sum(pmin(less[1:4], hid))), "of", round(sum(hid)), "| 1940-1942", round(sum(less[5:7])), "\n")

# figure ---------------------------------------------------------------------------------------------
la <- c("15-44" = "15–44 años", "45-59" = "45–59 años")
f1 <- rr |> filter(age %in% names(la)) |> mutate(age = la[age])
rl <- f1 |> mutate(p = per(year)) |> filter(p %in% c("1933-35", "1947-50")) |> summarise(r = sum(male) / sum(female), .by = c(p, age)) |> mutate(x0 = ifelse(p == "1933-35", 1933, 1943), x1 = ifelse(p == "1933-35", 1946, 1960))
p1 <- ggplot(f1, aes(year, ratio)) + annotate("rect", xmin = 1935.5, xmax = 1939.5, ymin = -Inf, ymax = Inf, fill = "grey92") +
  geom_segment(data = rl, aes(x = x0, xend = x1, y = r, yend = r, colour = p), linewidth = 0.9, linetype = "dashed") + geom_line(colour = "grey35") + geom_point(aes(shape = source), colour = "grey20", fill = "white", size = 2) +
  facet_wrap(~age, ncol = 1, scales = "free_y") + scale_colour_manual(values = c(`1933-35` = "#2a78d6", `1947-50` = "#7f1d1d"), name = "Referencia") + scale_shape_manual(values = c(INE = 19, OMS = 21), name = NULL) +
  scale_x_continuous(breaks = seq(1926, 1960, 4)) + labs(title = "Hombres por cada mujer en las muertes no violentas", x = NULL, y = NULL) +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), strip.text = element_text(face = "bold"))
f2 <- ex |> select(year, matches("^(young|mid|rest)_(pre|post)$")) |> pivot_longer(-year, names_to = c("a", "r"), names_sep = "_") |>
  mutate(a = factor(a, c("rest", "mid", "young"), c("60 y más, niños y sin edad", "45–59 años", "15–44 años")), r = factor(paste("Referencia:", c(pre = "1933-35", post = "1947-50")[r]), paste("Referencia:", c("1933-35", "1947-50"))))
p2 <- ggplot(f2, aes(factor(year), value / 1000, fill = a)) + geom_col(width = 0.7) + geom_hline(yintercept = 0, colour = "grey40") + facet_wrap(~r, ncol = 1) +
  scale_fill_manual(values = c("60 y más, niños y sin edad" = "#b8b8b8", "45–59 años" = "#a3c45a", "15–44 años" = "#e07b39"), breaks = c("15–44 años", "45–59 años", "60 y más, niños y sin edad"), name = NULL) +
  labs(title = "Exceso de hombres en causas no violentas (miles)", x = NULL, y = NULL) + theme_minimal(base_size = 11) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(), plot.title = element_text(face = "bold"), strip.text = element_text(face = "bold"))
ggsave("figures/09_international/spain_postwar_reference.png", patchwork::wrap_plots(p1, p2), width = 13, height = 7, bg = "white", dpi = 150); cat("\nfigure written\n")
