# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 70. Functions to validate the sex-ratio model of homicides in any country
#     with deaths by unit, year, sex and cause (sourced by 72; nothing runs
#     here)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# The core of the Colombian model of 65, without what is specific to the
# Colombian sources (anuarios with gross errors, Policia, WHO constraint, two
# eras). What is left is the question that travels: how well does the sex
# ratio of all deaths recover the homicides of a unit when they are hidden?
#
# data     one row per unit and year: deaths of men and women (dm, df), all
#          deaths (d, with unknown sex) and violent deaths (h), built by
#          intl_data() from a long panel (country, unit, unit_label, year,
#          sex, age_band, cause, deaths). "violent" = homicide + legal
#          intervention + undetermined intent, as in Colombia
# model    state-space, by unit k and year t, two states that follow random
#          walks:
#            eta   log share of violent deaths in all deaths
#            u     deviation of the non-violent log sex ratio of the unit
#                  from the national one (rho_t)
#          observations:
#            y_e  = eta + e,                        var = s_e^2 + 1/h
#            y_sr = g(rho_t + u, eta) + e,          var = s_0^2 + 1/dm + 1/df
#          g is the accounting identity of 65 with pi = share of men among
#          the violent deaths, measured in the data of the country. rho_t
#          comes from the national deaths by sex and the national share of
#          violent deaths, as in 65 (so in the hidden blocks rho_t still
#          knows the national level of violence; a small leak, see 65)
#          the units are independent given rho_t: extended Kalman filter and
#          RTS smoother unit by unit, parameters (s_eta, s_u, s_0) common to
#          all units, by maximum likelihood; s_e fixed at 0.03 as in 65
# validation  blocks of years in which y_e is hidden for every unit:
#            N   nothing in the block (y_sr hidden too): interpolation
#            S   sex ratio in the block
#            ST  S, then rescaled to the national total of the year
#          parameters from the fit with all the data, as in 65
#          (intl_validate). fully out of sample, everything estimated without
#          the block: intl_validate_visible, used by 116
# intervals intl_widen() corrects the sd of the backcast (117); not applied
#          unless called
# versions the state-space model can run on the log of the violent share (as
#          in 65) or on its logit, and with the share of men among the
#          violent deaths fixed (as in 65) or as a third state per unit (the
#          compositional versions; see 78)
# simple   the benchmark of 69: negative binomial mixed model
#            h ~ national share + log sex ratio (slope by unit) + offset(log d)
#          refitted without each block and rescaled to the national total
#          (B0 the same without the sex ratio). the offset is the deaths, not
#          the population, so that no population file is needed
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

intl_violent <- c("homicide", "legal", "undetermined")
intl_s_e <- 0.03
intl_z90 <- qnorm(0.95)

# cause groups from the underlying cause, shared by the panel scripts (71, 73, ...)
#   homicide        ICD-9 E960-E969            ICD-10 X85-Y09, Y87.1
#   legal           ICD-9 E970-E978            ICD-10 Y35, Y89.0
#   undetermined    ICD-9 E980-E989            ICD-10 Y10-Y34, Y87.2
#   other_external  the rest of E800-E999 / V01-Y98
#   other           everything else
# ICD-9: the external causes come without the letter E (800-999) in the
# underlying-cause field of the mortality files
intl_cause_icd9 <- function(code) {
  n <- suppressWarnings(as.integer(substr(code, 1, 3)))
  data.table::fcase(is.na(n), "other",
                    n >= 960 & n <= 969, "homicide",
                    n >= 970 & n <= 978, "legal",
                    n >= 980 & n <= 989, "undetermined",
                    n >= 800 & n <= 999, "other_external",
                    default = "other")
}
intl_cause_icd10 <- function(code) {
  c3 <- substr(code, 1, 3); c4 <- substr(code, 1, 4)
  l <- substr(c3, 1, 1); n <- suppressWarnings(as.integer(substr(c3, 2, 3)))
  data.table::fcase(c4 == "Y871", "homicide", c4 == "Y890", "legal", c4 == "Y872", "undetermined",
                    (l == "X" & n >= 85) | (l == "Y" & n <= 9), "homicide",
                    c3 == "Y35", "legal",
                    l == "Y" & n >= 10 & n <= 34, "undetermined",
                    l %in% c("V", "W", "X", "Y"), "other_external",
                    default = "other")
}

# unit-year data from the long panel. ages: "all" or one or more age bands
intl_data <- function(panel, ages = "all", violent = intl_violent) {
  p <- if (identical(ages, "all")) panel else dplyr::filter(panel, age_band %in% ages)
  p |>
    dplyr::summarise(
      d = sum(deaths), dm = sum(deaths[sex == "m"]), df = sum(deaths[sex == "f"]),
      h = sum(deaths[cause %in% violent]), hm = sum(deaths[cause %in% violent & sex == "m"]),
      hf = sum(deaths[cause %in% violent & sex == "f"]),
      .by = c(country, unit, unit_label, year)
    ) |>
    dplyr::arrange(unit, year)
}

# link: "log" (the share of violent deaths in logs, as in 65; it is capped at
#   0.9 inside g) or "logit" (the log-ratio of violent to non-violent deaths,
#   bounded between 0 and 1: the compositional version)
intl_link <- function(p, link) if (link == "logit") qlogis(p) else log(p)
intl_inv <- function(x, link) if (link == "logit") plogis(x) else exp(x)

# log sex ratio of all deaths given the non-violent log sex ratio (delta), the
# violent share on the scale of `link` (eta) and the share of men among the
# violent deaths (pi_m)
intl_g <- function(delta, eta, pi_m, link = "log") {
  h <- if (link == "logit") plogis(eta) else pmin(exp(eta), 0.9)
  ed <- exp(delta)
  log((1 - h) * ed + h * pi_m * (1 + ed)) - log((1 - h) + h * (1 - pi_m) * (1 + ed))
}

# national quantities and the observations of the model
# pi_m: share of men among the violent deaths; measured in the data unless given
# y_pi: logit of the share of men among the violent deaths of the unit-year,
#   for the version with a free share (NA where the sex of the victims is unknown)
intl_model_data <- function(dat, pi_m = NULL, link = "log") {
  if (is.null(pi_m)) pi_m <- sum(dat$hm) / sum(dat$hm + dat$hf)
  nat <- dat |>
    dplyr::summarise(d = sum(d), dm = sum(dm), df = sum(df), h = sum(h), .by = year) |>
    dplyr::mutate(v_share = h / d, male_share = dm / (dm + df),
                  m0 = (male_share - v_share * pi_m) / (1 - v_share), rho = log(m0 / (1 - m0)))
  md <- dat |>
    dplyr::left_join(dplyr::select(nat, year, rho, h_nat = h, d_nat = d), by = "year") |>
    dplyr::mutate(
      y_sr = ifelse(dm > 0 & df > 0, log(dm / df), NA), q_sr = 1 / dm + 1 / df,
      y_e = ifelse(h > 0 & h < d, intl_link(h / d, link), NA),
      q_e = if (link == "logit") 1 / h + 1 / (d - h) else 1 / h,
      y_pi = ifelse(!is.na(hm) & !is.na(hf) & hm > 0 & hf > 0, qlogis(hm / (hm + hf)), NA),
      q_pi = 1 / hm + 1 / hf
    )
  list(md = md, nat = nat, pi_m = pi_m, link = link)
}

# filter and smoother for one unit. z: rows of one unit sorted by year.
# states: eta (violent share on the scale of `link`), u, and with free_pi a
# third one, the logit of the share of men among the violent deaths, a random
# walk with sd par[4] observed through y_pi
# change = TRUE adds sd_change, the sd of eta[t] - eta[t - 1] given all the data
# (from the covariance of consecutive years in the smoother); sd_u = TRUE adds
# the sd of u
intl_kf_unit <- function(z, par, pi_m, x0, smooth = FALSE, link = "log", free_pi = FALSE, change = FALSE, sd_u = FALSE) {
  n <- nrow(z)
  k <- if (free_pi) 3 else 2
  Q <- diag(c(par[1]^2, par[2]^2, if (free_pi) par[4]^2), k)
  x <- x0[seq_len(k)]
  P <- diag(c(2, 0.3, 0.5)[seq_len(k)]^2, k)
  ll <- 0
  if (smooth) { xp <- xf <- matrix(NA, n, k); Pp <- Pf <- array(NA, c(k, k, n)) }
  upd <- function(H, innov, R) {
    S <- drop(H %*% P %*% H) + R
    K <- drop(P %*% H) / S
    x <<- x + K * innov
    P <<- P - tcrossprod(K, drop(H %*% P))
    ll <<- ll - 0.5 * (log(2 * pi * S) + innov^2 / S)
  }
  gx <- function(s, rho) intl_g(rho + s[2], s[1], if (free_pi) plogis(s[3]) else pi_m, link)
  for (t in seq_len(n)) {
    if (t > 1) P <- P + Q
    if (smooth) { xp[t, ] <- x; Pp[, , t] <- P }
    if (!is.na(z$y_sr[t])) {
      g0 <- gx(x, z$rho[t])
      H <- vapply(seq_len(k), function(j) { s <- x; s[j] <- s[j] + 1e-5; (gx(s, z$rho[t]) - g0) / 1e-5 }, numeric(1))
      upd(H, z$y_sr[t] - g0, par[3]^2 + z$q_sr[t])
    }
    if (!is.na(z$y_e[t])) upd(c(1, 0, 0)[seq_len(k)], z$y_e[t] - x[1], intl_s_e^2 + z$q_e[t])
    if (free_pi && !is.na(z$y_pi[t])) upd(c(0, 0, 1), z$y_pi[t] - x[3], intl_s_e^2 + z$q_pi[t])
    if (smooth) { xf[t, ] <- x; Pf[, , t] <- P }
  }
  if (!smooth) return(ll)
  xs <- xf; Ps <- Pf
  v_ch <- rep(NA_real_, n)
  for (t in rev(seq_len(n - 1))) {
    C <- Pf[, , t] %*% solve(Pp[, , t + 1])
    xs[t, ] <- xf[t, ] + drop(C %*% (xs[t + 1, ] - xp[t + 1, ]))
    Ps[, , t] <- Pf[, , t] + C %*% (Ps[, , t + 1] - Pp[, , t + 1]) %*% t(C)
    v_ch[t + 1] <- Ps[1, 1, t + 1] + Ps[1, 1, t] - 2 * (Ps[, , t + 1] %*% t(C))[1, 1]
  }
  out <- data.frame(eta = xs[, 1], sd_eta = sqrt(pmax(Ps[1, 1, ], 0)), u = xs[, 2])
  if (free_pi) out$pi_hat <- plogis(xs[, 3])
  if (sd_u) out$sd_u <- sqrt(pmax(Ps[2, 2, ], 0))
  if (change) out$sd_change <- sqrt(pmax(v_ch, 0))
  out
}

# x0: starting state of every unit; by default the violent share of all the
# rows of md (which must then have no missing h), no deviation and pi_m
intl_run <- function(md, par, pi_m, smooth = FALSE, link = "log", free_pi = FALSE, x0 = NULL, change = FALSE) {
  if (is.null(x0)) x0 <- c(intl_link(sum(md$h) / sum(md$d), link), 0, qlogis(pi_m))
  parts <- split(md, md$unit)
  if (!smooth) return(sum(vapply(parts, intl_kf_unit, numeric(1), par = par, pi_m = pi_m, x0 = x0, link = link, free_pi = free_pi)))
  dplyr::bind_rows(lapply(parts, function(z) cbind(z, intl_kf_unit(z, par, pi_m, x0, smooth = TRUE, link = link, free_pi = free_pi, change = change))))
}

intl_fit <- function(md, pi_m, starts = list(c(0.15, 0.01, 0.02), c(0.08, 0.03, 0.05)), link = "log", free_pi = FALSE, x0 = NULL, fast = FALSE) {
  if (fast) w <- intl_ll_prepare(md)
  nll <- function(lp) if (fast) -intl_ll(w, exp(lp), pi_m, x0, link) else -intl_run(md, exp(lp), pi_m, link = link, free_pi = free_pi, x0 = x0)
  if (free_pi) starts <- lapply(starts, function(s) c(s, 0.05))
  best <- NULL
  for (s in starts) {
    o <- optim(log(s), nll, method = "BFGS", control = list(maxit = 300))
    if (is.null(best) || o$value < best$value) best <- o
  }
  list(par = setNames(exp(best$par), c("s_eta", "s_u", "s_0", if (free_pi) "s_pi")), loglik = -best$value, convergence = best$convergence)
}

# hidden blocks, state-space model. returns one row per block, variant and unit-year of the block
# (y_pi, the sex of the victims, is hidden with the counts)
intl_validate <- function(md, par, pi_m, blocks, link = "log", free_pi = FALSE) {
  out <- list()
  for (b in names(blocks)) {
    inb <- md$year %in% blocks[[b]]
    for (v in c("N: nothing in the block", "S: sex ratio")) {
      dat <- md
      dat$y_e[inb] <- NA
      dat$y_pi[inb] <- NA
      if (v == "N: nothing in the block") dat$y_sr[inb] <- NA
      sm <- intl_run(dat, par, pi_m, smooth = TRUE, link = link, free_pi = free_pi)
      sm$truth <- md$y_e[match(paste(sm$unit, sm$year), paste(md$unit, md$year))]
      out[[length(out) + 1]] <- sm |>
        dplyr::filter(year %in% blocks[[b]], !is.na(truth)) |>
        dplyr::transmute(block = b, model = v, unit, unit_label, year, d, hom_obs = h, hom_pred = intl_inv(eta, link) * d,
                         hom_lo90 = intl_inv(eta - intl_z90 * sd_eta, link) * d, hom_hi90 = intl_inv(eta + intl_z90 * sd_eta, link) * d,
                         covered90 = abs(truth - eta) <= intl_z90 * sqrt(sd_eta^2 + intl_s_e^2 + q_e))
    }
  }
  out <- dplyr::bind_rows(out)
  st <- out |> dplyr::filter(model == "S: sex ratio") |>
    dplyr::mutate(model = "ST: sex ratio + national total", k = sum(hom_obs) / sum(hom_pred), hom_pred = hom_pred * k,
                  hom_lo90 = NA, hom_hi90 = NA, covered90 = NA, .by = c(block, year)) |>
    dplyr::select(-k)
  dplyr::bind_rows(out, st) |> dplyr::mutate(family = "state-space")
}

# hidden blocks, simple benchmark (69)
intl_simple <- function(md, blocks) {
  cells <- md |> dplyr::filter(!is.na(y_e), !is.na(y_sr)) |>
    dplyr::mutate(log_nat = log(h_nat / d_nat), lsr_c = y_sr - mean(y_sr))
  forms <- list(
    "B0: national total" = h ~ log_nat + (1 | unit) + offset(log(d)),
    "B1: sex ratio + national total" = h ~ log_nat + lsr_c + (1 + lsr_c | unit) + offset(log(d))
  )
  fit1 <- function(f, dat) {
    m <- tryCatch(suppressWarnings(glmmTMB::glmmTMB(f, data = dat, family = glmmTMB::nbinom2)), error = function(e) NULL)
    bad <- is.null(m) || !isTRUE(m$sdr$pdHess) || m$fit$convergence != 0
    if (bad && grepl("1 + lsr_c | unit", deparse1(f), fixed = TRUE)) {
      f2 <- as.formula(gsub("(1 + lsr_c | unit)", "(1 | unit) + (0 + lsr_c | unit)", deparse1(f), fixed = TRUE))
      m2 <- tryCatch(suppressWarnings(glmmTMB::glmmTMB(f2, data = dat, family = glmmTMB::nbinom2)), error = function(e) NULL)
      if (!is.null(m2)) return(list(m = m2, note = "uncorrelated"))
    }
    list(m = m, note = if (bad) "not converged" else "ok")
  }
  out <- list()
  for (b in names(blocks)) {
    inb <- cells$year %in% blocks[[b]]
    for (mn in names(forms)) {
      ft <- fit1(forms[[mn]], cells[!inb, ])
      if (is.null(ft$m)) next
      test <- cells[inb, ]
      mu <- predict(ft$m, newdata = test, type = "response")
      out[[length(out) + 1]] <- test |>
        dplyr::transmute(block = b, model = mn, unit, unit_label, year, d, hom_obs = h, hom_raw = mu, covered90 = NA, note = ft$note) |>
        dplyr::mutate(hom_pred = hom_raw * sum(hom_obs) / sum(hom_raw), .by = year) |>
        dplyr::select(-hom_raw)
    }
  }
  dplyr::bind_rows(out) |> dplyr::mutate(family = "simple")
}

intl_scores <- function(pred, by = c("block", "family", "model")) {
  pred |>
    dplyr::mutate(lr = log(hom_pred / hom_obs)) |>
    dplyr::summarise(n = dplyr::n(), units = dplyr::n_distinct(unit),
                     median_abs_error_pct = 100 * median(abs(exp(lr) - 1)),
                     p90_abs_error_pct = 100 * unname(quantile(abs(exp(lr) - 1), 0.9)),
                     rmse_log = sqrt(mean(lr^2)), bias_log = mean(lr),
                     coverage90 = if (all(is.na(covered90))) NA_real_ else mean(covered90, na.rm = TRUE),
                     violent_share_pct = 100 * sum(hom_obs) / sum(d),
                     .by = dplyr::all_of(by))
}

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# fully out-of-sample version of the hidden blocks (116)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# intl_validate() takes from the hidden years, besides the parameters, the share
# of men among the violent deaths, the starting state and rho_t. Here the
# violent deaths of the hidden years are erased (NA) before anything is
# computed, so nothing can come from them.

# the log-likelihood of intl_run() for all the units at once (two states, fixed
# pi_m): the same filter, with the 2 x 2 algebra written out and vectorised over
# units. tens of times faster, and equal to intl_run() (checked in 116)
intl_ll_prepare <- function(md) {
  r <- ave(md$year, md$unit, FUN = seq_along); u <- match(md$unit, unique(md$unit))
  m <- function(x) { a <- matrix(NA_real_, max(u), max(r)); a[cbind(u, r)] <- x; a }
  list(y_sr = m(md$y_sr), q_sr = m(md$q_sr), y_e = m(md$y_e), q_e = m(md$q_e), rho = m(md$rho))
}
intl_ll <- function(w, par, pi_m, x0, link = "log") {
  K <- nrow(w$y_e)
  x1 <- rep(x0[1], K); x2 <- rep(x0[2], K)
  p11 <- rep(4, K); p12 <- rep(0, K); p22 <- rep(0.3^2, K)
  ll <- 0
  for (t in seq_len(ncol(w$y_e))) {
    if (t > 1) { p11 <- p11 + par[1]^2; p22 <- p22 + par[2]^2 }
    i <- which(!is.na(w$y_sr[, t]))
    if (length(i)) {
      rho <- w$rho[i, t]
      g0 <- intl_g(rho + x2[i], x1[i], pi_m, link)
      h1 <- (intl_g(rho + x2[i], x1[i] + 1e-5, pi_m, link) - g0) / 1e-5
      h2 <- (intl_g(rho + x2[i] + 1e-5, x1[i], pi_m, link) - g0) / 1e-5
      a <- p11[i] * h1 + p12[i] * h2; b <- p12[i] * h1 + p22[i] * h2
      S <- h1 * a + h2 * b + par[3]^2 + w$q_sr[i, t]
      v <- w$y_sr[i, t] - g0
      x1[i] <- x1[i] + a / S * v; x2[i] <- x2[i] + b / S * v
      p11[i] <- p11[i] - a * a / S; p12[i] <- p12[i] - a * b / S; p22[i] <- p22[i] - b * b / S
      ll <- ll - 0.5 * sum(log(2 * pi * S) + v^2 / S)
    }
    i <- which(!is.na(w$y_e[, t]))
    if (length(i)) {
      S <- p11[i] + intl_s_e^2 + w$q_e[i, t]; v <- w$y_e[i, t] - x1[i]
      a <- p11[i]; b <- p12[i]
      x1[i] <- x1[i] + a / S * v; x2[i] <- x2[i] + b / S * v
      p11[i] <- p11[i] - a * a / S; p12[i] <- p12[i] - a * b / S; p22[i] <- p22[i] - b * b / S
      ll <- ll - 0.5 * sum(log(2 * pi * S) + v^2 / S)
    }
  }
  ll
}

# distance in years from each year to the nearest year with data before (kb)
# and after it (ka); Inf where there is none
intl_distance <- function(year, visible) {
  data.frame(kb = vapply(year, function(y) { v <- visible[visible <= y]; if (length(v)) y - max(v) else Inf }, numeric(1)),
             ka = vapply(year, function(y) { v <- visible[visible >= y]; if (length(v)) min(v) - y else Inf }, numeric(1)))
}

# observations of the model from data with NA in h, hm and hf in the hidden
# years. pi_m, the starting state and rho_t come from the visible years only.
# rho_t of the hidden years is estimated: the national deaths go through the
# same state-space model as one unit whose second state is rho itself, fitted
# on the visible years. sd_rho is its uncertainty (0 where h is known)
# h_nat: national violent deaths by year (data.frame year, h) when that total is
#   known in the hidden years (the ST case); rho_t then comes from it
intl_model_data_visible <- function(dat, pi_m = NULL, link = "log", h_nat = NULL) {
  vis <- !is.na(dat$h)
  if (is.null(pi_m)) {
    k <- vis & !is.na(dat$hm) & !is.na(dat$hf)
    pi_m <- sum(dat$hm[k]) / sum(dat$hm[k] + dat$hf[k])
  }
  md <- intl_model_data(dat, pi_m = pi_m, link = link)$md
  nat <- dat |> dplyr::summarise(d = sum(d), dm = sum(dm), df = sum(df), h = sum(h), .by = year) |> dplyr::arrange(year)
  if (!is.null(h_nat)) nat$h <- h_nat$h[match(nat$year, h_nat$year)]
  v <- nat$h / nat$d
  m0 <- (nat$dm / (nat$dm + nat$df) - v * pi_m) / (1 - v)
  nat$rho <- log(m0 / (1 - m0)); nat$sd_rho <- 0
  hid <- is.na(nat$h)
  par_nat <- NULL
  if (any(hid)) {
    z <- nat |> dplyr::transmute(unit = "national", year, d, h, rho = 0, y_sr = log(dm / df), q_sr = 1 / dm + 1 / df,
                                 y_e = intl_link(h / d, link), q_e = if (link == "logit") 1 / h + 1 / (d - h) else 1 / h, y_pi = NA_real_)
    x0n <- c(intl_link(sum(nat$h[!hid]) / sum(nat$d[!hid]), link), mean(nat$rho[!hid]))
    par_nat <- intl_fit(z, pi_m, link = link, x0 = x0n, fast = TRUE)$par
    k2 <- intl_kf_national(z, par_nat, pi_m, x0n, link)
    nat$rho[hid] <- k2$rho[hid]; nat$sd_rho[hid] <- k2$sd_rho[hid]
  }
  i <- match(md$year, nat$year)
  md$rho <- nat$rho[i]; md$sd_rho <- nat$sd_rho[i]
  list(md = md, nat = nat, pi_m = pi_m, link = link, par_nat = par_nat,
       x0 = c(intl_link(sum(dat$h[vis]) / sum(dat$d[vis]), link), 0, qlogis(pi_m)))
}
# smoothed second state of the national series and its sd
intl_kf_national <- function(z, par, pi_m, x0, link) {
  s <- intl_kf_unit(z, par, pi_m, x0, smooth = TRUE, link = link, sd_u = TRUE)
  data.frame(rho = s$u, sd_rho = s$sd_u)
}

# hidden blocks with everything re-estimated without the block. dat: unit-year
# data (d, dm, df, h, hm, hf). pi_m: only if it is an outside assumption, not a
# measurement (Colombia, 0.90)
#   variants  N   nothing in the block
#             S   sex ratio; rho_t estimated, nothing known about the violence
#                 of the hidden years, national or by unit
#             SN  sex ratio, with rho_t from the national total of the year, as
#                 in intl_validate(); ST is SN rescaled to that total
# sd_eta includes the uncertainty of rho_t, common to all units: the change of
# eta when the whole path of rho_t moves by one sd. hom_lo90 and hom_hi90 are for
# the expected deaths; covered90 adds the noise of the observed count as in
# intl_validate() and covered90_pred does it with the predicted count, which
# uses nothing of the hidden year
# kb, ka: years to the nearest visible year before and after
# y_change, d_change, sd_change: observed and predicted change of eta since the
# year before, when that year is hidden too, and the sd of the prediction
intl_validate_visible <- function(dat, blocks, pi_m = NULL, link = "log", variants = c("N", "S", "SN")) {
  lab <- c(N = "N: nothing in the block", S = "S: sex ratio", SN = "SN: sex ratio, national level known")
  full <- intl_model_data(dat, pi_m = if (is.null(pi_m)) 0.9 else pi_m, link = link)$md # only for the truth, y_e and q_e
  h_nat <- dplyr::summarise(dat, h = sum(h), .by = year)
  pred <- list(); pars <- list()
  for (b in names(blocks)) {
    hid <- dat$year %in% blocks[[b]]
    dv <- dat; dv$h[hid] <- NA; dv$hm[hid] <- NA; dv$hf[hid] <- NA
    dist <- intl_distance(sort(unique(dat$year)), setdiff(unique(dat$year), blocks[[b]]))
    dist$year <- sort(unique(dat$year))
    for (v in variants) {
      m <- intl_model_data_visible(dv, pi_m = pi_m, link = link, h_nat = if (v == "SN") h_nat)
      md <- m$md
      if (v == "N") md$y_sr[md$year %in% blocks[[b]]] <- NA
      ft <- intl_fit(md, m$pi_m, link = link, x0 = m$x0, fast = TRUE)
      sm <- intl_run(md, ft$par, m$pi_m, smooth = TRUE, link = link, x0 = m$x0, change = TRUE)
      if (v == "S") {
        up <- intl_run(dplyr::mutate(md, rho = rho + sd_rho), ft$par, m$pi_m, smooth = TRUE, link = link, x0 = m$x0)
        shift <- up$eta - sm$eta
        sm$sd_eta <- sqrt(sm$sd_eta^2 + shift^2)
      }
      i <- match(paste(sm$unit, sm$year), paste(full$unit, full$year))
      sm$truth <- full$y_e[i]; sm$q_e <- full$q_e[i]; sm$hom_obs <- full$h[i]
      pars[[length(pars) + 1]] <- data.frame(block = b, model = lab[[v]], link = link, pi_m = m$pi_m, s_eta = ft$par[[1]], s_u = ft$par[[2]], s_0 = ft$par[[3]],
                                             loglik = ft$loglik, convergence = ft$convergence, row.names = NULL)
      pred[[length(pred) + 1]] <- sm |>
        dplyr::left_join(dist, by = "year") |>
        dplyr::arrange(unit, year) |>
        dplyr::mutate(prev = dplyr::lag(year) == year - 1 & dplyr::lag(year) %in% blocks[[b]],
                      y_change = ifelse(prev, truth - dplyr::lag(truth), NA), d_change = ifelse(prev, eta - dplyr::lag(eta), NA),
                      sd_change = ifelse(prev, sd_change, NA), q_change = ifelse(prev, q_e + dplyr::lag(q_e), NA), .by = unit) |>
        dplyr::filter(year %in% blocks[[b]]) |>
        dplyr::mutate(hom_pred = intl_inv(eta, link) * d,
                      q_pred = if (link == "logit") 1 / hom_pred + 1 / (d - hom_pred) else 1 / hom_pred) |>
        dplyr::transmute(block = b, model = lab[[v]], unit, unit_label, year, kb, ka, d, hom_obs, hom_pred,
                         hom_lo90 = intl_inv(eta - intl_z90 * sd_eta, link) * d, hom_hi90 = intl_inv(eta + intl_z90 * sd_eta, link) * d,
                         truth, eta, sd_eta, q_obs = q_e, q_pred,
                         covered90 = abs(truth - eta) <= intl_z90 * sqrt(sd_eta^2 + intl_s_e^2 + q_e),
                         covered90_pred = abs(truth - eta) <= intl_z90 * sqrt(sd_eta^2 + intl_s_e^2 + q_pred),
                         y_change, d_change, sd_change, q_change)
    }
  }
  pred <- dplyr::bind_rows(pred)
  st <- pred |> dplyr::filter(model == lab[["SN"]]) |>
    dplyr::mutate(model = "ST: sex ratio + national total", hom_pred = hom_pred * sum(hom_obs) / sum(hom_pred),
                  eta = intl_link(hom_pred / d, link), dplyr::across(c(hom_lo90, hom_hi90, sd_eta, covered90, covered90_pred, d_change, sd_change), \(x) NA), .by = c(block, year)) |>
    dplyr::arrange(block, unit, year) |>
    dplyr::mutate(d_change = ifelse(is.na(y_change), NA, eta - dplyr::lag(eta)), .by = c(block, unit))
  list(pred = dplyr::bind_rows(pred, st) |> dplyr::mutate(family = "state-space", link = link), pars = dplyr::bind_rows(pars))
}

# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# wider intervals far from the data (117)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# In a backcast the intervals of the model are too narrow: the non-violent sex
# ratio of a unit drifts for years in one direction, which a random walk with
# the speed of the known years does not expect. intl_widen() gives a larger sd
# of eta that grows with the distance to the known years. It changes no
# estimate, and nothing calls it by default: intl_run(), intl_validate() and
# the published tables stay as they were.
#
#   sd_eta    sd of eta from the smoother (intl_run())
#   kb, ka    years to the nearest year with violent deaths by unit, before and
#             after (intl_distance()); Inf where there is none, 0 in a known year
#   link      scale of eta: "log" or "logit" (the one of 65)
#   national  "known" if rho_t uses the national total of violent deaths of the
#             year, as in 65; "estimated" if it does not
#   form, b   to use another correction than the calibrated one
# value: the corrected sd. the 90 % interval of the expected deaths is then
#   intl_inv(eta -+ intl_z90 * sd, link) * d; for a count observed with error,
#   add intl_s_e^2 + 1 / (predicted deaths) to the variance
# example (Colombia, unit-years before 1979 without a usable count):
#   k <- intl_distance(x$year, years_with_counts)
#   sd <- intl_widen(x$sd_eta, k$kb, k$ka, link = "logit", national = "known")
#
#   between   TRUE corrects also the years between two known years. FALSE by
#             default: those intervals are already right (90-96 %) and with the
#             correction they hold the truth 90-100 % of the times
# correction ("add_rw"): variance = sd_eta^2 + b^2 * k, a second random walk that
#   starts at the nearest known year. k = 1 / (1 / kb + 1 / ka): the distance to
#   it outside the data, at most a quarter of the gap between two known years.
#   with b = 0.104, 15 years away the sd grows from, say, 0.18 to 0.44
# limits: calibrated on backcasts of 10 to 35 years with violence at 1-25 % of
#   deaths. it does not cover a jump of violence without precedent (Ecuador
#   2021-2024), nor a bias common to all the units of a country (Brazil 1979-93)

# corrected sd from the sd of the model (s), the distance (k) and one number (b)
intl_widen_forms <- list(
  none         = function(s, k, b) s,
  constant     = function(s, k, b) s * (1 + b),
  scale_rw     = function(s, k, b) s * sqrt(1 + b * k),
  scale_linear = function(s, k, b) s * (1 + b * k),
  add_rw       = function(s, k, b) sqrt(s^2 + b^2 * k),
  add_linear   = function(s, k, b) sqrt(s^2 + b^2 * k^2)
)
# calibrated in 117 with the five countries, which checks that they are up to date
intl_widen_par <- data.frame(
  link     = c("log", "log", "logit", "logit"),
  national = c("estimated", "known", "estimated", "known"),
  form     = "add_rw",
  b        = c(0.104, 0.120, 0.093, 0.104)
)
intl_widen <- function(sd_eta, kb = Inf, ka = Inf, link = "log", national = "estimated", form = NULL, b = NULL, between = FALSE) {
  if (is.null(form)) {
    i <- which(intl_widen_par$link == link & intl_widen_par$national == national)
    stopifnot(length(i) == 1)
    form <- intl_widen_par$form[i]; b <- intl_widen_par$b[i]
  }
  k <- 1 / (1 / kb + 1 / ka)
  stopifnot("no known year before or after" = all(is.finite(k)))
  out <- intl_widen_forms[[form]](sd_eta, k, b)
  if (between) out else ifelse(is.finite(kb) & is.finite(ka), sd_eta, out)
}
