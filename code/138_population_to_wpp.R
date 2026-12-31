# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 138. Population of the departments scaled to WPP 2024 (function, sourced)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# DANE's retroprojection 1985-2017 has too many old people, above all men in
# the first years (80+ in 1985: 400 thousand, against 158 thousand in WPP 2024;
# the 85+ group then falls until 1995). Every department is multiplied by
# the same factor, WPP / DANE for the whole country, by year, sex and age: the departments keep DANE's distribution
# within each age and add up to the population of the national series (42).
#
# pop_to_wpp(d): d has year, sex ("m"/"f"), age (lower limit) and pop, one or
# many rows per year, sex and age; ages above `open` are scaled as one group.
# The rows must cover the whole country. NA populations stay NA.
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pop_to_wpp <- function(d, open = 80) {
  w <- read_csv("data_input/reference/wpp2024_colombia_pop_single_age_1950-2023.csv", show_col_types = FALSE) |>
    select(year = Time, a = AgeGrpStart, m = PopMale, f = PopFemale) |>
    pivot_longer(c(m, f), names_to = "sex", values_to = "w") |> mutate(w = w * 1000)
  stopifnot(all(d$sex %in% c("m", "f")), !anyNA(d$age), all(d$year %in% w$year))
  d <- d |> mutate(.a = pmin(age, open))
  low <- sort(unique(d$.a))
  w <- w |> mutate(.a = low[findInterval(a, low)]) |> summarise(w = sum(w), .by = c(year, sex, .a))
  n <- nrow(d)
  d <- d |> left_join(w, by = c("year", "sex", ".a")) |> mutate(pop = pop * w / sum(pop, na.rm = TRUE), .by = c(year, sex, .a)) |> select(-w, -.a)
  stopifnot(nrow(d) == n)
  d
}
