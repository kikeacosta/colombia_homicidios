# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 144. Deaths of 1973 registered and estimated by DANE, Boletin Mensual 314
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# Transcription, read on the page images and checked with the printed totals:
#   Cuadro 4  (p. 56)     registered deaths of 1973 by area, and four estimates
#   Cuadro 12 (p. 65)     infant deaths of 1973, registered and estimated
#   Cuadro 14 (pp. 69-70) life tables of Bayona for 1964 and 1973
# Source: DANE, Boletin Mensual de Estadistica 314, September 1977
# (BOL_314_1977-141.pdf, PDF pages 54, 63, 67 and 68).
# A total that does not add up is kept as printed and reported; the known ones
# are listed in the notes and any other stops the script.
#
# output: data_input/historical/dane_bol314_defunciones_estimadas_1973.csv
#         data_input/historical/dane_bol314_defunciones_infantiles_1973.csv
#         data_input/historical/dane_bol314_tablas_vida_bayona_1964_1973.csv
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
suppressMessages(library(tidyverse))
hist <- "data_input/historical/"

# ---- Cuadro 4 ----
# b_from_rate: the figures of B in brackets, obtained from crude death rates
t4 <- read_table("cod reg reg_urban reg_rural A B_min B_max C C_urban C_rural D b_from_rate
00 163563 117783 45780 248881 224230 238820 230935 119711 111224 227957 NA
05 24489 17003 7486 30473 29000 30300 28199 17526 10673 27870 0
08 8117 8053 59 11097 7820 9390 9152 8474 678 7731 1
11 16457 16379 78 19631 17300 17300 17284 17171 113 17278 0
13 5307 4887 420 12927 10180 11100 9432 5230 4202 9937 1
15 9183 4287 4896 14639 12850 13940 15896 4278 11618 13851 0
17 7524 5218 2302 8139 9180 9660 9615 5202 4413 7425 0
19 6977 2244 4733 8252 9200 9750 9139 2255 6884 8671 0
20 2584 1938 646 5402 4470 4870 4352 1890 2462 4534 1
23 1569 1274 295 10390 8650 9440 8738 2574 6164 9834 1
25 10408 6194 4214 13484 13980 14910 12945 3805 9140 13372 0
27 1938 742 1196 3210 2530 2750 3388 760 2629 4993 1
41 4129 2758 1371 6317 5500 5800 6452 2893 3559 5451 0
44 498 413 85 2794 2420 2640 2569 736 1833 4731 1
47 2879 2695 184 8521 6960 7590 7504 2819 4685 7298 1
50 2746 2071 675 3441 2670 2930 3471 1861 1610 2882 1
52 6669 3165 3504 10450 10200 10730 10751 3351 7400 9723 0
54 6059 3932 2124 8994 6620 6900 8755 4119 4636 7953 0
63 2929 2583 346 3735 4200 4430 4045 2577 1468 3311 0
66 4183 3195 988 5255 5930 6240 5703 3366 2337 4130 0
68 10297 6800 3497 15042 12530 13130 12650 5970 6680 12050 0
70 1499 1301 198 5710 4600 5030 5170 2122 3048 5076 1
73 8144 5592 2552 12021 10270 10820 12429 5519 6910 10684 0
76 15621 13178 3443 22123 20170 21170 17873 13290 4583 18452 0
IC 3360 1876 1484 6831 7000 8000 5422 1923 3499 10720 1", show_col_types = FALSE) |>
  mutate(cod = str_pad(cod, 2, pad = "0"))

# ---- Cuadro 12 ----
t12 <- read_table("cod A B C reg
00 71793 NA 69007 39305
DD 69570 63998 66784 38213
05 8525 10814 9669 5565
08 3218 1557 2388 1760
11 5104 3532 4318 4021
13 4008 2053 3030 1223
15 4245 3349 3797 1909
17 2360 2291 2326 1923
19 2393 3453 2922 1965
20 1674 1774 1724 861
23 3224 2556 2890 247
25 3910 2340 2975 2020
27 908 1946 1427 575
41 1832 2050 1212 1211
44 811 592 1431 90
47 2641 1899 2270 658
50 1102 1250 1176 779
52 3030 4363 3696 1691
54 2608 1999 2304 1636
63 1083 792 937 697
66 1524 1336 1430 1046
68 4362 3320 3841 2121
70 1770 1097 1434 242
73 3486 2930 3208 2048
76 5752 6705 6229 3945
IC 2223 NA 2223 1092", show_col_types = FALSE) |>
  mutate(cod = str_pad(cod, 2, pad = "0"))

# ---- Cuadro 14 ----
lt <- read_table("year sex age qx dx mx lx ex
1964 m 0 .11701 11701 .12696 100000 53.6588
1964 m 1 .06546 5780 .01714 88299 59.7257
1964 m 5 .01420 1172 .00286 82519 59.8224
1964 m 10 .00863 702 .00173 81347 55.6481
1964 m 15 .01291 1041 .00260 80645 51.1108
1964 m 20 .01950 1552 .00394 79604 46.7466
1964 m 25 .01961 1531 .00396 78052 42.6266
1964 m 30 .02248 1720 .00455 76521 38.4292
1964 m 35 .02567 1920 .00520 74801 34.2555
1964 m 40 .03342 2436 .00680 72881 30.0922
1964 m 45 .04356 3069 .00891 70445 26.0462
1964 m 50 .06116 4121 .01262 67376 22.1186
1964 m 55 .08658 5477 .01810 63256 18.3967
1964 m 60 .12817 7406 .02739 57779 14.9035
1964 m 65 .18927 9534 .04181 50373 11.7269
1964 m 70 .29293 11963 .06864 40839 8.8810
1964 m 75 .44332 12801 .11391 28876 6.5246
1964 m 80 1 16075 .21143 16075 4.7297
1964 f 0 .10500 10500 .11269 100000 56.9925
1964 f 1 .06329 5664 .01655 89500 62.6377
1964 f 5 .01331 1116 .00268 83836 62.7862
1964 f 10 .00829 686 .00166 82720 58.5995
1964 f 15 .01207 990 .00243 82034 54.0685
1964 f 20 .01573 1275 .00317 81044 49.6985
1964 f 25 .01775 1416 .00358 79769 45.4529
1964 f 30 .01906 1493 .00385 78353 41.2291
1964 f 35 .02142 1646 .00433 76859 36.9816
1964 f 40 .02502 1882 .00507 75213 32.7364
1964 f 45 .02990 2193 .00607 73331 28.5124
1964 f 50 .04161 2960 .00850 71139 24.3141
1964 f 55 .05864 3998 .01208 68178 20.2613
1964 f 60 .09450 6065 .01984 64180 16.3677
1964 f 65 .15168 8815 .03283 58115 12.8149
1964 f 70 .25178 12413 .05761 49300 9.6593
1964 f 75 .39962 14741 .09988 36888 7.0684
1964 f 80 1 22147 .19573 22147 5.1092
1973 m 0 .10282 10282 .11043 100000 57.1374
1973 m 1 .04914 4409 .01272 89718 62.6478
1973 m 5 .01048 894 .00211 85309 61.8213
1973 m 10 .00685 578 .00137 84415 57.4496
1973 m 15 .01023 858 .00206 83837 52.8286
1973 m 20 .01544 1281 .00311 82979 48.3488
1973 m 25 .01557 1272 .00314 81698 44.0679
1973 m 30 .01854 1491 .00374 80426 39.7253
1973 m 35 .02138 1688 .00432 78935 35.4285
1973 m 40 .02852 2208 .00579 77247 31.1479
1973 m 45 .03815 2863 .00778 75044 26.9890
1973 m 50 .05485 3959 .01128 72181 22.9603
1973 m 55 .07284 4969 .01512 68222 19.1477
1973 m 60 .11743 7428 .02495 63253 15.4556
1973 m 65 .17505 9772 .03837 55825 12.1794
1973 m 70 .27478 12652 .06370 46053 9.2333
1973 m 75 .42334 14140 .10740 33401 6.7839
1973 m 80 1 19261 .20289 19261 4.9288
1973 f 0 .09196 9196 .09804 100000 60.8156
1973 f 1 .04620 4195 .01192 90804 65.9416
1973 f 5 .00918 795 .00184 86609 65.0709
1973 f 10 .00603 517 .00121 85814 60.6507
1973 f 15 .00897 765 .00180 85296 56.0035
1973 f 20 .01188 1004 .00239 84531 51.4878
1973 f 25 .01362 1138 .00274 83527 47.0768
1973 f 30 .01479 1219 .00298 82389 42.6924
1973 f 35 .01695 1376 .00342 81171 38.2957
1973 f 40 .02059 1643 .00416 79795 33.9129
1973 f 45 .02586 1982 .00514 78152 29.5734
1973 f 50 .03602 2744 .00734 76170 25.2778
1973 f 55 .05115 3756 .01050 73426 21.1290
1973 f 60 .08286 5773 .01729 69670 17.1332
1973 f 65 .13536 8649 .02904 63897 13.4553
1973 f 70 .22997 12705 .05197 55248 10.1703
1973 f 75 .37167 15812 .09130 42543 7.4611
1973 f 80 1 26731 .18533 26731 5.3957", show_col_types = FALSE)

# ---- corrections: the row and the column (or another table) give the same value ----
fixes <- tribble(~table, ~cod, ~column, ~printed, ~value, ~why,
  "c4", "08", "reg_urban", 8053, 8058, "Cuadro 3 prints 8058; the row and the column then add up",
  "c4", "17", "reg_rural", 2302, 2306, "Cuadro 3 prints 2306; the row and the column then add up",
  "c4", "54", "reg", 6059, 6056, "Cuadros 2 and 3 print 6056; the row and the column then add up",
  "c4", "76", "reg_rural", 3443, 2443, "Cuadro 3 prints 2443; the row and the column then add up",
  "c12", "25", "C", 2975, 3125, "mean of A and B; the column then adds up",
  "c12", "41", "C", 1212, 1941, "printed crossed with La Guajira: mean of A and B",
  "c12", "44", "C", 1431, 702, "printed crossed with Huila: mean of A and B (701.5)",
  "c12", "73", "reg", 2048, 2028, "Cuadro 10 of the yearbook 1970-1978 prints 2028; the column then adds up")
apply_fixes <- function(d, tab) {
  d$note <- NA_character_
  for (i in which(fixes$table == tab)) {
    k <- which(d$cod == fixes$cod[i]); v <- fixes$column[i]
    stopifnot(d[[v]][k] == fixes$printed[i])
    d[[v]][k] <- fixes$value[i]; d$note[k] <- sprintf("%s: printed %d; %s", v, as.integer(fixes$printed[i]), fixes$why[i])
  }
  d
}
t4 <- apply_fixes(t4, "c4"); t12 <- apply_fixes(t12, "c12")
lt$note <- NA_character_
k <- lt$year == 1973 & lt$sex == "m" & lt$age == 40; stopifnot(lt$dx[k] == 2208); lt$dx[k] <- 2203; lt$note[k] <- "dx: printed 2208; l(40) - l(45) and l x q give 2203"
k <- lt$year == 1973 & lt$sex == "f" & lt$age == 45; stopifnot(lt$qx[k] == .02586); lt$qx[k] <- .02536; lt$note[k] <- "qx: printed 0.02586; d / l gives 0.02536"

# ---- checks ----
bad <- character()
flag <- function(what, printed, sum, tol) if (abs(printed - sum) > tol) bad <<- c(bad, sprintf("%s: printed %s, sum %s", what, printed, sum))
for (v in setdiff(names(t4), c("cod", "b_from_rate", "note"))) flag(paste("C4 column", v), t4[[v]][1], sum(t4[[v]][-1]), 0)
for (i in seq_len(nrow(t4))) {
  flag(paste("C4 row", t4$cod[i], "registered"), t4$reg[i], t4$reg_urban[i] + t4$reg_rural[i], 0)
  flag(paste("C4 row", t4$cod[i], "C"), t4$C[i], t4$C_urban[i] + t4$C_rural[i], 1)
}
dep <- t12 |> filter(!cod %in% c("00", "DD", "IC"))
for (v in c("A", "B", "C", "reg")) flag(paste("C12 column", v), t12[[v]][2], sum(dep[[v]]), 1)
for (v in c("A", "C", "reg")) flag(paste("C12 nation", v), t12[[v]][1], t12[[v]][2] + t12[[v]][t12$cod == "IC"], 0)
for (i in seq_len(nrow(dep))) flag(paste("C12 row", dep$cod[i], "C = mean of A and B"), dep$C[i], (dep$A[i] + dep$B[i]) / 2, 1)
# registered deaths against the table of the yearbook 1970-1978
yb0 <- read_csv(paste0(hist, "dane_defunciones_1970_1978_cuadro02_secciones_sexo_1970_1984.csv"), show_col_types = FALSE) |>
  filter(year == 1973, !is.na(total)) |> mutate(cod = replace_na(cod_dpto, "IC"))
yb <- yb0 |> select(cod, total)
x <- t4 |> left_join(yb, by = "cod")
for (i in seq_len(nrow(x))) flag(paste("C4 registered", x$cod[i], "against the yearbook"), x$reg[i], x$total[i], 0)
# life tables: d = l q, l falls by d, and e from m
z <- lt |> mutate(n = ifelse(age == 80, Inf, ifelse(age == 0, 1, ifelse(age == 1, 4, 5))),
                  L = dx / mx) |> group_by(year, sex) |>
  mutate(e2 = rev(cumsum(rev(L))) / lx, l2 = lead(lx, default = 0) + dx) |> ungroup()
w <- z |> filter(abs(dx - lx * qx) > 2.5 | abs(l2 - lx) > 2 | abs(e2 - ex) > 0.15)
for (i in seq_len(nrow(w))) bad <- c(bad, sprintf("C14 %s %s %s: q %s d %s l %s, e %s against %.2f", w$year[i], w$sex[i], w$age[i], w$qx[i], w$dx[i], w$lx[i], w$ex[i], w$e2[i]))
cat("does not add up:\n"); cat(paste0("  ", bad, "\n"), sep = "")
# only the totals of two estimates, off by 3 and by 1, are left as printed
stopifnot(identical(bad, c("C4 column A: printed 248881, sum 248878", "C4 column C: printed 230935, sum 230934")))

# ---- write ----
nm <- c("00" = "Total nacional", "DD" = "Total departamentos", setNames(yb0$unit, yb0$cod))
t4 |> mutate(unit = unname(nm[cod]), .after = cod) |> mutate(b_from_rate = as.logical(b_from_rate)) |>
  rename_with(~ paste0("est_", .x), c(A, B_min, B_max, C, C_urban, C_rural, D)) |> write_csv(paste0(hist, "dane_bol314_defunciones_estimadas_1973.csv"))
t12 |> mutate(unit = unname(nm[cod]), .after = cod) |> rename(est_A = A, est_B = B, est_C = C) |> write_csv(paste0(hist, "dane_bol314_defunciones_infantiles_1973.csv"))
write_csv(lt, paste0(hist, "dane_bol314_tablas_vida_bayona_1964_1973.csv"))
