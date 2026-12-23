# Spain: deaths by the detailed list of 200 causes and sex, whole country, 1941-1946
# (INE, Movimiento natural de la poblacion, table XL, "Defunciones por causas
# (Nomenclatura detallada). Resumen de la Nacion", PDF pages 88-93 of every volume).
#
# Rubrics 163-198 (violent deaths) come from code/104_spain_prison_deaths_war_causes.R; the
# others were read from page images on 2026-12-23 and are typed at the end as printed, one
# line per year and group: men and women of each rubric in order, then "=" and the printed
# total of the group.
#
# Checks, the script stops if one fails: rubrics against the total of each group; groups
# against the printed grand total; and the 200 rubrics, gathered into the 44 causes of the
# abridged list, against the table of the whole country by age (script 94), read apart.
# Output: data_input/reference/spain_ine_deaths_causes_detailed200_national_1941-1946.csv
suppressMessages(library(data.table))
ref <- "data_input/reference/"
labels <- c("Fiebre tifoidea", "Fiebres paratifoideas", "Peste", "Cólera", "Fiebre ondulante", "Meningitis cerebro-espinal (meningocócica)", "Pústula maligna y carbunclo", "Escarlatina", "Coqueluche", "Difteria",
  "Erisipela", "Tétanos", "Tuberculosis del aparato respiratorio", "Tuberculosis de meninges y del sistema nervioso central", "Tuberculosis de intestinos y peritoneo", "Tuberculosis de la columna vertebral", "Tuberculosis de huesos y articulaciones", "Tuberculosis de la piel y tejido celular subcutáneo", "Tuberculosis del sistema linfático", "Tuberculosis del aparato génito-urinario",
  "Tuberculosis, otras localizaciones", "Tuberculosis diseminada", "Lepra", "Infección purulenta y septicemia", "Infección gonocócica", "Otras enfermedades bacterianas", "Disentería", "Paludismo", "Otras enfermedades por protozoarios parásitos", "Sífilis",
  "Fiebres recurrentes", "Otras enfermedades por espiroquetos", "Gripe", "Viruela", "Sarampión", "Poliomielitis y polioencefalitis agudas", "Encefalitis infecciosa aguda", "Otras enfermedades atribuidas a virus", "Tifus exantemático y afines", "Anquilostomiasis",
  "Enfermedad hidatídica", "Otras enfermedades debidas a helmintos", "Micosis", "Otras infecciosas o parasitarias",
  "Cáncer de la cavidad bucal y de la faringe", "Cáncer del tubo digestivo y peritoneo", "Cáncer del aparato respiratorio", "Cáncer del útero", "Cáncer de otros órganos genitales de la mujer", "Cáncer de los senos", "Cáncer de los órganos genitales del varón", "Cáncer de los órganos urinarios", "Cáncer de la piel", "Cáncer del cerebro y del sistema nervioso central", "Cáncer de otros órganos y no especificados", "Tumores no malignos", "Tumores de carácter no especificado",
  "Reumatismo articular agudo febril", "Reumatismo crónico y otras enfermedades reumáticas", "Gota", "Diabetes sacarina", "Enfermedades del cuerpo pituitario (hipófisis)", "Enfermedades de la glándula tiroides y de las glándulas paratiroides", "Enfermedad del timo, comprendida hipertrofia", "Enfermedad de las glándulas suprarrenales (no tuberculosa)", "Otras enfermedades generales", "Escorbuto", "Beriberi", "Pelagra", "Raquitismo", "Otras formas de avitaminosis",
  "Estados hemorrágicos", "Anemias (excepto anemia esplénica)", "Leucemias y aleucemias", "Enfermedades del bazo", "Otras de la sangre y órganos hematopoiéticos",
  "Alcoholismo crónico o agudo", "Envenenamientos por el plomo", "Envenenamientos crónicos por otras sustancias",
  "Encefalitis (no epidémica)", "Meningitis no meningocócica", "Enfermedades de la médula espinal", "Lesiones intracraneanas de origen vascular", "Enfermedades y deficiencias mentales", "Epilepsia", "Convulsiones de los niños (menos de cinco años)", "Otras enfermedades del sistema nervioso", "Enfermedades de los órganos visuales (comprendido tracoma)", "Enfermedades del oído y senos mastoideos",
  "Pericarditis", "Endocarditis aguda no reumática", "Afecciones crónicas valvulares", "Enfermedades del miocardio", "Enfermedades de arterias coronarias y angina de pecho", "Otras enfermedades del corazón", "Aneurisma (excepto del corazón y aorta)", "Arteriosclerosis", "Gangrena", "Otras enfermedades de las arterias", "Enfermedades de las venas", "Enfermedades del sistema linfático", "Hipertensión sanguínea idiopática", "Otras enfermedades del aparato circulatorio",
  "Enfermedades de las fosas nasales y anejos", "Enfermedades de la laringe", "Bronquitis", "Bronconeumonía (incluso bronquitis capilar)", "Neumonía lobular", "Neumonía no especificada, incluso congestión pulmonar aguda", "Pleuresía", "Congestión crónica, edema, infarto, trombosis del pulmón", "Asma", "Enfisema pulmonar", "Otras enfermedades del aparato respiratorio",
  "Enfermedades de la cavidad bucal, anejos, faringe y amígdalas", "Enfermedades del esófago", "Úlcera del estómago o del duodeno", "Otras enfermedades del estómago (excepto cáncer)", "Diarrea y enteritis (menores de dos años)", "Diarrea y enteritis y ulceración intestinal (dos años y más)", "Apendicitis", "Hernia, obstrucción intestinal", "Otras enfermedades del intestino", "Cirrosis del hígado", "Otras enfermedades del hígado", "Cálculos biliares", "Otras enfermedades de la vesícula y de las vías biliares", "Enfermedades del páncreas (salvo diabetes)", "Peritonitis sin causa indicada",
  "Nefritis aguda", "Nefritis crónica", "Nefritis no especificada", "Otras enfermedades de riñones, pelvis y uréteres", "Cálculos de las vías urinarias", "Enfermedades de la vejiga, excepto tumores", "Enfermedades de la uretra, absceso urinoso, etc.", "Enfermedades de la próstata", "Enfermedades genitales del hombre (salvo venéreas)", "Enfermedades genitales de la mujer (salvo venéreas y puerperales)",
  "Infección después de aborto", "Aborto sin mención de infección", "Gestación ectópica", "Hemorragias del embarazo", "Toxemias del embarazo", "Otras enfermedades y accidentes del embarazo", "Hemorragias en parto y puerperio", "Infección en parto y puerperio", "Toxemias puerperales", "Otros accidentes del parto", "Otras enfermedades del parto y puerperio",
  "Forúnculo", "Flemón, absceso caliente", "Otras enfermedades de la piel y anejos", "Osteomielitis y periostitis", "Otras enfermedades de los huesos, excepto tuberculosis", "Enfermedades de articulaciones y órganos de movimiento",
  "Vicios congénitos de conformación", "Debilidad congénita", "Nacimiento prematuro (salvo nacidos muertos)", "Consecuencias del parto (salvo nacidos muertos)", "Otras enfermedades peculiares al primer año", "Senilidad, vejez")
stopifnot(length(labels) == 162)
groups <- data.table(group_no = as.character(as.roman(1:18)), first = c(1, 45, 58, 72, 77, 80, 90, 104, 115, 130, 140, 151, 154, 157, 158, 162, 163, 199), last = c(44, 57, 71, 76, 79, 89, 103, 114, 129, 139, 150, 153, 156, 157, 161, 162, 198, 200),
  group_label = c("Enfermedades infecciosas y parasitarias", "Cáncer y otros tumores", "Enfermedades reumáticas, de la nutrición, de las glándulas endocrinas, otras enfermedades generales y avitaminosis", "Enfermedades de la sangre y de los órganos hematopoiéticos", "Envenenamientos crónicos e intoxicaciones",
    "Enfermedades del sistema nervioso y de los órganos de los sentidos", "Enfermedades del aparato circulatorio", "Enfermedades del aparato respiratorio (no tuberculosas)", "Enfermedades del aparato digestivo", "Enfermedades del aparato urinario y del genital (no venéreas, gravídicas o puerperales)", "Enfermedades del embarazo, parto y puerperio",
    "Enfermedades de la piel y del tejido celular", "Enfermedades de los huesos y de los órganos del movimiento", "Vicios congénitos de conformación", "Enfermedades peculiares al primer año de vida", "Senilidad, vejez", "Muertes violentas o accidentales", "Causas indeterminadas"))
# cause of the abridged list that holds each rubric (ours, confirmed by the sums below)
ab <- integer(200)
put <- function(cause, no) ab[no] <<- as.integer(cause)
put(14, 4:44); put(1, 1:2); put(2, 3); put(3, 8); put(4, 9); put(5, 10); put(6, 13); put(7, 14:22); put(8, 28); put(9, 30); put(10, 33); put(11, 34); put(12, 35); put(13, 39)
put(15, 45:55); put(16, 56:57); put(20, 58:79); put(17, 59:60); put(18, 61); put(19, 77); put(23, 80:89); put(21, 81:82); put(22, 83); put(24, 90:95); put(25, 96:103)
put(28, 104:114); put(26, 106); put(27, 107:109); put(32, 115:129); put(29, 119:120); put(30, 121); put(31, 124:127); put(33, 130:132); put(34, 133:139); put(36, 140:150); put(35, c(140, 147))
put(37, 151:156); put(38, 157:161); put(39, 162); put(43, 163:198); put(40, 163:164); put(41, 165:168); put(42, 170); put(44, 199:200)
stopifnot(ab > 0)

L <- grep("^#> 194[1-6] ", readLines("code/108_spain_causes_detailed_1941_1946.R", encoding = "UTF-8"), value = TRUE)
stopifnot(length(L) == 6 * 17)
x <- rbindlist(lapply(strsplit(sub("^#> ", "", L), " "), function(w) {
  g <- as.integer(w[2]); e <- which(w == "="); m <- matrix(as.integer(w[3:(e - 1)]), 2); tot <- as.integer(w[e + 1:2])
  k <- groups$first[g]:groups$last[g]
  stopifnot(ncol(m) == length(k), rowSums(m) == tot, !anyNA(m))
  data.table(year = as.integer(w[1]), cause_no = rep(k, 2), sex = rep(c("male", "female"), each = length(k)), deaths = c(m[1, ], m[2, ]))
}))
x[, `:=`(cause_label = c(labels, rep(NA, 36), "Muerte repentina", "Causas no especificadas o mal definidas")[cause_no],
         pdf_page = fcase(cause_no <= 47, 88L, cause_no <= 79, 89L, cause_no <= 114, 90L, cause_no <= 150, 91L, cause_no <= 173, 92L, default = 93L))]
v <- fread(paste0(ref, "spain_ine_deaths_violent_causes_detailed_national_1941-1946.csv"), encoding = "UTF-8")[cause_no != "total" & sex != "both"]
z <- rbind(x, v[, .(year, cause_no = as.integer(cause_no), sex, deaths, cause_label, pdf_page)], use.names = TRUE)
stopifnot(nrow(z) == 6 * 200 * 2, !anyDuplicated(z[, .(year, cause_no, sex)]), !anyNA(z))

grand <- data.table(year = rep(1941:1946, each = 2), sex = c("male", "female"), printed = c(269463L, 214904L, 203941L, 180761L, 182889L, 166157L, 182321L, 163391L, 171114L, 155931L, 185203L, 162913L))
stopifnot(merge(z[, .(s = sum(deaths)), by = .(year, sex)], grand, by = c("year", "sex"))[, .N == 12 && all(s == printed)])
z[, abridged_cause_no := ab[cause_no]]
n <- fread(paste0(ref, "spain_ine_deaths_cause_sex_agegroup_national_1933-1946.csv"), encoding = "UTF-8", colClasses = list(character = c("cause_no", "note")))[year >= 1941 & age_group == "total" & cause_no != "total"]
m <- merge(z[, .(s = sum(deaths)), by = .(year, sex, cause = abridged_cause_no)], n[, .(year, sex, cause = as.integer(cause_no), nat = deaths)], by = c("year", "sex", "cause"), all = TRUE)
cat("abridged causes equal to the sum of their rubrics:", sum(m$s == m$nat, na.rm = TRUE), "of", nrow(m), "\n")
if (m[, any(is.na(s) | is.na(nat) | s != nat)]) { print(m[is.na(s) | is.na(nat) | s != nat]); stop("abridged list") }
z[groups, on = .(cause_no >= first, cause_no <= last), `:=`(group_no = i.group_no, group_label = i.group_label)]
setorder(z, year, cause_no, -sex)
fwrite(z[, .(year, cause_no, cause_label, group_no, group_label, abridged_cause_no, sex, deaths, pdf_page)], paste0(ref, "spain_ine_deaths_causes_detailed200_national_1941-1946.csv"))
print(dcast(z[cause_no %in% 67:71], cause_no + cause_label ~ year, value.var = "deaths", fun.aggregate = sum))

# ---- the figures as printed ---------------------------------------------------------------
#> 1941 1 1711 2084 168 205 0 0 0 0 203 104 50 62 77 54 32 31 279 367 779 784 193 216 313 138 15771 10914 1507 1469 716 781 179 130 122 76 19 13 39 43 147 97 35 21 431 367 39 34 3080 2486 16 6 5 1 424 272 727 556 128 113 1267 667 1 0 5 2 3222 3111 100 76 376 312 62 58 37 31 31 14 959 685 0 2 82 56 31 28 31 16 210 185 = 33604 26667
#> 1941 2 352 99 4489 4166 1078 219 0 1457 0 113 0 770 322 0 408 168 248 279 33 33 1443 1597 146 178 834 891 = 9353 9970
#> 1941 3 481 458 345 347 8 5 880 1224 49 37 82 102 14 14 79 65 180 174 1293 373 2 0 208 139 980 791 149 85 = 4750 3814
#> 1941 4 121 111 1157 961 108 95 41 26 11 9 = 1438 1202
#> 1941 5 289 47 6 1 218 203 = 513 251
#> 1941 6 525 385 3200 2586 673 509 17661 16746 310 227 685 465 1205 896 837 785 9 8 101 65 = 25206 22672
#> 1941 7 184 105 359 355 7159 7327 7421 7308 1702 720 19882 17485 196 17 5100 5074 1127 880 738 533 104 94 36 27 139 162 1174 533 = 45321 40620
#> 1941 8 15 7 323 200 10225 7866 17056 14486 844 677 6093 4648 705 417 2320 1670 723 330 659 297 973 360 = 39936 30958
#> 1941 9 326 317 36 18 2873 823 900 558 18638 16479 9972 8218 472 287 2273 1942 495 367 1754 1036 579 442 70 121 164 250 32 13 2224 1763 = 40808 32634
#> 1941 10 1490 1053 3118 2235 6968 4299 582 422 38 35 219 38 51 5 526 0 23 0 0 188 = 13015 8275
#> 1941 11 0 59 0 60 0 18 0 21 0 44 0 7 0 187 0 695 0 90 0 117 0 15 = 0 1313
#> 1941 12 172 116 505 327 170 187 = 847 630
#> 1941 13 123 70 38 17 35 25 = 196 112
#> 1941 14 1222 1032 = 1222 1032
#> 1941 15 5057 4129 307 259 90 92 2297 1788 = 7751 6268
#> 1941 16 12050 17812 = 12050 17812
#> 1942 1 1509 1731 159 152 0 0 0 0 169 110 69 59 50 43 22 28 368 571 504 452 105 133 320 158 15298 10747 1538 1536 541 700 177 147 114 77 20 19 38 39 181 120 27 31 375 336 36 17 2330 2086 7 4 0 1 174 206 982 799 99 73 971 561 6 4 7 2 2286 2349 15 16 799 813 75 70 21 22 34 22 969 579 1 2 64 72 16 18 16 13 234 177 = 30726 25095
#> 1942 2 309 104 4110 4156 999 223 0 1313 0 92 0 744 277 0 335 111 209 204 25 21 1373 1658 130 163 857 924 = 8624 9713
#> 1942 3 323 337 270 296 7 3 655 1026 35 29 52 80 6 9 57 68 171 168 483 198 0 0 76 53 580 504 82 104 = 2797 2875
#> 1942 4 101 115 688 810 121 90 24 19 18 12 = 952 1046
#> 1942 5 175 31 2 0 361 312 = 538 343
#> 1942 6 409 348 2737 2388 512 428 13622 14775 342 246 411 362 977 842 622 611 5 5 89 54 = 19726 20059
#> 1942 7 86 76 297 300 5380 6172 5606 6571 1377 681 14666 15786 35 18 3970 4244 720 615 675 466 72 75 25 25 180 181 954 520 = 34043 35730
#> 1942 8 3 8 237 194 7754 6263 13967 12677 570 474 4404 3780 673 338 1995 1594 705 308 594 237 891 356 = 31793 26229
#> 1942 9 236 225 25 22 2083 642 641 433 11857 10578 5610 5614 388 210 1611 1379 416 344 1321 933 547 489 54 114 157 286 30 19 1881 1519 = 26857 22807
#> 1942 10 822 719 2027 1836 5154 3669 442 383 28 18 154 41 39 4 444 0 15 0 0 172 = 9125 6842
#> 1942 11 0 73 0 67 0 17 0 20 0 43 0 12 0 200 0 677 0 69 0 123 0 14 = 0 1315
#> 1942 12 105 85 318 243 149 130 = 572 458
#> 1942 13 93 65 15 20 12 15 = 120 100
#> 1942 14 1194 967 = 1194 967
#> 1942 15 4098 3293 330 280 93 71 1670 1295 = 6191 4939
#> 1942 16 8086 13422 = 8086 13422
#> 1943 1 1275 1451 149 133 0 0 0 0 165 100 58 74 51 50 38 33 475 605 412 404 107 133 317 169 14022 10256 1582 1510 427 553 182 151 123 83 19 13 35 46 175 126 10 38 348 326 41 29 1923 1802 13 4 2 1 199 186 746 561 80 72 907 563 5 4 3 1 1964 2063 0 0 764 735 92 59 30 20 25 16 166 125 2 0 74 55 22 15 15 13 287 232 = 27330 22810
#> 1943 2 326 97 4129 4223 1119 267 0 1328 0 128 0 730 294 0 349 156 215 212 32 26 1407 1658 154 154 919 985 = 8944 9964
#> 1943 3 348 335 210 283 5 1 644 1018 44 36 53 94 14 5 52 65 150 138 94 66 0 0 31 23 611 486 40 61 = 2296 2611
#> 1943 4 118 86 593 739 115 95 17 17 13 11 = 856 948
#> 1943 5 212 38 9 2 580 538 = 801 578
#> 1943 6 422 378 2717 2404 483 424 11613 13653 196 182 380 305 994 839 563 586 13 10 100 71 = 17481 18852
#> 1943 7 86 69 365 355 4663 6141 4819 5760 1374 562 12833 14118 41 21 3369 3799 651 470 688 491 62 52 34 21 208 189 860 512 = 30053 32560
#> 1943 8 11 5 235 171 7017 5623 12099 10929 490 418 3792 3086 604 388 1652 1348 630 334 469 224 855 354 = 27854 22880
#> 1943 9 240 196 39 24 1795 563 625 400 12375 10911 4014 4385 404 260 1310 1142 303 282 1237 910 572 535 55 105 123 259 22 31 1706 1412 = 24820 21415
#> 1943 10 780 717 1668 1573 4294 3284 412 355 35 25 129 38 42 10 403 0 19 0 0 184 = 7782 6186
#> 1943 11 0 51 0 41 0 17 0 31 0 57 0 6 0 232 0 612 0 96 0 141 0 19 = 0 1303
#> 1943 12 113 76 292 201 136 146 = 541 423
#> 1943 13 89 59 25 22 16 12 = 130 93
#> 1943 14 1335 1063 = 1335 1063
#> 1943 15 4347 3530 339 273 117 75 1823 1326 = 6626 5204
#> 1943 16 7025 11323 = 7025 11323
#> 1944 1 950 1082 96 79 0 0 0 0 176 78 105 91 59 40 52 37 225 326 341 328 87 128 332 146 14071 10154 1710 1639 397 540 135 124 106 73 6 18 24 36 194 103 15 16 378 341 40 24 1994 1834 6 3 1 0 122 103 302 221 86 95 924 550 3 3 5 3 2515 2609 1 2 271 265 62 51 23 20 24 18 80 37 2 0 64 68 13 8 11 11 259 235 = 26267 21539
#> 1944 2 353 102 4362 4482 1170 265 0 1338 0 108 0 783 366 0 379 133 185 205 27 25 1435 1716 162 150 1050 1077 = 9489 10384
#> 1944 3 347 363 218 315 4 4 644 999 27 28 64 111 10 6 66 53 145 167 52 33 1 0 32 26 558 442 6 18 = 2174 2565
#> 1944 4 117 132 591 797 123 121 18 12 26 20 = 875 1082
#> 1944 5 239 57 43 32 552 488 = 834 577
#> 1944 6 409 353 2768 2274 489 422 11909 13851 220 194 359 278 843 734 598 560 5 10 105 74 = 17705 18750
#> 1944 7 89 76 307 317 4672 6070 4990 5858 1425 676 12917 14031 37 20 3683 4195 650 455 628 529 76 68 23 22 219 255 846 466 = 30562 33038
#> 1944 8 2 10 232 138 6815 5729 12298 10919 448 350 3641 3127 571 374 1737 1415 709 367 493 228 897 365 = 27843 23022
#> 1944 9 222 171 40 28 1724 540 599 375 11585 10016 3247 3616 389 259 1295 1001 297 286 1281 968 552 563 52 101 142 277 31 29 1612 1354 = 23068 19584
#> 1944 10 793 677 1590 1614 4424 3249 414 348 36 23 148 22 37 6 414 0 22 0 0 177 = 7878 6116
#> 1944 11 0 55 0 57 0 29 0 25 0 41 0 12 0 220 0 570 0 67 0 129 0 16 = 0 1221
#> 1944 12 71 43 240 186 123 170 = 434 399
#> 1944 13 89 47 24 13 13 7 = 126 67
#> 1944 14 1176 934 = 1176 934
#> 1944 15 4231 3306 382 365 119 89 1597 1171 = 6329 4931
#> 1944 16 7000 11458 = 7000 11458
#> 1945 1 1042 1104 88 91 0 0 0 0 159 87 137 100 66 40 61 40 236 331 346 296 80 90 316 172 14133 10094 1736 1671 370 623 162 130 74 68 12 7 31 24 184 122 26 22 370 333 35 29 1777 1622 6 6 1 0 114 110 168 133 108 96 865 526 0 1 0 2 1555 1566 1 1 474 488 53 42 21 32 18 11 8 7 2 2 62 65 24 19 19 16 280 251 = 25220 20470
#> 1945 2 343 74 4643 4628 1209 288 0 1303 0 132 0 792 433 0 355 149 199 209 26 22 1485 1738 170 128 1065 1163 = 9928 10626
#> 1945 3 349 371 204 242 5 3 611 1027 35 26 72 94 5 8 55 59 145 182 34 46 2 1 15 23 535 458 5 13 = 2072 2553
#> 1945 4 122 113 605 799 160 101 20 17 20 8 = 927 1038
#> 1945 5 224 60 4 1 705 652 = 933 713
#> 1945 6 442 373 2445 2078 508 402 12020 13886 156 158 347 259 888 731 485 563 4 6 96 76 = 17391 18532
#> 1945 7 80 62 322 284 4441 5835 4550 5604 1423 651 12288 13781 25 10 3372 3890 582 404 538 401 73 68 22 22 250 329 793 418 = 28759 31759
#> 1945 8 17 11 210 120 5877 4857 11105 9857 382 317 3331 2753 551 340 1725 1376 604 305 461 176 946 390 = 25209 20502
#> 1945 9 175 175 27 12 1812 478 568 359 10085 8745 3024 3479 416 262 1187 994 319 238 1372 1042 581 552 51 97 144 294 22 29 1649 1272 = 21432 18028
#> 1945 10 781 701 1494 1510 3903 3076 385 331 39 30 142 35 38 2 438 0 15 0 0 183 = 7235 5868
#> 1945 11 0 47 0 61 0 26 0 43 0 39 0 6 0 226 0 461 0 91 0 168 0 15 = 0 1183
#> 1945 12 49 58 232 176 140 133 = 421 367
#> 1945 13 107 69 16 16 14 15 = 137 100
#> 1945 14 1075 844 = 1075 844
#> 1945 15 4288 3368 362 304 121 94 1567 1174 = 6338 4940
#> 1945 16 6862 10980 = 6862 10980
#> 1946 1 1005 1162 86 90 0 0 0 0 137 71 100 78 50 33 21 24 352 521 243 229 81 73 309 164 15478 10599 1821 1774 458 606 129 118 94 72 15 16 30 24 166 122 27 22 365 377 55 37 1652 1468 4 2 2 0 151 112 145 130 79 83 947 527 4 2 3 0 1022 1027 0 1 297 294 57 33 17 25 21 11 18 7 1 2 76 54 7 14 8 15 286 233 = 25819 20252
#> 1946 2 309 81 4688 4736 1352 326 0 1313 0 111 0 777 508 0 380 145 191 208 34 33 1633 1797 206 162 1252 1181 = 10553 10870
#> 1946 3 347 340 204 275 6 2 527 857 42 31 87 112 7 11 56 53 189 191 405 141 1 1 125 72 698 577 85 24 = 2779 2687
#> 1946 4 122 110 809 912 150 108 20 13 19 21 = 1120 1164
#> 1946 5 222 50 6 4 746 642 = 974 696
#> 1946 6 391 342 2146 1871 486 412 13095 14740 159 196 414 312 838 658 563 594 7 8 94 67 = 18193 19200
#> 1946 7 80 65 318 333 5015 6233 5240 6043 1626 722 14999 15001 34 13 3908 4227 631 411 653 494 50 72 15 8 323 396 906 462 = 33798 34480
#> 1946 8 3 6 192 108 6120 4729 10623 9502 407 299 3403 2745 517 300 1865 1450 779 323 480 165 1077 445 = 25466 20072
#> 1946 9 170 140 34 12 2058 549 627 336 9815 8532 4642 4508 367 202 1667 1383 310 285 1540 1071 578 565 53 94 153 266 41 31 1698 1249 = 23753 19223
#> 1946 10 767 695 1896 1601 4792 3114 460 374 33 18 129 28 38 18 493 0 27 0 0 142 = 8635 5990
#> 1946 11 0 41 0 41 0 23 0 22 0 52 0 3 0 196 0 302 0 81 0 132 0 13 = 0 906
#> 1946 12 41 39 230 153 161 148 = 432 340
#> 1946 13 77 47 31 22 24 16 = 132 85
#> 1946 14 960 796 = 960 796
#> 1946 15 4033 3334 362 269 128 92 1570 1112 = 6093 4807
#> 1946 16 8088 12433 = 8088 12433
#> 1941 18 1245 911 9359 6058 = 10604 6969
#> 1942 18 903 812 6300 5146 = 7203 5958
#> 1943 18 862 778 5506 4886 = 6368 5664
#> 1944 18 804 710 5416 4732 = 6220 5442
#> 1945 18 826 682 5416 4662 = 6242 5344
#> 1946 18 1034 888 6696 5393 = 7730 6281
