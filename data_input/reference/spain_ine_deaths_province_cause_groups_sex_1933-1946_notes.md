# Spain: deaths by province, sex and cause group, 1933, 1934, 1935, 1936, 1937, 1938, 1939, 1940, 1941, 1942, 1943, 1944, 1945, 1946

Data: `spain_ine_deaths_province_cause_groups_sex_1933-1946.csv`, one line per province, sex and rubric (sum the rubrics of a group to get the group). Built by `code/92_spain_cause_groups.R`.

Source: INE, *Movimiento natural de la población de España*, yearly volumes, table "Defunciones clasificadas por provincias, sexo y causas de muerte" (detailed international list in 1933-1940, abridged list in 1941-1946; the 1944-1946 rubric map is the one of 1941, the same list and page layout). Deaths by year of registration. Rubrics were mapped to groups by reading the page headers; cells were read by a digit reader and, where a column did not add up to its printed total for Spain, transcribed from the page image.

`how_verified`: `column_total` the column adds up to its printed total as read; `column_total_repaired` after a one-digit repair; `agent` transcribed from the image and checked against the printed total (a note says when the printed total itself disagrees); `summary_table` taken from the province x sex summary table; `not_verified` the column does not add up and was not transcribed.

## Groups

1. total of all causes
2. violent deaths (homicide, war, executions)
3. suicide
4. accidents and other violent or accidental deaths
5. sudden death
6. ill-defined or unspecified causes
7. diseases of the heart
8. other diseases of the circulatory system
9. tuberculosis of the respiratory system
10. other tuberculosis
11. typhus (exanthematic)
12. typhoid and paratyphoid fever
13. influenza
14. pneumonia, bronchopneumonia and bronchitis
15. diarrhoea and enteritis
16. nutritional deficiencies and avitaminoses
17. senility
18. cancer and other malignant tumours

## 1933

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTAL GENERAL todas las causas | cols 15-16 var/hem; col 17 = third Total column |
| 2 violent deaths (homicide, war, executions) | 173 Homicidio por arma de fuego; 174 Homicidio por instrumento cortante o punzante; 175 Otros homicidios (de mas de un ano); 196 Heridas de guerra; 197 Ejecucion en poblacion civil por ejercitos beligerantes; 198 Ejecucion judicial | homicide other means; war wounds |
| 3 suicide | 163 Suicidio por ingestion de venenos o corrosivos; 164 Suicidio por gases toxicos; 165 Suicidio por suspension o estrangulacion; 166 Suicidio por sumersion; 167 Suicidio por arma de fuego; 168 Suicidio por instrumento cortante o punzante; 169 Suicidio por arrojarse desde lugar elevado; 170 Suicidio por aplastamiento; 171 Otros suicidios |  |
| 4 accidents and other violent or accidental deaths | 172a Infanticidio inmediatamente despues del nacimiento; 172b Infanticidio otros, antes del ano; 176 Ataque de animales venenosos; 177 Envenenamiento por alimentos; 178 Absorcion casual de gases toxicos; 179 Otros envenenamientos casuales agudos; 180 Consecuencias de incendio; 181 Quemadura casual excepto incendio; 182 Sofocacion mecanica casual; 183 Sumersion casual; 184 Traumatismo casual por arma de fuego excepto guerra; 185 Traumatismo casual por instrumento cortante o punzante; 186 Traumatismo casual por caida aplastamiento desmoronamiento; 187 Cataclismo; 188 Violencias producidas por animales; 189 Hambre o sed; 190 Frio excesivo; 191 Calor excesivo; 192 Rayo; 193 Accidentes por corrientes electricas; 194a Otros accidentes: cuerpo extrano; 194b Otros accidentes: otros; 195 Muerte violenta cuya naturaleza es desconocida | infanticide (children under 1 year); violent death of unknown nature (accident, homicide or suicide) |
| 5 sudden death | 199 Muerte repentina |  |
| 6 ill-defined or unspecified causes | 200 Causas no especificadas o mal definidas |  |
| 7 diseases of the heart | 90 Pericarditis; 91 Endocarditis aguda; 92 Endocarditis cronica incl. afecciones valvulares; 93a Miocarditis aguda; 93b Miocarditis cronica y degeneracion miocardica; 93c Miocarditis no especificada; 94 Enfermedades de arterias coronarias y angina de pecho; 95a Otras enf. del corazon: funcionales; 95b Otras enf. del corazon: otras y no especificadas | loose: pericardium disease |
| 8 other diseases of the circulatory system | 82a Hemorragia cerebral; 82b Embolia o trombosis cerebral; 82c Hemiplejia y otras paralisis sin causa especificada; 96 Aneurisma excepto del corazon; 97 Arterioesclerosis excepto arterias coronarias; 98a Gangrena senil; 98b Gangrena otras; 99 Otras enfermedades de las arterias; 100 Enfermedades de las venas: varices hemorroides flebitis; 101 Enfermedades del sistema linfatico, linfangitis; 102 Anomalias idiopaticas de la presion sanguinea; 103 Otras enfermedades del aparato circulatorio | loose: apoplexy-type, no cause stated; loose: lymphatic, in circulatory chapter of the list; loose |
| 9 tuberculosis of the respiratory system | 23 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 24 Tuberculosis de meninges y sistema nervioso central; 25 Tuberculosis de intestinos y peritoneo; 26 Tuberculosis de la columna vertebral; 27 Tuberculosis de huesos y articulaciones; 28 Tuberculosis de piel y tejido celular; 29 Tuberculosis del sistema linfatico; 30 Tuberculosis del aparato genito-urinario; 31 Tuberculosis de otros organos; 32a Tuberculosis diseminada aguda; 32b Tuberculosis diseminada cronica; 32c Tuberculosis diseminada no especificada |  |
| 11 typhus (exanthematic) | 3 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebre tifoidea (tifus abdominal); 2 Fiebres paratifoideas (paratifus) |  |
| 13 influenza | 11a Gripe con complicaciones respiratorias; 11b Gripe sin complicaciones respiratorias |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 106a Bronquitis aguda; 106b Bronquitis cronica; 106c Bronquitis no especificada; 107 Bronconeumonia (comprendida bronquitis capilar); 108 Neumonia lobular; 109 Neumonia no especificada |  |
| 15 diarrhoea and enteritis | 119 Diarrea y enteritis (menores de dos anos); 120a Diarrea y enteritis (de dos y mas anos); 120b Ulceracion intestinal | children under 2 years; loose: intestinal ulceration shares rubric 120 |
| 16 nutritional deficiencies and avitaminoses | 60a Escorbuto infantil (Barlow); 60b Escorbuto; 61 Beriberi; 62 Pelagra; 63 Raquitismo; 64 Osteomalacia | loose: deficiency-related bone disease |
| 17 senility | 162a Senilidad con demencia senil; 162b Senilidad sin demencia senil |  |
| 18 cancer and other malignant tumours | 45 Cancer de cavidad bucal y faringe; 46a Cancer del esofago; 46b Cancer del estomago y duodeno; 46c Cancer del recto; 46d Cancer del higado y vias biliares; 46e Cancer del pancreas; 46f Cancer del peritoneo; 46g Cancer otros del tubo digestivo; 47 Cancer del aparato respiratorio; 48 Cancer del utero; 49 Cancer de los demas organos genitales de la mujer; 50 Cancer de los senos; 51 Cancer de organos genito-urinarios del hombre; 52 Cancer de la piel; 53 Cancer de otros organos o no especificados; 55a Tumores de caracter maligno no especificado: genitales mujer; 55b Tumores de caracter maligno no especificado: otros organos | loose: malignancy not specified |

Corrected on the image after comparing with table XXIII (2026-12-23): 20 cells of rubrics 188, 187, 3, 165, 28, 93c, 106c, mostly read one row off.

Columns adding up to the printed total for Spain: 224 of 226.

## 1934

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | none in this list |  |
| 2 violent deaths (homicide, war, executions) | 173 Homicidio por arma de fuego; 174 Homicidio por instrumento cortante o punzante; 175 Otros homicidios; 196 Heridas de guerra; 197 Ejecucion en la poblacion civil por los ejercitos beligerantes; 198 Ejecucion judicial | war wounds; no separate bombing or gas rubric; execution by belligerent armies |
| 3 suicide | 163 Suicidio por veneno o sustancias corrosivas; 164 Suicidio por gases toxicos; 165 Suicidio por suspension o estrangulacion; 166 Suicidio por sumersion; 167 Suicidio por arma de fuego; 168 Suicidio por instrumento cortante o punzante; 169 Suicidio por arrojarse desde lugar elevado; 170 Suicidio por aplastamiento; 171 Otros suicidios |  |
| 4 accidents and other violent or accidental deaths | 172a Infanticidio inmediatamente despues del nacimiento; 172b Infanticidio otros antes del ano; 176 Ataque de animales venenosos; 177 Envenenamiento por alimentos; 178 Absorcion casual de gases toxicos; 179 Otros envenenamientos casuales agudos; 180 Consecuencias de incendio; 181 Quemadura casual excepto incendio; 182 Sofocacion mecanica casual; 183 Sumersion casual; 184 Traumatismo casual por arma de fuego; 185 Traumatismo casual por instrumento cortante o punzante; 186 Traumatismo por caida aplastamiento y desmoronamiento; 187 Cataclismo; 188 Violencias producidas por animales; 189 Hambre o sed; 190 Frio excesivo; 191 Calor excesivo; 192 Rayo; 193 Accidentes producidos por corrientes electricas; 194a Otros accidentes: cuerpo extrano; 194b Otros accidentes: otros; 195 Muerte violenta cuya naturaleza (accidente homicidio suicidio) es desconocida | infanticide (under 1 year); excludes war wounds; violent death of unknown nature |
| 5 sudden death | 199 Muerte repentina |  |
| 6 ill-defined or unspecified causes | 200 Causas no especificadas o mal definidas |  |
| 7 diseases of the heart | 90 Pericarditis; 91 Endocarditis aguda; 92 Endocarditis cronica y afecciones valvulares; 93a Miocarditis aguda; 93b Miocarditis cronica y degeneracion miocardica; 93c Enfermedades del miocardio no especificadas; 94 Enfermedades de arterias coronarias y angina de pecho; 95a Otras enfermedades del corazon: funcionales; 95b Otras enfermedades del corazon: otras y no especificadas | coronary; could be regrouped with 8 |
| 8 other diseases of the circulatory system | 82a Hemorragia cerebral; 82b Embolia o trombosis cerebral; 82c Hemiplejia y otras paralisis sin causa especificada; 96 Aneurisma excepto del corazon; 97 Arterioesclerosis excepto coronarias; 98a Gangrena senil; 98b Gangrena otras; 99 Otras enfermedades de las arterias; 100 Enfermedades de las venas (varices flebitis); 101 Enfermedades del sistema linfatico (linfangitis); 102 Anomalias idiopaticas de la presion sanguinea; 103 Otras enfermedades del aparato circulatorio | apoplexy-type; cause not specified; circulatory chapter in list; loose fit |
| 9 tuberculosis of the respiratory system | 23 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 24 Tuberculosis de meninges y sistema nervioso central; 25 Tuberculosis de intestinos y peritoneo; 26 Tuberculosis de la columna vertebral; 27 Tuberculosis de huesos y articulaciones; 28 Tuberculosis de la piel y tejido celular; 29 Tuberculosis del sistema linfatico; 30 Tuberculosis del aparato genito-urinario; 31 Tuberculosis de otros organos; 32a Tuberculosis diseminada aguda; 32b Tuberculosis diseminada cronica; 32c Tuberculosis diseminada no especificada |  |
| 11 typhus (exanthematic) | 3 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebre tifoidea (tifoidea abdominal); 2 Fiebres paratificas (paratifoideas) |  |
| 13 influenza | 11a Gripe o influenza con complicaciones respiratorias; 11b Gripe o influenza sin complicaciones respiratorias |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 106a Bronquitis aguda; 106b Bronquitis cronica; 106c Bronquitis no especificada; 107 Bronconeumonia (incl. bronquitis capilar); 108 Neumonia lobular; 109 Neumonia no especificada; 114a Neumonia intersticial cronica (incl. enf. profesionales del aparato respiratorio) | chronic interstitial pneumonia; loose fit |
| 15 diarrhoea and enteritis | 119 Diarrea y enteritis (menores de dos anos); 120a Diarrea y enteritis (de dos y mas anos) | 120b intestinal ulceration not mapped |
| 16 nutritional deficiencies and avitaminoses | 60a Escorbuto infantil (enfermedad de Barlow); 60b Escorbuto; 61 Beriberi; 62 Pelagra; 63 Raquitismo |  |
| 17 senility | 162a Senilidad con demencia senil; 162b Senilidad sin demencia senil |  |
| 18 cancer and other malignant tumours | 45 Cancer de cavidad bucal y faringe; 46a Cancer del esofago; 46b Cancer del estomago y duodeno; 46c Cancer del recto; 46d Cancer del higado y vias biliares; 46e Cancer del pancreas; 46f Cancer del peritoneo; 46g Cancer tubo digestivo otros; 47 Cancer del aparato respiratorio; 48 Cancer del utero; 49 Cancer de otros organos genitales de la mujer; 50 Cancer de los senos; 51 Cancer de organos genito-urinarios del hombre; 52 Cancer de la piel; 53 Cancer de otros organos o no especificados; 55a Tumores de caracter maligno no especificado: organos genitales mujer; 55b Tumores de caracter maligno no especificado: otros organos | tumours whose malignant character is not specified; loose fit |

Rubric 120b (intestinal ulceration) was read later (2026-12-23) and is in group 15. Women, Albacete and Jaén: 119 + 120a + 120b is 50 below table XXIII in each, and the columns 119 and 120a are each 50 below their printed total; which cell of each province is misprinted cannot be told, so they stay as printed.

Corrected on the image after comparing with table XXIII (2026-12-23): 16 cells of rubrics 185, 176, 194a, 32b, mostly read one row off.

Set from the column total and from table XXIII, which both imply the value: rubric 2, Huesca women, printed 3, used 8; rubric 11b, Ávila women, printed 3, used 8.

Columns adding up to the printed total for Spain: 217 of 222.

## 1935

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTAL GENERAL (todas las causas) | only Var. and Hem.; no third Total column |
| 2 violent deaths (homicide, war, executions) | 173 Homicidio por arma de fuego (de un ano y mas); 174 Homicidio por instrumento cortante o punzante (de un ano y mas); 175 Otros homicidios (de un ano y mas); 196 Heridas de guerra; 197 Ejecucion en la poblacion civil por los ejercitos beligerantes; 198 Ejecucion judicial | homicide by firearm; homicide by cutting instrument; homicide other; war wounds (no separate bombing or gas rubric); execution by belligerent armies; judicial execution |
| 3 suicide | 163 Suicidio por ingestion de venenos o substancias corrosivas; 164 Suicidio por gases toxicos; 165 Suicidio por suspension o estrangulacion; 166 Suicidio por sumersion; 167 Suicidio por arma de fuego; 168 Suicidio por instrumento cortante o punzante; 169 Suicidio por arrojarse desde un lugar elevado; 170 Suicidio por aplastamiento; 171 Otros suicidios |  |
| 4 accidents and other violent or accidental deaths | 172a Infanticidio inmediatamente despues del nacimiento; 172b Infanticidio otros antes del ano; 176 Ataque de animales venenosos; 177 Envenenamiento por alimentos; 178 Absorcion casual de gases toxicos; 179 Otros envenenamientos casuales agudos excepto por gases; 180 Consecuencias de incendio; 181 Quemadura casual excepto por incendio; 182 Sofocacion mecanica casual; 183 Sumersion casual; 184 Traumatismo casual por arma de fuego excepto heridas de guerra; 185 Traumatismo casual por instrumento cortante o punzante excepto guerra; 186 Traumatismo casual por caida aplastamiento y desmoronamiento; 187 Cataclismo; 188 Violencias producidas por animales; 189 Hambre o sed; 190 Frio excesivo; 191 Calor excesivo; 192 Rayo; 193 Accidentes por corrientes electricas; 194a Otros accidentes: cuerpo extrano; 194b Otros accidentes: otros; 195 Muerte violenta de naturaleza desconocida | infanticide (children under 1 year); not homicide of rubrics 173-175; also nutritional in a loose sense; kept in accidents; violent death of unknown nature (accident, homicide or suicide) |
| 5 sudden death | 199 Muerte repentina |  |
| 6 ill-defined or unspecified causes | 200 Causas no especificadas o mal definidas |  |
| 7 diseases of the heart | 90 Pericarditis; 91 Endocarditis aguda; 92 Endocarditis cronica (afecciones valvulares); 93a Miocarditis aguda; 93b Miocarditis cronica y degeneracion miocardica; 93c Enfermedades del miocardio no especificadas; 94 Enfermedades de las arterias coronarias y angina de pecho; 95a Otras enfermedades del corazon: funcionales; 95b Otras enfermedades del corazon: otras y no especificadas |  |
| 8 other diseases of the circulatory system | 82a Hemorragia cerebral; 82b Embolia o trombosis cerebral; 82c Hemiplejia y otras paralisis sin causa especificada; 96 Aneurisma (excepto del corazon); 97 Arterioesclerosis (excepto coronarias); 98a Gangrena senil; 98b Gangrena otras; 99 Otras enfermedades de las arterias; 100 Enfermedades de las venas (varices, hemorroides, flebitis); 101 Enfermedades del sistema linfatico; 102 Anomalias idiopaticas de la presion sanguinea; 103 Otras enfermedades del aparato circulatorio | stroke-type; listed under nervous system in the printed list; loose fit: lymphatic disease (linfangitis), printed under circulatory |
| 9 tuberculosis of the respiratory system | 23 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 24 Tuberculosis de las meninges y del sistema nervioso central; 25 Tuberculosis de los intestinos y del peritoneo; 26 Tuberculosis de la columna vertebral; 27 Tuberculosis de los huesos y de las articulaciones; 28 Tuberculosis de la piel y tejido celular subcutaneo; 29 Tuberculosis del sistema linfatico; 30 Tuberculosis del aparato genito-urinario; 31 Tuberculosis de otros organos; 32a Tuberculosis diseminada aguda; 32b Tuberculosis diseminada cronica; 32c Tuberculosis diseminada no especificada |  |
| 11 typhus (exanthematic) | 3 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebre tifoidea (tifus abdominal); 2 Fiebres paratifoideas (paratifus) |  |
| 13 influenza | 11a Gripe o influenza con complicaciones respiratorias indicadas; 11b Gripe o influenza sin complicaciones respiratorias indicadas |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 106a Bronquitis aguda; 106b Bronquitis cronica; 106c Bronquitis no especificada; 107 Bronconeumonia (incluye bronquitis capilar); 108 Neumonia lobular; 109 Neumonia no especificada |  |
| 15 diarrhoea and enteritis | 119 Diarrea y enteritis (menores de dos anos); 120a Diarrea y enteritis (dos anos y mas); 120b Ulceracion intestinal (dos anos y mas) | loose fit: part of rubric 120 diarrhoea, enteritis and intestinal ulceration |
| 16 nutritional deficiencies and avitaminoses | 60a Escorbuto infantil (enfermedad de Barlow); 60b Escorbuto; 61 Beriberi; 62 Pelagra; 63 Raquitismo; 64 Osteomalacia | loose fit: deficiency-related bone disease; omit if strict |
| 17 senility | 162a Senilidad con demencia senil; 162b Senilidad sin demencia senil |  |
| 18 cancer and other malignant tumours | 45 Cancer de la cavidad bucal y de la faringe; 46a Cancer del esofago; 46b Cancer del estomago y duodeno; 46c Cancer del recto; 46d Cancer del higado y vias biliares; 46e Cancer del pancreas; 46f Cancer del peritoneo; 46g Otros tumores malignos del tubo digestivo y peritoneo; 47 Cancer del aparato respiratorio; 48 Cancer del utero; 49 Cancer de los demas organos genitales de la mujer; 50 Cancer de los senos; 51 Cancer de los organos genito-urinarios del hombre; 52 Cancer de la piel; 53 Cancer de otros organos o no especificados |  |

Corrected on the image after comparing with table XXIII (2026-12-23): 2 cells of rubrics 3, mostly read one row off.

Columns adding up to the printed total for Spain: 222 of 222.

## 1936

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTAL GENERAL (all causes) | only Var./Hem. columns; no third Total column |
| 2 violent deaths (homicide, war, executions) | 173 Homicidio por arma de fuego (1 anio y mas); 174 Homicidio por instrumento cortante o punzante; 175 Otros homicidios (1 anio y mas); 196 Heridas de guerra; 197 Ejecucion en poblacion civil por los ejercitos beligerantes; 198 Ejecucion judicial | war wounds; executions by belligerent armies; judicial execution |
| 3 suicide | 163 Suicidio por ingestion de venenos o corrosivos; 164 Suicidio por gases toxicos; 165 Suicidio por suspension o estrangulacion; 166 Suicidio por sumersion; 167 Suicidio por arma de fuego; 168 Suicidio por instrumento cortante o punzante; 169 Suicidio por arrojarse desde lugar elevado; 170 Suicidio por aplastamiento; 171 Otros suicidios |  |
| 4 accidents and other violent or accidental deaths | 172a Infanticidio inmediatamente despues del nacimiento; 172b Infanticidio otros antes del anio; 176 Ataque de animales venenosos; 177 Envenenamiento por alimentos; 178 Absorcion casual de gases toxicos; 179 Otros envenenamientos casuales agudos; 180 Consecuencias de incendio; 181 Quemadura casual excepto incendio; 182 Sofocacion mecanica casual; 183 Sumersion casual; 184 Traumatismo casual por arma de fuego excepto heridas de guerra; 185 Traumatismo casual por instrumento cortante excepto guerra; 186 Traumatismo casual por caida aplastamiento desmoronamiento; 187 Cataclismo; 188 Violencias producidas por animales; 189 Hambre o sed; 190 Frio excesivo; 191 Calor excesivo; 192 Rayo; 193 Accidentes por corrientes electricas; 194a Otros accidentes: cuerpo extrano; 194b Otros accidentes: otros; 195 Muerte violenta de naturaleza desconocida | infanticide, children under 1 year; accidental firearm; deprivation; kept in accidents; violent death, unknown nature (accident, homicide or suicide) |
| 5 sudden death | 199 Muerte repentina |  |
| 6 ill-defined or unspecified causes | 200 Causas no especificadas o mal definidas |  |
| 7 diseases of the heart | 90 Pericarditis; 91 Endocarditis aguda; 92 Endocarditis cronica y afecciones valvulares; 93a Miocarditis aguda; 93b Miocarditis cronica y degeneracion miocardica; 93c Enfermedades del miocardio no especificadas; 94 Arterias coronarias y angina de pecho; 95a Enfermedades funcionales del corazon; 95b Otras y no especificadas del corazon | loose: pericardium |
| 8 other diseases of the circulatory system | 82a Hemorragia cerebral; 82b Embolia o trombosis cerebral; 82c Hemiplejia y otras paralisis sin causa especificada; 96 Aneurisma excepto del corazon; 97 Arterioesclerosis excepto coronarias; 98a Gangrena senil; 98b Gangrena otras; 99 Otras enfermedades de las arterias; 100 Enfermedades de las venas: varices hemorroides flebitis; 102 Anomalias idiopaticas de la presion sanguinea; 103 Otras enfermedades del aparato circulatorio | loose: apoplexy-type; loose; loose: hypertension |
| 9 tuberculosis of the respiratory system | 23 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 24 Tuberculosis de meninges y sistema nervioso; 25 Tuberculosis de intestinos y peritoneo; 26 Tuberculosis de la columna vertebral; 27 Tuberculosis de huesos y articulaciones; 28 Tuberculosis de piel y tejido celular; 29 Tuberculosis del sistema linfatico; 30 Tuberculosis del aparato genito-urinario; 31 Tuberculosis de otros organos; 32a Tuberculosis diseminada aguda; 32b Tuberculosis diseminada cronica; 32c Tuberculosis diseminada no especificada |  |
| 11 typhus (exanthematic) | 3 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebre tifoidea (tifus abdominal); 2 Fiebres paratifoideas |  |
| 13 influenza | 11a Gripe con complicaciones respiratorias; 11b Gripe sin complicaciones respiratorias |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 106a Bronquitis aguda; 106b Bronquitis cronica; 106c Bronquitis no especificada; 107 Bronconeumonia (incl. bronquitis capilar); 108 Neumonia lobular; 109 Neumonia no especificada |  |
| 15 diarrhoea and enteritis | 119 Diarrea y enteritis (menores de dos anios); 120a Diarrea enteritis (dos y mas anios); 120b Ulceracion intestinal (dos y mas anios) | loose: part of rubric 120 diarrhoea-enteritis-ulceration |
| 16 nutritional deficiencies and avitaminoses | 60a Escorbuto infantil (Barlow); 60b Escorbuto; 61 Beriberi; 62 Pelagra; 63 Raquitismo; 64 Osteomalacia | loose: deficiency-related |
| 17 senility | 162a Senilidad con demencia senil; 162b Senilidad sin demencia senil |  |
| 18 cancer and other malignant tumours | 45 Cancer cavidad bucal y faringe; 46a Cancer del esofago; 46b Cancer del estomago y duodeno; 46c Cancer del recto; 46d Cancer del higado y vias biliares; 46e Cancer del pancreas; 46f Cancer del peritoneo; 46g Cancer digestivo otros; 47 Cancer del aparato respiratorio; 48 Cancer del utero; 49 Cancer otros organos genitales de la mujer; 50 Cancer de los senos; 51 Cancer organos genito-urinarios del hombre; 52 Cancer de la piel; 53 Cancer otros organos o no especificados; 55a Tumores de caracter maligno no especificado: genitales mujer; 55b Tumores de caracter maligno no especificado: otros organos | loose: malignancy not specified |

Corrected on the image after comparing with table XXIII (2026-12-23): 4 cells of rubrics 184, 32b, mostly read one row off.

Set from the column total and from table XXIII, which both imply the value: rubric 82c, Navarra women, printed 7, used 17.

Columns adding up to the printed total for Spain: 223 of 224.

## 1937

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTAL GENERAL Varones/Hembras (all causes) | no third Total column |
| 2 violent deaths (homicide, war, executions) | 173 Homicidio por arma de fuego (1 anio y mas); 174 Homicidio por instrumento cortante o punzante; 175 Otros homicidios (1 anio y mas); 196 Heridas de guerra; 197 Ejecucion en poblacion civil por los ejercitos beligerantes; 198 Ejecucion judicial | war wounds; executions by belligerent armies; judicial execution |
| 3 suicide | 163 Suicidio por ingestion de venenos o corrosivos; 164 Suicidio por gases toxicos; 165 Suicidio por suspension o estrangulacion; 166 Suicidio por sumersion; 167 Suicidio por arma de fuego; 168 Suicidio por instrumento cortante o punzante; 169 Suicidio por arrojarse desde lugar elevado; 170 Suicidio por aplastamiento; 171 Otros suicidios |  |
| 4 accidents and other violent or accidental deaths | 172a Infanticidio inmediatamente despues del nacimiento; 172b Infanticidio otros antes del anio; 176 Ataque de animales venenosos; 177 Envenenamiento por alimentos; 178 Absorcion casual de gases toxicos; 179 Otros envenenamientos casuales agudos; 180 Consecuencias de incendio; 181 Quemadura casual excepto incendio; 182 Sofocacion mecanica casual; 183 Sumersion casual; 184 Traumatismo casual por arma de fuego excepto guerra; 185 Traumatismo casual por instrumento cortante excepto guerra; 186 Traumatismo casual por caida aplastamiento desmoronamiento; 187 Cataclismo; 188 Violencias producidas por animales; 189 Hambre o sed; 190 Frio excesivo; 191 Calor excesivo; 192 Rayo; 193 Accidentes por corrientes electricas; 194a Otros accidentes: cuerpo extrano; 194b Otros accidentes: otros; 195 Muerte violenta de naturaleza desconocida | infanticide, children under 1 year; accidental firearm; deprivation; kept in accidents; violent death, unknown nature (accident, homicide or suicide) |
| 5 sudden death | 199 Muerte repentina |  |
| 6 ill-defined or unspecified causes | 200 Causas no especificadas o mal definidas |  |
| 7 diseases of the heart | 90 Pericarditis; 91 Endocarditis aguda; 92 Endocarditis cronica y afecciones valvulares; 93a Miocarditis aguda; 93b Miocarditis cronica y degeneracion miocardica; 93c Enfermedades del miocardio no especificadas; 94 Arterias coronarias y angina de pecho; 95a Enfermedades funcionales del corazon; 95b Otras y no especificadas del corazon | loose: pericardium |
| 8 other diseases of the circulatory system | 82a Hemorragia cerebral; 82b Embolia o trombosis cerebral; 82c Hemiplejia y otras paralisis sin causa especificada; 96 Aneurisma excepto del corazon; 97 Arterioesclerosis excepto coronarias; 98a Gangrena senil; 98b Gangrena otras; 99 Otras enfermedades de las arterias; 100 Enfermedades de las venas: varices hemorroides flebitis; 102 Anomalias idiopaticas de la presion sanguinea; 103 Otras enfermedades del aparato circulatorio | loose: apoplexy-type; loose; loose: hypertension |
| 9 tuberculosis of the respiratory system | 23 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 24 Tuberculosis de meninges y sistema nervioso; 25 Tuberculosis de intestinos y peritoneo; 26 Tuberculosis de la columna vertebral; 27 Tuberculosis de huesos y articulaciones; 28 Tuberculosis de piel y tejido celular; 29 Tuberculosis del sistema linfatico; 30 Tuberculosis del aparato genito-urinario; 31 Tuberculosis de otros organos; 32a Tuberculosis diseminada aguda; 32b Tuberculosis diseminada cronica; 32c Tuberculosis diseminada no especificada |  |
| 11 typhus (exanthematic) | 3 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebre tifoidea (tifus abdominal); 2 Fiebres paratifoideas |  |
| 13 influenza | 11a Gripe con complicaciones respiratorias; 11b Gripe sin complicaciones respiratorias |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 106a Bronquitis aguda; 106b Bronquitis cronica; 106c Bronquitis no especificada; 107 Bronconeumonia (incl. bronquitis capilar); 108 Neumonia lobular; 109 Neumonia no especificada |  |
| 15 diarrhoea and enteritis | 119 Diarrea y enteritis (menores de dos anios); 120a Diarrea enteritis (dos y mas anios); 120b Ulceracion intestinal (dos y mas anios) | loose: part of rubric 120 diarrhoea-enteritis-ulceration |
| 16 nutritional deficiencies and avitaminoses | 60a Escorbuto infantil (Barlow); 60b Escorbuto; 61 Beriberi; 62 Pelagra; 63 Raquitismo; 64 Osteomalacia | loose: deficiency-related |
| 17 senility | 162a Senilidad con demencia senil; 162b Senilidad sin demencia senil |  |
| 18 cancer and other malignant tumours | 45 Cancer cavidad bucal y faringe; 46a Cancer del esofago; 46b Cancer del estomago y duodeno; 46c Cancer del recto; 46d Cancer del higado y vias biliares; 46e Cancer del pancreas; 46f Cancer del peritoneo; 46g Cancer digestivo otros; 47 Cancer del aparato respiratorio; 48 Cancer del utero; 49 Cancer otros organos genitales de la mujer; 50 Cancer de los senos; 51 Cancer organos genito-urinarios del hombre; 52 Cancer de la piel; 53 Cancer otros organos o no especificados; 55a Tumores de caracter maligno no especificado: genitales mujer; 55b Tumores de caracter maligno no especificado: otros organos | loose: malignancy not specified |

Corrected on the image after comparing with table XXIII (2026-12-23): 6 cells of rubrics 188, 31, 162a, mostly read one row off.

Columns adding up to the printed total for Spain: 224 of 224.

## 1938

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTAL GENERAL (all causes) | third column Total at col 17 |
| 2 violent deaths (homicide, war, executions) | 173 Homicidio por arma de fuego (1 anio y mas); 174 Homicidio por instrumento cortante o punzante; 175 Otros homicidios (1 anio y mas); 196 Heridas de guerra; 197 Ejecucion en poblacion civil por los ejercitos beligerantes; 198 Ejecucion judicial | war wounds; executions by belligerent armies; judicial execution |
| 3 suicide | 163 Suicidio por ingestion de venenos o corrosivos; 164 Suicidio por gases toxicos; 165 Suicidio por suspension o estrangulacion; 166 Suicidio por sumersion; 167 Suicidio por arma de fuego; 168 Suicidio por instrumento cortante o punzante; 169 Suicidio por arrojarse desde lugar elevado; 170 Suicidio por aplastamiento; 171 Otros suicidios |  |
| 4 accidents and other violent or accidental deaths | 172a Infanticidio inmediatamente despues del nacimiento; 172b Infanticidio otros antes del anio; 176 Ataque de animales venenosos; 177 Envenenamiento por alimentos; 178 Absorcion casual de gases toxicos; 179 Otros envenenamientos casuales agudos; 180 Consecuencias de incendio; 181 Quemadura casual excepto incendio; 182 Sofocacion mecanica casual; 183 Sumersion casual; 184 Traumatismo casual por arma de fuego excepto guerra; 185 Traumatismo casual por instrumento cortante excepto guerra; 186 Traumatismo casual por caida aplastamiento desmoronamiento; 187 Cataclismo; 188 Violencias producidas por animales; 189 Hambre o sed; 190 Frio excesivo; 191 Calor excesivo; 192 Rayo; 193 Accidentes por corrientes electricas; 194a Otros accidentes: cuerpo extrano; 194b Otros accidentes: otros; 195 Muerte violenta de naturaleza desconocida | infanticide, children under 1 year; accidental firearm; deprivation; kept in accidents; violent death, unknown nature (accident, homicide or suicide) |
| 5 sudden death | 199 Muerte repentina |  |
| 6 ill-defined or unspecified causes | 200 Causas no especificadas o mal definidas |  |
| 7 diseases of the heart | 90 Pericarditis; 91 Endocarditis aguda; 92 Endocarditis cronica y afecciones valvulares; 93a Miocarditis aguda; 93b Miocarditis cronica y degeneracion miocardica; 93c Enfermedades del miocardio no especificadas; 94 Arterias coronarias y angina de pecho; 95a Enfermedades funcionales del corazon; 95b Otras y no especificadas del corazon | loose: pericardium |
| 8 other diseases of the circulatory system | 82a Hemorragia cerebral; 82b Embolia o trombosis cerebral; 82c Hemiplejia y otras paralisis sin causa especificada; 96 Aneurisma excepto del corazon; 97 Arterioesclerosis excepto coronarias; 98a Gangrena senil; 98b Gangrena otras; 99 Otras enfermedades de las arterias; 100 Enfermedades de las venas: varices hemorroides flebitis; 102 Anomalias idiopaticas de la presion sanguinea; 103 Otras enfermedades del aparato circulatorio | loose: apoplexy-type; loose; loose: hypertension |
| 9 tuberculosis of the respiratory system | 23 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 24 Tuberculosis de meninges y sistema nervioso; 25 Tuberculosis de intestinos y peritoneo; 26 Tuberculosis de la columna vertebral; 27 Tuberculosis de huesos y articulaciones; 28 Tuberculosis de piel y tejido celular; 29 Tuberculosis del sistema linfatico; 30 Tuberculosis del aparato genito-urinario; 31 Tuberculosis de otros organos; 32a Tuberculosis diseminada aguda; 32b Tuberculosis diseminada cronica; 32c Tuberculosis diseminada no especificada |  |
| 11 typhus (exanthematic) | 3 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebre tifoidea (tifus abdominal); 2 Fiebres paratifoideas |  |
| 13 influenza | 11a Gripe con complicaciones respiratorias; 11b Gripe sin complicaciones respiratorias |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 106a Bronquitis aguda; 106b Bronquitis cronica; 106c Bronquitis no especificada; 107 Bronconeumonia (incl. bronquitis capilar); 108 Neumonia lobular; 109 Neumonia no especificada |  |
| 15 diarrhoea and enteritis | 119 Diarrea y enteritis (menores de dos anios); 120a Diarrea enteritis (dos y mas anios); 120b Ulceracion intestinal (dos y mas anios) | loose: part of rubric 120 diarrhoea-enteritis-ulceration |
| 16 nutritional deficiencies and avitaminoses | 60a Escorbuto infantil (Barlow); 60b Escorbuto; 61 Beriberi; 62 Pelagra; 63 Raquitismo; 64 Osteomalacia | loose: deficiency-related |
| 17 senility | 162a Senilidad con demencia senil; 162b Senilidad sin demencia senil |  |
| 18 cancer and other malignant tumours | 45 Cancer cavidad bucal y faringe; 46a Cancer del esofago; 46b Cancer del estomago y duodeno; 46c Cancer del recto; 46d Cancer del higado y vias biliares; 46e Cancer del pancreas; 46f Cancer del peritoneo; 46g Cancer digestivo otros; 47 Cancer del aparato respiratorio; 48 Cancer del utero; 49 Cancer otros organos genitales de la mujer; 50 Cancer de los senos; 51 Cancer organos genito-urinarios del hombre; 52 Cancer de la piel; 53 Cancer otros organos o no especificados; 55a Tumores de caracter maligno no especificado: genitales mujer; 55b Tumores de caracter maligno no especificado: otros organos | loose: malignancy not specified |

Columns adding up to the printed total for Spain: 224 of 224.

## 1939

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTAL GENERAL (all causes) | third column Total at col 17 |
| 2 violent deaths (homicide, war, executions) | 173 Homicidio por arma de fuego (1 anio y mas); 174 Homicidio por instrumento cortante o punzante; 175 Otros homicidios (1 anio y mas); 196 Heridas de guerra; 197 Ejecucion en poblacion civil por los ejercitos beligerantes; 198 Ejecucion judicial | war wounds; executions by belligerent armies; judicial execution |
| 3 suicide | 163 Suicidio por ingestion de venenos o corrosivos; 164 Suicidio por gases toxicos; 165 Suicidio por suspension o estrangulacion; 166 Suicidio por sumersion; 167 Suicidio por arma de fuego; 168 Suicidio por instrumento cortante o punzante; 169 Suicidio por arrojarse desde lugar elevado; 170 Suicidio por aplastamiento; 171 Otros suicidios |  |
| 4 accidents and other violent or accidental deaths | 172a Infanticidio inmediatamente despues del nacimiento; 172b Infanticidio otros antes del anio; 176 Ataque de animales venenosos; 177 Envenenamiento por alimentos; 178 Absorcion casual de gases toxicos; 179 Otros envenenamientos casuales agudos; 180 Consecuencias de incendio; 181 Quemadura casual excepto incendio; 182 Sofocacion mecanica casual; 183 Sumersion casual; 184 Traumatismo casual por arma de fuego excepto guerra; 185 Traumatismo casual por instrumento cortante excepto guerra; 186 Traumatismo casual por caida aplastamiento desmoronamiento; 187 Cataclismo; 188 Violencias producidas por animales; 189 Hambre o sed; 190 Frio excesivo; 191 Calor excesivo; 192 Rayo; 193 Accidentes por corrientes electricas; 194a Otros accidentes: cuerpo extrano; 194b Otros accidentes: otros; 195 Muerte violenta de naturaleza desconocida | infanticide, children under 1 year; accidental firearm; deprivation; kept in accidents; violent death, unknown nature (accident, homicide or suicide) |
| 5 sudden death | 199 Muerte repentina |  |
| 6 ill-defined or unspecified causes | 200 Causas no especificadas o mal definidas |  |
| 7 diseases of the heart | 90 Pericarditis; 91 Endocarditis aguda; 92 Endocarditis cronica y afecciones valvulares; 93a Miocarditis aguda; 93b Miocarditis cronica y degeneracion miocardica; 93c Enfermedades del miocardio no especificadas; 94 Arterias coronarias y angina de pecho; 95a Enfermedades funcionales del corazon; 95b Otras y no especificadas del corazon | loose: pericardium |
| 8 other diseases of the circulatory system | 82a Hemorragia cerebral; 82b Embolia o trombosis cerebral; 82c Hemiplejia y otras paralisis sin causa especificada; 96 Aneurisma excepto del corazon; 97 Arterioesclerosis excepto coronarias; 98a Gangrena senil; 98b Gangrena otras; 99 Otras enfermedades de las arterias; 100 Enfermedades de las venas: varices hemorroides flebitis; 102 Anomalias idiopaticas de la presion sanguinea; 103 Otras enfermedades del aparato circulatorio | loose: apoplexy-type; loose; loose: hypertension |
| 9 tuberculosis of the respiratory system | 23 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 24 Tuberculosis de meninges y sistema nervioso; 25 Tuberculosis de intestinos y peritoneo; 26 Tuberculosis de la columna vertebral; 27 Tuberculosis de huesos y articulaciones; 28 Tuberculosis de piel y tejido celular; 29 Tuberculosis del sistema linfatico; 30 Tuberculosis del aparato genito-urinario; 31 Tuberculosis de otros organos; 32a Tuberculosis diseminada aguda; 32b Tuberculosis diseminada cronica; 32c Tuberculosis diseminada no especificada |  |
| 11 typhus (exanthematic) | 3 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebre tifoidea (tifus abdominal); 2 Fiebres paratifoideas |  |
| 13 influenza | 11a Gripe con complicaciones respiratorias; 11b Gripe sin complicaciones respiratorias |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 106a Bronquitis aguda; 106b Bronquitis cronica; 106c Bronquitis no especificada; 107 Bronconeumonia (incl. bronquitis capilar); 108 Neumonia lobular; 109 Neumonia no especificada |  |
| 15 diarrhoea and enteritis | 119 Diarrea y enteritis (menores de dos anios); 120a Diarrea enteritis (dos y mas anios); 120b Ulceracion intestinal (dos y mas anios) | loose: part of rubric 120 diarrhoea-enteritis-ulceration |
| 16 nutritional deficiencies and avitaminoses | 60a Escorbuto infantil (Barlow); 60b Escorbuto; 61 Beriberi; 62 Pelagra; 63 Raquitismo; 64 Osteomalacia | loose: deficiency-related |
| 17 senility | 162a Senilidad con demencia senil; 162b Senilidad sin demencia senil |  |
| 18 cancer and other malignant tumours | 45 Cancer cavidad bucal y faringe; 46a Cancer del esofago; 46b Cancer del estomago y duodeno; 46c Cancer del recto; 46d Cancer del higado y vias biliares; 46e Cancer del pancreas; 46f Cancer del peritoneo; 46g Cancer digestivo otros; 47 Cancer del aparato respiratorio; 48 Cancer del utero; 49 Cancer otros organos genitales de la mujer; 50 Cancer de los senos; 51 Cancer organos genito-urinarios del hombre; 52 Cancer de la piel; 53 Cancer otros organos o no especificados; 55a Tumores de caracter maligno no especificado: genitales mujer; 55b Tumores de caracter maligno no especificado: otros organos | loose: malignancy not specified |

Corrected on the image after comparing with table XXIII (2026-12-23): 5 cells of rubrics 192, 106c, mostly read one row off.

Columns adding up to the printed total for Spain: 223 of 224.

## 1940

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTAL GENERAL | col_women=2nd col; third col is Total (both sexes) |
| 2 violent deaths (homicide, war, executions) | 173 Homicidio por arma de fuego; 174 Homicidio por instrumento cortante o punzante; 175 Otros homicidios; 196 Heridas de guerra; 197 Ejecucion por ejercitos beligerantes; 198 Ejecucion judicial | war wounds |
| 3 suicide | 163 Suicidio por veneno; 164 Suicidio por gases toxicos; 165 Suicidio por suspension o estrangulacion; 166 Suicidio por sumersion; 167 Suicidio por arma de fuego; 168 Suicidio por instrumento cortante; 169 Suicidio por arrojarse de lugar elevado; 170 Suicidio por aplastamiento; 171 Otros suicidios |  |
| 4 accidents and other violent or accidental deaths | 172a Infanticidio inmediatamente tras nacimiento; 172b Infanticidio otros antes del ano; 176 Ataque de animales venenosos; 177 Envenenamiento por alimentos; 178 Absorcion casual de gases toxicos; 179 Otros envenenamientos casuales agudos; 180 Consecuencias de incendio; 181 Quemadura casual; 182 Sofocacion mecanica casual; 183 Sumersion casual; 184 Traumatismo casual por arma de fuego; 185 Traumatismo casual por instrumento cortante; 186 Traumatismo por caida aplastamiento desmoronamiento; 187 Cataclismo; 188 Violencias producidas por animales; 189 Hambre o sed; 190 Frio excesivo; 191 Calor excesivo; 192 Rayo; 193 Corrientes electricas; 194a Otros accidentes cuerpo extrano; 194b Otros accidentes otros; 195 Muerte violenta de naturaleza desconocida | infanticide (under 1 year); accident rubric; could also be read as inanition (group 16); violent death of unknown nature |
| 5 sudden death | 199 Muerte repentina |  |
| 6 ill-defined or unspecified causes | 200 Causas no especificadas o mal definidas |  |
| 7 diseases of the heart | 90 Pericarditis; 91 Endocarditis aguda; 92 Endocarditis cronica y afecciones valvulares; 93a Miocarditis aguda; 93b Miocarditis cronica y degeneracion miocardica; 93c Enfermedades del miocardio no especificadas; 94 Arterias coronarias y angina de pecho; 95a Enfermedades funcionales del corazon; 95b Otras y no especificadas del corazon | loose fit: heart disease |
| 8 other diseases of the circulatory system | 82a Hemorragia cerebral; 82b Embolia o trombosis cerebral; 82c Hemiplejia y otras paralisis sin causa especificada; 96 Aneurisma excepto del corazon; 97 Arterioesclerosis excepto coronarias; 98a Gangrena senil; 98b Gangrena otras; 99 Otras enfermedades de las arterias; 100 Enfermedades de las venas; 102 Anomalias idiopaticas presion sanguinea; 103 Otras enfermedades del aparato circulatorio | apoplexy-type; loose; loose fit: circulatory |
| 9 tuberculosis of the respiratory system | 23 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 24 Tuberculosis de meninges y sistema nervioso; 25 Tuberculosis intestinos y peritoneo; 26 Tuberculosis columna vertebral; 27 Tuberculosis huesos y articulaciones; 28 Tuberculosis piel y tejido celular; 29 Tuberculosis sistema linfatico; 30 Tuberculosis aparato genitourinario; 31 Tuberculosis otros organos; 32a Tuberculosis diseminada aguda; 32b Tuberculosis diseminada cronica; 32c Tuberculosis diseminada no especificada |  |
| 11 typhus (exanthematic) | 3 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebre tifoidea; 2 Fiebres paratifoideas |  |
| 13 influenza | 11a Gripe con complicaciones respiratorias; 11b Gripe sin complicaciones respiratorias |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 106a Bronquitis aguda; 106b Bronquitis cronica; 106c Bronquitis no especificada; 107 Bronconeumonia; 108 Neumonia lobular; 109 Neumonia no especificada; 114a Neumonia intersticial cronica | loose fit |
| 15 diarrhoea and enteritis | 119 Diarrea y enteritis menores de 2 anos; 120a Diarrea enteritis (2 anos y mas); 120b Ulceracion intestinal | loose fit |
| 16 nutritional deficiencies and avitaminoses | 60a Escorbuto infantil (Barlow); 60b Escorbuto; 61 Beriberi; 62 Pelagra; 63 Raquitismo; 64 Osteomalacia | loose fit: deficiency-related; analyst may drop |
| 17 senility | 162a Senilidad con demencia senil; 162b Senilidad sin demencia senil |  |
| 18 cancer and other malignant tumours | 45 Cancer cavidad bucal y faringe; 46a Cancer esofago; 46b Cancer estomago y duodeno; 46c Cancer recto; 46d Cancer higado y vias biliares; 46e Cancer pancreas; 46f Cancer peritoneo; 46g Cancer otros del tubo digestivo; 47 Cancer aparato respiratorio; 48 Cancer del utero; 49 Cancer otros organos genitales de la mujer; 50 Cancer de los senos; 51 Cancer organos genitourinarios del hombre; 52 Cancer de la piel; 53 Cancer otros organos o no especificados |  |

Corrected on the image after comparing with table XXIII (2026-12-23): 18 cells of rubrics 188, 93a, 106c, 108, mostly read one row off.

Set from the column total and from table XXIII, which both imply the value: rubric 82c, Santander women, printed 13, used 15.

Columns adding up to the printed total for Spain: 221 of 222.

## 1941

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTALES (all causes) | single V/M pair |
| 2 violent deaths (homicide, war, executions) | 41 Homicidios | no split by means |
| 3 suicide | 40 Suicidios | all means |
| 4 accidents and other violent or accidental deaths | 42 Accidentes de automoviles; 43 Otras muertes violentas o accidentales | also holds violent death of unknown nature; no infanticide rubric |
| 5 sudden death | none in this list |  |
| 6 ill-defined or unspecified causes | 44 Causas no expresas o mal definidas |  |
| 7 diseases of the heart | 24 Enfermedades del corazon |  |
| 8 other diseases of the circulatory system | 22 Lesiones intracraneanas de origen vascular; 25 Otras enfermedades del aparato circulatorio | cerebral haemorrhage/apoplexy |
| 9 tuberculosis of the respiratory system | 6 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 7 Otras tuberculosis |  |
| 11 typhus (exanthematic) | 13 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebres tifoidea y paratifoideas |  |
| 13 influenza | 10 Gripe o influenza |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 26 Bronquitis; 27 Neumonias | acute and chronic together; bronchopneumonia presumably included here |
| 15 diarrhoea and enteritis | 29 Diarrea y enteritis |  |
| 16 nutritional deficiencies and avitaminoses | 20 Avitaminosis y otras generales | loose fit: avitaminosis and other general diseases |
| 17 senility | 39 Senilidad |  |
| 18 cancer and other malignant tumours | 15 Cancer y otros tumores malignos |  |

Columns adding up to the printed total for Spain: 40 of 40.

## 1942

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTALES | column headed TOTALES (V. M. only; no third total column) |
| 2 violent deaths (homicide, war, executions) | 41 Homicidios | no separate firearm/cutting split; no war or execution rubrics in abridged list |
| 3 suicide | 40 Suicidios | single rubric all means |
| 4 accidents and other violent or accidental deaths | 42 Accidentes de automóviles; 43 Otras muertes violentas o accidentales | residual: other accidents and violent deaths of unknown nature; may include infanticide and war/execution deaths |
| 5 sudden death | none in this list |  |
| 6 ill-defined or unspecified causes | 44 Causas no expresas o mal definidas | ill-defined; no sudden-death rubric |
| 7 diseases of the heart | 24 Enfermedades del corazón |  |
| 8 other diseases of the circulatory system | 22 Lesiones intracraneanas de origen vascular; 25 Otras enfermedades del aparato circulatorio | cerebral haemorrhage/apoplexy |
| 9 tuberculosis of the respiratory system | 6 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 7 Otras tuberculosis |  |
| 11 typhus (exanthematic) | 13 Tifus exantemático |  |
| 12 typhoid and paratyphoid fever | 1 Fiebres tifoidea y paratifoideas |  |
| 13 influenza | 10 Gripe o influenza |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 26 Bronquitis; 27 Neumonías | acute and chronic together; includes bronchopneumonia presumably |
| 15 diarrhoea and enteritis | 29 Diarrea y enteritis |  |
| 16 nutritional deficiencies and avitaminoses | 20 Avitaminosis y otras enfermedades generales | loose fit: pellagra/rickets/avitaminosis plus other general diseases |
| 17 senility | 39 Senilidad |  |
| 18 cancer and other malignant tumours | 15 Cáncer y otros tumores malignos |  |

Corrected after adding up the 44 causes by province (2026-12-23): cause 6, Cáceres, men, from 202 to 292; cause 6, Palencia, men, from 190 to 100.

Columns adding up to the printed total for Spain: 40 of 40.

## 1943

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTALES (all causes) | column headed TOTALES; only V. and M. (no third Total column) |
| 2 violent deaths (homicide, war, executions) | 41 Homicidios | single homicide rubric; no war or execution rubric in abridged list |
| 3 suicide | 40 Suicidios |  |
| 4 accidents and other violent or accidental deaths | 42 Accidentes de automoviles; 43 Otras muertes violentas o accidentales | residual violent or accidental deaths (includes other accidents and violent death of unknown nature) |
| 5 sudden death | none in this list |  |
| 6 ill-defined or unspecified causes | 44 Causas no expresas o mal definidas | ill-defined or unspecified |
| 7 diseases of the heart | 24 Enfermedades del corazon |  |
| 8 other diseases of the circulatory system | 22 Lesiones intracraneanas de origen vascular; 25 Otras enfermedades del aparato circulatorio | cerebral haemorrhage and apoplexy |
| 9 tuberculosis of the respiratory system | 6 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 7 Otras tuberculosis |  |
| 11 typhus (exanthematic) | 13 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebres tifoidea y paratifoideas |  |
| 13 influenza | 10 Gripe o influenza |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 26 Bronquitis; 27 Neumonias | bronchopneumonia presumably included here |
| 15 diarrhoea and enteritis | 29 Diarrea y enteritis |  |
| 16 nutritional deficiencies and avitaminoses | 20 Avitaminosis y otras generales | avitaminosis and other general diseases; loose fit for nutritional deficiencies |
| 17 senility | 39 Senilidad |  |
| 18 cancer and other malignant tumours | 15 Cancer y otros tumores malignos |  |

Columns adding up to the printed total for Spain: 40 of 40.

## 1944

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTALES (all causes) | single V/M pair |
| 2 violent deaths (homicide, war, executions) | 41 Homicidios | no split by means |
| 3 suicide | 40 Suicidios | all means |
| 4 accidents and other violent or accidental deaths | 42 Accidentes de automoviles; 43 Otras muertes violentas o accidentales | also holds violent death of unknown nature; no infanticide rubric |
| 5 sudden death | none in this list |  |
| 6 ill-defined or unspecified causes | 44 Causas no expresas o mal definidas |  |
| 7 diseases of the heart | 24 Enfermedades del corazon |  |
| 8 other diseases of the circulatory system | 22 Lesiones intracraneanas de origen vascular; 25 Otras enfermedades del aparato circulatorio | cerebral haemorrhage/apoplexy |
| 9 tuberculosis of the respiratory system | 6 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 7 Otras tuberculosis |  |
| 11 typhus (exanthematic) | 13 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebres tifoidea y paratifoideas |  |
| 13 influenza | 10 Gripe o influenza |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 26 Bronquitis; 27 Neumonias | acute and chronic together; bronchopneumonia presumably included here |
| 15 diarrhoea and enteritis | 29 Diarrea y enteritis |  |
| 16 nutritional deficiencies and avitaminoses | 20 Avitaminosis y otras generales | loose fit: avitaminosis and other general diseases |
| 17 senility | 39 Senilidad |  |
| 18 cancer and other malignant tumours | 15 Cancer y otros tumores malignos |  |

Columns adding up to the printed total for Spain: 40 of 40.

## 1945

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTALES (all causes) | single V/M pair |
| 2 violent deaths (homicide, war, executions) | 41 Homicidios | no split by means |
| 3 suicide | 40 Suicidios | all means |
| 4 accidents and other violent or accidental deaths | 42 Accidentes de automoviles; 43 Otras muertes violentas o accidentales | also holds violent death of unknown nature; no infanticide rubric |
| 5 sudden death | none in this list |  |
| 6 ill-defined or unspecified causes | 44 Causas no expresas o mal definidas |  |
| 7 diseases of the heart | 24 Enfermedades del corazon |  |
| 8 other diseases of the circulatory system | 22 Lesiones intracraneanas de origen vascular; 25 Otras enfermedades del aparato circulatorio | cerebral haemorrhage/apoplexy |
| 9 tuberculosis of the respiratory system | 6 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 7 Otras tuberculosis |  |
| 11 typhus (exanthematic) | 13 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebres tifoidea y paratifoideas |  |
| 13 influenza | 10 Gripe o influenza |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 26 Bronquitis; 27 Neumonias | acute and chronic together; bronchopneumonia presumably included here |
| 15 diarrhoea and enteritis | 29 Diarrea y enteritis |  |
| 16 nutritional deficiencies and avitaminoses | 20 Avitaminosis y otras generales | loose fit: avitaminosis and other general diseases |
| 17 senility | 39 Senilidad |  |
| 18 cancer and other malignant tumours | 15 Cancer y otros tumores malignos |  |

Corrected after adding up the 44 causes by province (2026-12-23): cause 44, Barcelona, men, from 334 to 339.

Columns adding up to the printed total for Spain: 39 of 40.

## 1946

| group | rubrics (as printed) | notes |
|---|---|---|
| 1 total of all causes | total TOTALES (all causes) | single V/M pair |
| 2 violent deaths (homicide, war, executions) | 41 Homicidios | no split by means |
| 3 suicide | 40 Suicidios | all means |
| 4 accidents and other violent or accidental deaths | 42 Accidentes de automoviles; 43 Otras muertes violentas o accidentales | also holds violent death of unknown nature; no infanticide rubric |
| 5 sudden death | none in this list |  |
| 6 ill-defined or unspecified causes | 44 Causas no expresas o mal definidas |  |
| 7 diseases of the heart | 24 Enfermedades del corazon |  |
| 8 other diseases of the circulatory system | 22 Lesiones intracraneanas de origen vascular; 25 Otras enfermedades del aparato circulatorio | cerebral haemorrhage/apoplexy |
| 9 tuberculosis of the respiratory system | 6 Tuberculosis del aparato respiratorio |  |
| 10 other tuberculosis | 7 Otras tuberculosis |  |
| 11 typhus (exanthematic) | 13 Tifus exantematico |  |
| 12 typhoid and paratyphoid fever | 1 Fiebres tifoidea y paratifoideas |  |
| 13 influenza | 10 Gripe o influenza |  |
| 14 pneumonia, bronchopneumonia and bronchitis | 26 Bronquitis; 27 Neumonias | acute and chronic together; bronchopneumonia presumably included here |
| 15 diarrhoea and enteritis | 29 Diarrea y enteritis |  |
| 16 nutritional deficiencies and avitaminoses | 20 Avitaminosis y otras generales | loose fit: avitaminosis and other general diseases |
| 17 senility | 39 Senilidad |  |
| 18 cancer and other malignant tumours | 15 Cancer y otros tumores malignos |  |

Corrected after adding up the 44 causes by province (2026-12-23): cause 40, Álava, women, from 2 to 0; cause 40, Valladolid, women, from 3 to 5.

Columns adding up to the printed total for Spain: 40 of 40.

