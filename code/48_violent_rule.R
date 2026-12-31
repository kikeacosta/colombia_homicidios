# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 48. The rule for the under-registration of violent deaths (functions only)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# One rule for the whole project, chosen on 2026-12-29 among the options of 124
# (option C, "combinada"). Report with the reasons, the evidence and worked
# examples: documents/criterio_subregistro_violentas.md. Sourced by 30, 42, 47,
# 50, 53, 67 and 124; it writes nothing.
#
# V   registered violent deaths (homicide, undetermined intent, legal
#     intervention), by year, sex and age
# f   factor of under-registration, 1950-1997; 1 in every other year:
#       department   f_d = C_d^(-theta)
#       country      f   = sum(H_d C_d^(-theta)) / sum(H_d)
#     C_d is the completeness of the non-violent deaths and H_d the registered
#     homicides of the 15 units of 65; theta (0.47) is the part of the general
#     under-registration that reaches homicides. All three come from the tables
#     of 67. A department takes the completeness of its unit (Cordoba and Sucre
#     that of Bolivar + Cordoba + Sucre): decision of the user, 2026-12-29
# M   conflict homicides of the MSE (27, 51), 1985-2018. The files carry their
#     excess over V, hx = max(M - V, 0), so max(V f, M) = max(V f, V + hx)
# S   enforced disappearances of the MSE (27, 51), 1985-2018
#
#   step 1   V f                         registration
#   step 2   max(V f, M)                 the larger, not the sum: the conflict
#                                        homicides may be registered
#   step 3   max(V f, M) + S             other people, not in the registry (52)
#   step 4   the national total of the year is raised to the count of the
#            Policia or of Romero-Prieto and Meisel-Roca (without the suicides
#            that their figure includes) where they are larger (47, component
#            "crisis")
#
# order    67 reads the non-violent rates of 42, and 42 needs the factor of 67.
#          The rule does not touch the natural and other external rates at ages
#          5+, and 67 leaves out the violent and the crisis deaths, so the loop
#          is harmless: after a new run of 65, run 67, 47, 42, 53, 50, 30, 62
#          and 124, and 67 once more (its totals should not move).
#          If theta itself changes, repeat 67, 47 and 42 before 53: under age 5
#          the non-violent rate is total - violent, so the index moves a little
#
# theta    0.41 until 2026-12-31. 10, 18 and 33 now scale the DANE population to
#          WPP (138); completeness is still capped at 1 (0.43 without the cap):
#          decision of the user, 2026-12-31
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
violent_theta_last <- 1997   # after the 1998 certificate the test of 67 finds no relation with completeness

violent_theta <- function() {
  x <- readr::read_csv("output/tables/homicide_underreg_theta.csv", show_col_types = FALSE)
  x <- x[x$level == "department" & x$per == "1985-1997", ]
  stopifnot(nrow(x) == 3)   # the three measures of completeness that 67 averages
  mean(x$slope)
}

# national factor by year, 1950-2023
violent_factor_national <- function(theta = violent_theta()) {
  u <- readr::read_csv("output/tables/homicide_total_dept_1950-2019.csv", show_col_types = FALSE)
  u <- u[u$year <= violent_theta_last, ]
  stopifnot(!anyNA(u$completeness_index), all(u$completeness_index > 0 & u$completeness_index <= 1), setequal(u$year, 1950:violent_theta_last))
  f <- tapply(u$hom_reg * u$completeness_index^(-theta), u$year, sum) / tapply(u$hom_reg, u$year, sum)
  dplyr::tibble(year = 1950:2023, factor_theta = dplyr::coalesce(as.numeric(f[as.character(1950:2023)]), 1))
}

# unit of 65 and 67 of each department code; every other code (Choco, La Guajira,
# Meta, Caqueta, the Amazon group "9X", the old territories "TN") is "territorios"
violent_unit_of <- function(cod) {
  u <- c("05" = "antioquia", "08" = "atlantico", "13" = "bolivar", "23" = "bolivar", "70" = "bolivar", "15" = "boyaca", "17" = "caldas", "63" = "caldas",
         "66" = "caldas", "19" = "cauca", "11" = "cundinamarca", "25" = "cundinamarca", "41" = "huila", "47" = "magdalena", "20" = "magdalena",
         "52" = "narino", "54" = "norte_de_santander", "68" = "santander", "73" = "tolima", "76" = "valle_del_cauca")
  dplyr::coalesce(unname(u[cod]), "territorios")
}

# factor of each department code and year (1 outside 1950-1997)
violent_factor_dept <- function(cod, year, theta = violent_theta()) {
  u <- readr::read_csv("output/tables/homicide_total_dept_1950-2019.csv", show_col_types = FALSE)
  cc <- u$completeness_index[match(paste(violent_unit_of(cod), year), paste(u$unit, u$year))]
  inside <- year >= 1950 & year <= violent_theta_last
  stopifnot(!anyNA(cc[inside]))
  ifelse(inside, cc^(-theta), 1)
}

# steps 1 to 3
violent_total <- function(v, f, hx, dsp) pmax(v * f, v + hx) + dsp

# Romero-Prieto and Meisel-Roca (2019), Cuadro 1, without the suicides. Their "muertes
# violentas" are homicides AND suicides (section 2.3, equation 7, and note of the
# appendix): the deaths of their life tables x the share of the two causes in the
# registered deaths. The suicides are already in "other external" of 42, so they are
# taken out here (2026-12-30; before that date they were counted twice), by sex:
#   homicides = their figure x V / (V + registered suicides)
# V are the registered violent deaths of 40. Their method assumes the same omission
# for all causes, so the share of the registry is also the share in their figure.
# Suicides: DANE yearbook 1951-1952 (cause 40; by sex in 1951-1952, 1950 with the
# women's share of 1951) and WHO from 1953 (list 07A, A148; list 08A, from 1968, A147)
violent_rm_floor <- function() {
  wide <- readr::read_csv("data_input/reference/romero_meisel_2019_violent_deaths_1945_1969.csv", show_col_types = FALSE)
  rm <- rbind(data.frame(year = wide$year, sex = "m", rm_all = wide$male_all), data.frame(year = wide$year, sex = "f", rm_all = wide$female_all))
  rm <- rm[rm$year >= 1950, ]
  who <- readr::read_csv("data_input/reference/who_causes_age_colombia_1953-1977.csv", show_col_types = FALSE)
  who <- who[who$Year <= 1969 & who$Sex %in% 1:2 & ((who$List == "07A" & who$Cause == "A148") | (who$List == "08A" & who$Cause == "A147")), ]
  s53 <- aggregate(list(suicides = who$Deaths1), list(year = who$Year, sex = c("m", "f")[who$Sex]), sum)
  y51 <- readr::read_csv("data_input/historical/dane_defunciones_causas_edad_1951_1952.csv", show_col_types = FALSE, col_types = readr::cols(edad = "c"))
  y51 <- y51[y51$num_causa == 40, ]
  s51 <- aggregate(list(suicides = y51$defunciones), list(year = y51$anio, sex = ifelse(y51$sexo == "hombres", "m", "f")), sum)
  t45 <- readr::read_csv("data_input/historical/dane_defunciones_causas_1949_1952_nacional.csv", show_col_types = FALSE, col_types = readr::cols(num_causa = "c"))
  t45 <- t45[t45$num_causa == "40", ]
  stopifnot(sum(s51$suicides[s51$year == 1951]) == t45$d1951, sum(s51$suicides[s51$year == 1952]) == t45$d1952)
  s50 <- s51[s51$year == 1951, ]; s50$year <- 1950; s50$suicides <- t45$d1950 * s50$suicides / sum(s50$suicides)
  s <- rbind(s50, s51, s53)
  v <- readr::read_csv("output/tables/deaths_components_registered_1950-2023.csv", show_col_types = FALSE)
  v <- aggregate(list(v = v$violent), list(year = v$year, sex = v$sex), sum)
  x <- merge(merge(rm, s, by = c("year", "sex")), v, by = c("year", "sex"))
  stopifnot(nrow(x) == 40, !anyNA(x))   # 1950-1969, two sexes
  x$rm <- x$rm_all * x$v / (x$v + x$suicides)
  out <- aggregate(cbind(rm, rm_all, suicides) ~ year, x, sum)
  dplyr::as_tibble(out)
}

