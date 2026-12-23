# Spain: population by province, sex and single year of age, censuses of 1930 and 1940

Data: `spain_ine_census_population_province_sex_age_1930_1940.csv`. Built by `code/100_spain_census_population.R`.

Source: INE archive (Fondo documental), provincial tables by single year of age, population present (de hecho). 1930: *Censo de población de 1930*, volume III, "Clasificación por edades, año por año". 1940: *Censo de la población de España de 1940*, volume II, "Clasificación por edades". Transcribed from page images by one agent per province.

Columns: `age` single years as printed; `over` is the open group at the end; `unknown` age not stated; `total` the printed total. Ages above the last person may have no row. `population` is the value to use; `printed` is the value in the volume, and `note` says why they differ.

Provinces: 50 of 50 in both censuses. 1940: 19 provinces transcribed from the page images, which carry every single age, and 31 (`note` = INE table) taken from the INE table by province, sex and age (0-99 and `100+`; `SPAIN_DATA/census/ine_t20_e245_1940.csv`), because the archive served their pages empty on 2026-12-23: Álava, Albacete, Alicante, Almería, Ávila, Badajoz, Baleares, Barcelona, Burgos, Cáceres, Cádiz, Castellón de la Plana, Ciudad Real, Córdoba, Coruña (La), Cuenca, Gerona, Granada, Guadalajara, Guipúzcoa, Huelva, Huesca, Jaén, León, Lérida, Logroño, Lugo, Madrid, Málaga, Murcia, Palmas (Las).

Check: the transcribed cells equal the INE tables "Población (1930) / (1940) por provincias, edad y sexo" (https://www.ine.es/jaxi/Tabla.htm?path=/t20/e245/p06/l0/&file=1940.px&L=0, and 1930.px; downloaded 2026-12-23) in 10284 of 10284 cells of 1930 and 3876 of 3876 of 1940. Ages 51-60 of Lérida in 1930 come from that table; they add up to the two age groups printed in the volume. The tables list apart from the provinces: 1930 Ceuta (50614), 1930 Melilla (62614), 1930 Posesiones (699), 1940 Ceuta (59115), 1940 Melilla (77192), 1940 Posesiones (1629); they are not in this file. The deaths of Cádiz and Málaga leave them out too, so rates need no correction: the volumes compute their rates on populations without them (Cádiz 507,050 in 1933, Málaga 674,954 in 1940), and in 1946, the first year with deaths of Ceuta (802) and Melilla (1,148), the INE series lists them apart from both provinces.

The 1940 census is widely held to overstate the population (see Ortega and Silvestre 2006).

## Checks

| census | province | ages adding up | gap in men | gap in women | men (total) | women (total) | cells set by totals |
|---|---|---|---|---|---|---|---|
| 1930 | Álava | 100 of 101 | 0 | 0 | 52826 | 51350 | 0 |
| 1930 | Albacete | 101 of 103 | 0 | 0 | 166706 | 165913 | 1 |
| 1930 | Alicante | 104 of 104 | 0 | 0 | 264839 | 280999 | 0 |
| 1930 | Almería | 109 of 109 | 0 | 0 | 160984 | 180566 | 0 |
| 1930 | Ávila | 102 of 102 | 0 | 0 | 110118 | 111268 | 0 |
| 1930 | Badajoz | 102 of 104 | 0 | 0 | 350954 | 351464 | 2 |
| 1930 | Baleares | 112 of 112 | 0 | 0 | 176348 | 189164 | 0 |
| 1930 | Barcelona | 108 of 108 | 0 | 0 | 862796 | 937842 | 0 |
| 1930 | Burgos | 100 of 100 | 0 | 0 | 179525 | 175774 | 0 |
| 1930 | Cáceres | 102 of 104 | 0 | 0 | 223068 | 226688 | 0 |
| 1930 | Cádiz | 115 of 115 | 0 | 0 | 252784 | 255188 | 0 |
| 1930 | Castellón de la Plana | 103 of 103 | 0 | 0 | 152334 | 156412 | 0 |
| 1930 | Ciudad Real | 109 of 109 | 0 | 0 | 242670 | 248987 | 0 |
| 1930 | Córdoba | 103 of 105 | 0 | 0 | 335681 | 333181 | 2 |
| 1930 | Coruña (La) | 110 of 111 | 0 | 0 | 346078 | 421530 | 0 |
| 1930 | Cuenca | 103 of 103 | 0 | 0 | 155288 | 154238 | 0 |
| 1930 | Gerona | 103 of 103 | 0 | 0 | 160649 | 164902 | 0 |
| 1930 | Granada | 107 of 107 | 0 | 0 | 319448 | 324257 | 0 |
| 1930 | Guadalajara | 102 of 102 | 0 | 0 | 104358 | 99640 | 0 |
| 1930 | Guipúzcoa | 103 of 103 | 0 | 0 | 147653 | 154676 | 0 |
| 1930 | Huelva | 109 of 110 | 0 | 0 | 175394 | 179569 | 1 |
| 1930 | Huesca | 101 of 101 | 0 | 0 | 126614 | 116344 | 0 |
| 1930 | Jaén | 108 of 108 | 0 | 0 | 338726 | 335689 | 0 |
| 1930 | León | 108 of 108 | 0 | 0 | 214985 | 226923 | 0 |
| 1930 | Lérida | 96 of 96 | 0 | 0 | 162028 | 152407 | 0 |
| 1930 | Logroño | 102 of 102 | 0 | 0 | 101024 | 102765 | 0 |
| 1930 | Lugo | 104 of 104 | 0 | 0 | 225959 | 242660 | 0 |
| 1930 | Madrid | 106 of 109 | 0 | 0 | 655067 | 728884 | 0 |
| 1930 | Málaga | 111 of 111 | 0 | 0 | 305385 | 307775 | 0 |
| 1930 | Murcia | 108 of 108 | 0 | 0 | 318876 | 326573 | 0 |
| 1930 | Navarra | 103 of 103 | 0 | 0 | 172604 | 173279 | 0 |
| 1930 | Orense | 106 of 106 | 0 | 0 | 199460 | 226583 | 0 |
| 1930 | Oviedo | 105 of 105 | 0 | 0 | 373057 | 418798 | 0 |
| 1930 | Palencia | 104 of 104 | 0 | 0 | 102534 | 105012 | 0 |
| 1930 | Palmas (Las) | 107 of 107 | 0 | 0 | 121670 | 129321 | 0 |
| 1930 | Pontevedra | 107 of 107 | 0 | 0 | 251122 | 316889 | 0 |
| 1930 | Salamanca | 114 of 114 | 0 | 0 | 165236 | 173865 | 0 |
| 1930 | Santa Cruz de Tenerife | 113 of 113 | 0 | 0 | 141678 | 162459 | 0 |
| 1930 | Santander | 111 of 111 | 0 | 0 | 173054 | 191093 | 0 |
| 1930 | Segovia | 103 of 103 | 0 | 0 | 88079 | 86079 | 0 |
| 1930 | Sevilla | 113 of 113 | 0 | 0 | 399456 | 405796 | 0 |
| 1930 | Soria | 103 of 103 | 0 | 0 | 77412 | 78795 | 0 |
| 1930 | Tarragona | 103 of 104 | 0 | 0 | 173708 | 176960 | 0 |
| 1930 | Teruel | 102 of 103 | 0 | 0 | 127820 | 124965 | 1 |
| 1930 | Toledo | 112 of 112 | 0 | 0 | 245428 | 243968 | 0 |
| 1930 | Valencia | 104 of 106 | 0 | 0 | 512460 | 529694 | 2 |
| 1930 | Valladolid | 103 of 103 | 0 | 0 | 147056 | 154515 | 0 |
| 1930 | Vizcaya | 103 of 103 | 0 | 0 | 235408 | 249797 | 0 |
| 1930 | Zamora | 103 of 103 | 0 | 0 | 135188 | 144960 | 0 |
| 1930 | Zaragoza | 102 of 103 | 0 | 0 | 266706 | 269110 | 0 |
| 1940 | Navarra | 204 of 204 | 0 | 0 | 183426 | 186192 | 0 |
| 1940 | Orense | 218 of 218 | 0 | 0 | 216366 | 241906 | 0 |
| 1940 | Oviedo | 222 of 222 | 0 | 0 | 393999 | 442643 | 0 |
| 1940 | Palencia | 204 of 204 | 0 | 0 | 105193 | 111915 | 0 |
| 1940 | Pontevedra | 221 of 222 | 0 | 0 | 291456 | 350307 | 0 |
| 1940 | Salamanca | 212 of 212 | 0 | 0 | 189192 | 201276 | 0 |
| 1940 | Santa Cruz de Tenerife | 220 of 220 | 0 | 0 | 172794 | 186976 | 0 |
| 1940 | Santander | 202 of 202 | 0 | 0 | 187361 | 206349 | 0 |
| 1940 | Segovia | 201 of 202 | 0 | 0 | 95153 | 94037 | 1 |
| 1940 | Sevilla | 220 of 220 | 0 | 0 | 464935 | 498109 | 0 |
| 1940 | Soria | 202 of 202 | 0 | 0 | 78365 | 81459 | 0 |
| 1940 | Tarragona | 212 of 212 | 0 | 0 | 160145 | 179154 | 0 |
| 1940 | Teruel | 202 of 202 | 0 | 0 | 114125 | 117939 | 0 |
| 1940 | Toledo | 210 of 210 | 0 | 0 | 232952 | 247056 | 0 |
| 1940 | Valencia | 206 of 206 | 0 | 0 | 599781 | 656852 | 0 |
| 1940 | Valladolid | 216 of 216 | 0 | 0 | 161782 | 170744 | 0 |
| 1940 | Vizcaya | 206 of 206 | 0 | 0 | 243095 | 268040 | 0 |
| 1940 | Zamora | 210 of 210 | 0 | 0 | 143840 | 154882 | 0 |
| 1940 | Zaragoza | 206 of 206 | 0 | 0 | 292109 | 302986 | 0 |

Gap: total minus the sum of the ages, after setting the cells below.

With the total of Valencia set, the provinces of 1930 add up to 23,563,867, the published population of Spain in that census.

## Cells set by the totals

- 1930, Albacete, male, age 50: printed 2448, used 2438
- 1930, Badajoz, female, age 75: printed 1033, used 1003
- 1930, Badajoz, male, age 20: printed 6553, used 6653
- 1930, Córdoba, female, age 60: printed 4581, used 4588
- 1930, Córdoba, male, age 101: printed 1, used 0
- 1930, Huelva, male, age 60: printed 1889, used 1879
- 1930, Teruel, female, age 61: printed 880, used 850
- 1930, Valencia, female, age total: printed 529640, used 529694
- 1930, Valencia, male, age 8: printed 10572, used 10579
- 1940, Segovia, male, age 5: printed 3235, used 2235

## Other notes

- 1930, Álava, age 8: print disagrees: male + female = 2371, printed both 2361 (column total agrees with 2371)
- 1930, Albacete, age 50: print disagrees: male printed 2448; marital columns, TOTAL GENERAL and column total imply 2438
- 1930, Albacete, age 64: print disagrees: male + female = 1973, printed both 1937
- 1930, Badajoz, age 20: print disagrees: male printed 6553; marital columns, TOTAL GENERAL and column total imply 6653
- 1930, Badajoz, age 75: print disagrees: female printed 1033; marital columns, TOTAL GENERAL and column total imply 1003
- 1930, Cáceres, age 73: print disagrees: male + female = 865, printed both 863
- 1930, Cáceres, age 93: print disagrees: male + female = 7, printed both 3
- 1930, Cáceres, age total: print disagrees: ages sum of both is 449750 (rows 73 and 93), printed total 449756
- 1930, Córdoba, age 68: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 69: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 70: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 71: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 72: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 73: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 74: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 75: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 76: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 77: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 78: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 79: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 80: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 81: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 82: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 83: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 84: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 85: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 86: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age; print disagrees: male marital-status columns add to 78
- 1930, Córdoba, age 87: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age; print disagrees: male marital-status columns add to 49
- 1930, Córdoba, age 88: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age; print disagrees: male marital-status columns add to 45
- 1930, Córdoba, age 89: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age; print disagrees: male marital-status columns add to 21
- 1930, Córdoba, age 90: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age; print disagrees: male marital-status columns add to 34
- 1930, Córdoba, age 91: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age; print disagrees: male marital-status columns add to 22
- 1930, Córdoba, age 92: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age; print disagrees: male marital-status columns add to 18
- 1930, Córdoba, age 93: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 94: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age; print disagrees: male marital-status columns add to 4
- 1930, Córdoba, age 95: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age; print disagrees: male marital-status columns add to 3
- 1930, Córdoba, age 96: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 97: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 98: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 99: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age
- 1930, Córdoba, age 100: male TOTAL column is set one line higher than its row in the print from age 68 on; value assigned to its age; print disagrees: male marital-status columns add to 1
- 1930, Córdoba, age 101: male TOTAL column set one line higher in the print; print disagrees: male 1 (one bachelor) but TOTAL GENERAL empty
- 1930, Córdoba, age total: print disagrees: ages add to male 335682 and female 333174 (row 60); page with ages 61+ is headed CORDOBA (CAPITAL) by mistake but is the province table
- 1930, Córdoba, age 60: print disagrees: female printed 4.581 but S+M+W+nc = 4588 = both - male
- 1930, Coruña (La), age 52: print disagrees: both printed 6.990 but male + female = 6690 (the printed total implies 6690)
- 1930, Coruña (La), age total: print disagrees: ages add to both 767908 because of row 52
- 1930, Gerona, age 65: female TOTAL prints a broken digit (1. 39); read as 1239 from S+M+W+nc and both - male
- 1930, Huelva, age 21: print disagrees: male parts by marital status sum to 2806; printed total 2801 kept (agrees with both)
- 1930, Huelva, age 60: print disagrees: male total 1889 but 115+1490+274=1879; both (4291) and column total agree with 1879
- 1930, Huelva, age 62: TOTAL GENERAL faint in print; last digit from male+female
- 1930, Huelva, age 63: TOTAL GENERAL faint in print; last digit from male+female
- 1930, Huelva, age 64: TOTAL GENERAL faint in print; last digit from male+female
- 1930, Huelva, age 66: TOTAL GENERAL faint in print; last digit from male+female
- 1930, Huelva, age 67: TOTAL GENERAL faint in print; last digit from male+female
- 1930, Jaén, age 0: print disagrees: male total 8941 vs solteros 8491 printed; both and column total agree with 8941
- 1930, León, age 42: last digit of both faint (looks like 0); 9 from row and column checks
- 1930, Madrid, age 21: print disagrees: both printed 18239, male+female=28239
- 1930, Madrid, age 26: print disagrees: both printed 26797, male+female=26767
- 1930, Madrid, age 70: print disagrees: both printed 6252, male+female=6352
- 1930, Málaga, age 1: faint print: female last digit (6436) set by the column total and the age-group table (0-4 female 34865)
- 1930, Sevilla, age 61: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 62: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 63: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 64: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 65: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 66: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 67: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 68: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 69: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 70: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 71: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 72: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 73: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 74: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 75: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 76: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 77: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 78: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 79: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 80: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 81: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 82: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 83: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 84: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 85: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 86: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 87: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 88: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 89: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 90: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 91: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 92: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 93: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 94: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 95: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 96: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 97: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 98: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 99: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 100: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 101: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 102: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 106: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age 109: both: general column faded on scan; taken as male+female
- 1930, Sevilla, age total: both: general total faded on scan (805 legible); taken as male+female
- 1930, Tarragona, age 97: print disagrees: male 3 + female 3 = 6, printed TOTAL GENERAL 5 (the column sum of TOTAL GENERAL is then 1 short of its total)
- 1930, Teruel, age 61: print disagrees: female TOTAL printed 880, but S+C+W+nc = 850 = both - male; a handwritten 850 is under it; female column sum exceeds its printed total by 30
- 1930, Valencia, age 8: print disagrees: male TOTAL printed 10572, but single 10579 and TOTAL GENERAL minus female give 10579 (male column sum is 7 short of its total)
- 1930, Valencia, age total: print disagrees: female TOTAL printed 529640, but the ages and S+C+W+nc add to 529694, and male + 529694 = TOTAL GENERAL
- 1930, Zaragoza, age 13: print disagrees: TOTAL GENERAL printed 6973, male 5069 + female 4904 = 9973 (column sum of TOTAL GENERAL is 3000 short of its total)
- 1940, Orense, age 105: print disagrees: male married 1 here, but the 105-109 summary has 1 widowed; printed C and V totals follow the summary
- 1940, Pontevedra, age 11: print disagrees: male single printed 7663, total 6663; column totals and 10-14 summary (35779) agree with 6663
- 1940, Segovia, age 5: print disagrees: male total printed 3235, single 2235; the column totals agree with 2235
- 1940, Toledo, age 28: m_widowed faint, looks like 36; glyph height, row, column and five-year summary give 35
- 1940, Toledo, age 40: f_married last digit faint; row, column and five-year summary give 2766
