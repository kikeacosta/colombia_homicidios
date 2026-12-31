# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 140. Spain 1936-1939: displaced people and the excess by province (report, 4.7)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# The expected deaths of a province (80) suppose the population of 1926-1935. In the
# war many people fled from one province to another: where they arrived, part of the
# excess is only more people; where they left, or where the front cut the registry,
# part of the excess is hidden. No table gives the population by province in the war.
#
# 1. two indicators of the population covered by the registry, by province and year,
#    each relative to 1933-1935 and to the country:
#      deaths from cancer (cause 15): the country keeps 16,400-16,900 a year in
#        1933-1940, so they hardly depend on the crisis
#      live births: they move with the women of childbearing age present
#    index_p,t = exp(lambda (log cancer + log births) / 2), where lambda shrinks to 1
#    what is only noise: lambda = cov(log cancer, log births) / var(their mean), each
#    year, weighted by expected deaths. Its error is sqrt(cov (1 - lambda)).
# 2. expected deaths with the population: E'_p,t = E_p,t index_p,t, scaled so that the
#    country keeps its expected deaths (people move, they do not disappear)
#      non-violent excess = deaths - H - E'
#    H (80) uses the sex ratio, not the expected deaths, and does not change.
#    Main: 1936-1938. In 1939 people went back, births were those conceived in 1938 and
#    both indicators fall by a third in Barcelona, which the census of 1940 does not show;
#    with the index of 1939 the impossible excesses (3e) get worse, so it is only a test.
# 3. checks
#    a. infant mortality (deaths under 1 per birth) does not depend on the population
#       of the province. If the index is right, deaths of women over the expected must
#       look more like it after the correction. Cancer alone is used, as births are
#       also in the rate.
#    b. peace: the same index in 1934 against 1933 + 1935 is only noise
#    c. 1940: the index against the population of the censuses of 1930 and 1940
#    d. other choices: cancer only, births only, four steady causes (cancer, diabetes,
#       cerebral haemorrhage, liver) in place of cancer, and the index also in 1939
#    e. a non-violent excess well below zero in a year of war is an error: the sum of the
#       negative ones, by year, before and after
#
# input  data_input/reference: spain_ine_deaths_province_sex_age_cause_1933-1940.csv, spain_ine_births_province_1933-1946.csv,
#        spain_ine_census_population_province_sex_age_1930_1940.csv; output/tables/intl_spain_excess_male_1936-1946.csv (80)
# output output/tables/intl_spain_displaced_provinces.csv, _years.csv, _checks.csv
#        figures/09_international/spain_displaced_provinces.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); suppressMessages(library(tidyverse)); options(width = 200, dplyr.summarise.inform = FALSE); set.seed(140); nsim <- 4000
ref <- function(f) read_csv(paste0("data_input/reference/", f), show_col_types = FALSE, col_types = cols(.default = "c"))
ex <- read_csv("output/tables/intl_spain_excess_male_1936-1946.csv", show_col_types = FALSE) |> filter(scenario == "pi = 0.95", year <= 1940) |>
  mutate(province_code = sprintf("%02d", as.integer(province_code))) |> select(year, province_code, province, female, total, H, E = exp_common)
P <- sort(unique(ex$province_code)); stopifnot(length(P) == 50, nrow(ex) == 250); Y <- 1936:1940
mat <- function(d, v) { m <- d |> select(province_code, year, v = all_of(v)) |> pivot_wider(names_from = year, values_from = v) |> arrange(province_code); stopifnot(identical(m$province_code, P)); as.matrix(m[, -1]) }
yy <- as.character(Y); E <- mat(ex, "E")[, yy]; D <- mat(ex, "total")[, yy]; H <- mat(ex, "H")[, yy]; Fd <- mat(ex, "female")[, yy]
cau <- ref("spain_ine_deaths_province_sex_age_cause_1933-1940.csv") |> filter(province_code %in% P, sex != "both") |> mutate(across(c(year, deaths, cause), as.numeric))
tot <- function(cs) mat(cau |> filter(age_group == "total", cause %in% cs) |> summarise(d = sum(deaths), .by = c(year, province_code)), "d")
cancer <- tot(15); four <- tot(c(15, 18, 22, 31))
births <- mat(ref("spain_ine_births_province_1933-1946.csv") |> filter(variable == "live_total", province_code %in% P, as.numeric(year) <= 1940) |> mutate(year = as.numeric(year), v = as.numeric(value)), "v")
infant <- mat(cau |> filter(age_group == "<1") |> summarise(d = sum(deaths), .by = c(year, province_code)), "d")
cat("cancer deaths, country:", colSums(cancer), "\n")

# 1. index -----------------------------------------------------------------------
pre <- as.character(1933:1935); w0 <- rowSums(E[, 1:4]) / sum(E[, 1:4])
rel <- function(m, y, b = pre) { r <- rowSums(m[, y, drop = FALSE]) / rowSums(m[, b, drop = FALSE]); log(r / (sum(m[, y]) / sum(m[, b]))) }   # log ratio to the country
wc <- function(a, b, w = w0) sum(w * (a - sum(w * a)) * (b - sum(w * b)))
index <- function(y, ind = "both") {
  a <- rel(if (ind == "four causes and births") four else cancer, y); b <- rel(births, y); t <- max(wc(a, b), 0); m <- (a + b) / 2
  if (ind == "cancer") { m <- a; lam <- min(1, t / wc(a, a)) } else if (ind == "births") { m <- b; lam <- min(1, t / wc(b, b)) } else lam <- min(1, t / wc(m, m))
  list(log = lam * m, lambda = lam, se = sqrt(t * (1 - lam)), a = a, b = b, r = wc(a, b) / sqrt(wc(a, a) * wc(b, b))) }
adj <- function(ind = "both", draw = FALSE, use = c("1936", "1937", "1938")) sapply(yy[1:4], \(y) { if (!y %in% use) return(E[, y]); i <- index(y, ind); l <- i$log + if (draw) rnorm(50, 0, i$se) else 0; e <- E[, y] * exp(l); e * sum(E[, y]) / sum(e) })
fit <- lapply(set_names(yy), index)
years <- tibble(year = Y, r_cancer_births = sapply(fit, \(i) i$r), lambda = sapply(fit, \(i) i$lambda), se = sapply(fit, \(i) i$se))
cat("\n== indicators by year ==\n"); print(as.data.frame(years |> mutate(across(-year, ~ round(.x, 2)))), row.names = FALSE)

# 2. excess ------------------------------------------------------------------------
y4 <- yy[1:4]; E1 <- adj(); stopifnot(all(abs(colSums(E1) - colSums(E[, y4])) < 1e-6))
nv <- function(e) rowSums(D[, y4] - H[, y4] - e); n0 <- nv(E[, y4]); n1 <- nv(E1)
S <- replicate(nsim, nv(adj(draw = TRUE))); q <- apply(S, 1, quantile, c(0.05, 0.95))
alt <- sapply(c("cancer", "births", "four causes and births"), \(k) nv(adj(k))); alt <- cbind(alt, with_1939 = nv(adj(use = y4)))
o <- tibble(province_code = P, province = ex$province[match(P, ex$province_code)], deaths = rowSums(D[, y4]), violent = rowSums(H[, y4]), expected = rowSums(E[, y4]), expected_population = rowSums(E1),
            index_1937_1938 = rowSums(E1[, 2:3]) / rowSums(E[, c("1937", "1938")]), people = expected_population - expected, nonviolent = n0, nonviolent_population = n1, lo90 = q[1, ], hi90 = q[2, ],
            cancer_only = alt[, 1], births_only = alt[, 2], four_causes = alt[, 3], with_1939 = alt[, 4], violent_share = violent / (violent + nonviolent), violent_share_population = violent / (violent + nonviolent_population))
stopifnot(abs(sum(o$nonviolent) - sum(o$nonviolent_population)) < 1e-6)
write_csv(o, "output/tables/intl_spain_displaced_provinces.csv")
write_csv(map(y4, \(y) tibble(year = as.numeric(y), province_code = P, cancer = exp(fit[[y]]$a), births = exp(fit[[y]]$b), index = E1[, y] / E[, y], expected = E[, y], expected_population = E1[, y])) |> list_rbind(), "output/tables/intl_spain_displaced_provinces_years.csv")
cat("\n== provinces, 1936-1939 ==\n"); print(as.data.frame(o |> arrange(-people) |> select(-province_code, -deaths, -expected_population) |> mutate(across(c(index_1937_1938, violent_share, violent_share_population), ~ round(.x, 2)), across(where(is.numeric) & !c(index_1937_1938, violent_share, violent_share_population), round))), row.names = FALSE)
cat("moved between provinces:", round(sum(abs(o$people)) / 2), "of", round(sum(o$nonviolent)), "| negative non-violent excess:", sum(n0 < 0), "provinces,", round(sum(n0[n0 < 0])), "->", sum(n1 < 0), ",", round(sum(n1[n1 < 0])), "\n")
zone <- list(`rearguard (Jaén, Almería, Murcia, Alicante)` = c("23", "04", "30", "03"), `with Albacete, Ciudad Real, Cuenca, Valencia` = c("23", "04", "30", "03", "02", "13", "16", "46"), `cut by the front (Toledo, Teruel, Huesca, Guadalajara)` = c("45", "44", "22", "19"), Madrid = "28", Barcelona = "08")
for (z in names(zone)) { i <- P %in% zone[[z]]; s <- colSums(S[i, , drop = FALSE]); cat(sprintf("%-55s violent %6.0f  non-violent %6.0f -> %6.0f (%.0f to %.0f) | cancer %.0f births %.0f four %.0f with 1939 %.0f | index 1937-38 %.2f\n", z, sum(o$violent[i]), sum(n0[i]), sum(n1[i]), quantile(s, .05), quantile(s, .95), sum(alt[i, 1]), sum(alt[i, 2]), sum(alt[i, 3]), sum(alt[i, 4]), sum(E1[i, 2:3]) / sum(E[i, c("1937", "1938")]))) }

# 3. checks --------------------------------------------------------------------------
wcor <- function(a, b, w = w0) wc(a, b, w) / sqrt(wc(a, a, w) * wc(b, b, w))
fr <- function(y) log(Fd[, y] / rowSums(E[, y, drop = FALSE])); imr <- function(y) rel(infant, y) - rel(births, y)
ck <- map(y4, \(y) { f <- fr(y); a <- index(y, "cancer"); tibble(check = "deaths of women over the expected against infant mortality, r", year = y, before = wcor(f, imr(y)), after = wcor(f - a$log, imr(y))) }) |> list_rbind()
pop <- ref("spain_ine_census_population_province_sex_age_1930_1940.csv") |> filter(age == "total") |> summarise(n = sum(as.numeric(population)), .by = c(census, province_code)) |> pivot_wider(names_from = census, values_from = n) |> arrange(province_code)
stopifnot(identical(pop$province_code, P)); cen <- log(pop$`1940` / pop$`1930`); i40 <- fit[["1940"]]
noise <- list(cancer = rel(cancer, "1934", c("1933", "1935")), births = rel(births, "1934", c("1933", "1935")))
ck <- bind_rows(ck, tibble(check = c("spread in peace, 1934: cancer", "spread in peace, 1934: births", "spread in 1937-38: cancer", "spread in 1937-38: births"), year = c("1934", "1934", "1937-1938", "1937-1938"),
                           before = c(sapply(noise, \(x) sqrt(wc(x, x))), sapply(list(rel(cancer, y4[2:3]), rel(births, y4[2:3])), \(x) sqrt(wc(x, x)))), after = NA),
                tibble(check = c("1940 against the census: cancer, r", "1940 against the census: births, r", "1940 against the census: index, r"), year = "1940", before = c(wcor(i40$a, cen), wcor(i40$b, cen), wcor(i40$log, cen)), after = NA))
neg <- function(e) colSums(pmin(D[, y4] - H[, y4] - e, 0)); a39 <- adj(use = y4)
ck <- bind_rows(ck, tibble(check = "sum of the negative non-violent excesses", year = y4, before = neg(E[, y4]), after = neg(a39)), tibble(check = "sum of the negative non-violent excesses, main", year = "1936-1939", before = sum(n0[n0 < 0]), after = sum(n1[n1 < 0])))
write_csv(ck, "output/tables/intl_spain_displaced_provinces_checks.csv"); cat("\n== checks ==\n"); print(as.data.frame(ck |> mutate(across(c(before, after), ~ round(.x, 2)))), row.names = FALSE)

# figure -------------------------------------------------------------------------------
top <- o |> arrange(-abs(people)) |> head(22) |> mutate(province = fct_reorder(province, people))
g <- ggplot(top, aes(y = province)) + geom_vline(xintercept = 0, colour = "grey50") + geom_segment(aes(x = nonviolent, xend = nonviolent_population, yend = province), colour = "grey65", linewidth = 0.9) +
  geom_errorbar(aes(xmin = lo90, xmax = hi90), width = 0.22, orientation = "y", colour = "#1c4f8f", linewidth = 0.4) +
  geom_point(aes(nonviolent, fill = "Con la población de antes de la guerra"), shape = 21, size = 3) + geom_point(aes(nonviolent_population, fill = "Con la población desplazada"), shape = 21, size = 3) +
  scale_fill_manual(values = c(`Con la población de antes de la guerra` = "white", `Con la población desplazada` = "#2a78d6"), name = NULL) + scale_x_continuous(labels = \(x) format(x, big.mark = ".", decimal.mark = ",", trim = TRUE)) +
  labs(title = "Exceso no violento de 1936–39 con y sin la población desplazada", subtitle = "Las 22 provincias que más cambian. Arriba, las que recibieron gente; abajo, las que la perdieron. Barra: intervalo del 90 %.", x = "Muertes no violentas por encima de lo esperado", y = NULL) +
  theme_minimal(base_size = 11) + theme(legend.position = "bottom", panel.grid.minor = element_blank(), plot.title = element_text(face = "bold"), plot.title.position = "plot")
ggsave("figures/09_international/spain_displaced_provinces.png", g, width = 10, height = 7, bg = "white", dpi = 140)
