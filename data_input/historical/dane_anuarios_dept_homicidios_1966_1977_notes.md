# Homicidios en los anuarios departamentales del DANE, 1966-1977

`dane_anuarios_dept_homicidios_1966_1977.csv`: **defunciones registradas** por causa. `causa` 148 = homicidio e intervención
legal; 149 = lesiones en las que se ignora si fueron accidentales o intencionales; `total` = todas las causas. El modelo de
homicidios suma 148 + 149. Comprobado por `code/120_dane_dept_homicide_yearbooks_check.R`.

## Fuente

PDF en `D:/data/colombia/dane_pdfs/anuarios/departamentales`; `archivo` y `pagina_pdf` dan el PDF y la página de cada fila.
Todo se leyó en la imagen de la página, no en el OCR.

| Unidad y años | PDF y páginas | Qué imprime |
|---|---|---|
| Bogotá 1966-1967 | `LD_70123_1966_EJ_2` pp. 68-69; `LD_70123_1967_EJ_3` pp. 52-53 | sexo y edad (lista A, VII revisión: AE-149 = homicidio) |
| Bogotá 1968 | `LR_70123_1970_1971_EJ_2` p. 41 (cuadro 1961-1971); menores de un año, `LD_70123_1968_1969_EJ_4` p. 38 | total; sexo solo de menores de un año |
| Bogotá 1969 | `LD_70123_1968_1969_EJ_4` p. 53 | sexo, menores y mayores de un año, certificación |
| Bogotá 1970-1971 | `LR_70123_1970_1971_EJ_2` pp. 29 y 37 | igual que 1969 |
| Risaralda 1972 | `LD_70119_1972` p. 35 | edad y zona (AE-148 homicidio, AE-149 intención ignorada) |
| Santander 1974-1975 | `LD_70110_1974_1975_EJ_3` pp. 50 y 53 | sexo, menores y mayores de un año, certificación |
| Norte de Santander 1974-1975 | `LD_70117_1974_1975_EJ_3` pp. 32 y 35 | igual |
| Valle 1977 | `LD_70129_1979_EJ_3` p. 43 (diez principales causas; fuente: Servicio Seccional de Salud) | solo el total de la 148 |

`menor1_*` y `mayor1_*`: menores de un año y de un año o más; `cert` / `sincert`: con y sin certificación médica.
`hombres` y `mujeres` están impresos en 1966-1967; en los demás años son la **suma** de las celdas de certificación.
En 1966-1967 `menor1_total` sale del cuadro por edad. En Bogotá 1968 `menor1_total` es H + M del cuadro de menores de un año.

## Comprobaciones

- Cada fila: menores + mayores = total; celdas de sexo y certificación = subtotales; H + M = total; urbana + rural = total.
- Bogotá 1966-1967 y Risaralda 1972: la suma por edad (`dane_anuarios_dept_homicidios_edad_1966_1972.csv`) da el total.
- Bogotá 1966, 1967, 1969, 1970 y 1971: el anuario del año y el cuadro 1961-1971 del anuario 1970-1971 dan la misma cifra
  (`total_otra_edicion`).
- Valle 1977: las diez filas impresas suman los 16.322 del total (la comprobación de la columna está en el script).
- Las filas `total` comprueban que cada columna del total de todas las causas cuadra en horizontal.

### Columnas de todas las causas

Cada causa impresa, sumada contra la fila TOTAL (los valores están en el script). Las filas 148 y 149 no se cambiaron.

| Columna | Suma | TOTAL impreso |
|---|---|---|
| Bogotá 1966-1971, `LR_70123_1970_1971_EJ_2` pp. 39-41 (147 causas) | 14.271, 14.178, 14.215, 14.582, 15.895, 14.430 | igual |
| Santander 1974 y 1975 | 9.968 y 9.427 | igual |
| Norte de Santander 1974 | 5.722 | 5.672 (+50) |
| Norte de Santander 1975 | 5.267 | 5.273 (-6) |
| Risaralda 1972, rural (150 causas, pp. 30-35) | 1.124 | igual |
| Risaralda 1972, urbana | 3.181 | 3.183 (-2) |

- **Norte de Santander** no cuadra en el propio anuario: todas las filas cumplen total = menores de un año + un año y más.
  En 1974 falla la columna de menores de un año (suma 1.447; imprime 1.397) y la de un año y más cuadra. En 1975 cuadra
  la de menores y falla la de un año y más (3.995; imprime 4.001).
- **Risaralda urbana:** la diferencia de 2 queda sin explicar y no se corrigió nada para cerrarla. En la causa A-92 la
  tercera cifra del total es ilegible; se tomó 149, la suma de sus edades. Tres filas no cuadran en horizontal tal como
  están impresas (A-21, A-50 y A-63).

## Comparación con las cifras leídas antes

Las doce cifras de `documents/pendientes.md` (148 + 149) coinciden: Bogotá 327, 334, 402, 484, 595, 663 (1966-1971);
Santander 482 y 463; Norte de Santander 301 y 241; Risaralda 149; Valle 551. No hubo correcciones.

## Límites

- De las columnas de todas las causas solo se sumó la del total (en Risaralda, total urbano y total rural), no cada columna
  por sexo, certificación o edad. La excepción es Norte de Santander (ver abajo).
- Bogotá 1968: ningún anuario consultado da el sexo de todas las edades. El cuadro 1960-1969 del anuario 1968-1969 imprime
  un guion en 1968 para los homicidios; las cifras 212 y 190 salen solo del anuario 1970-1971.
- La 149 no existe antes de 1968 (VII revisión).
- Valle 1977 no publica la 149 (no está entre las diez principales): 551 no es comparable con las sumas 148 + 149.
- En el modelo, Bogotá está dentro de Cundinamarca y Risaralda dentro de Caldas.
- Entre 1966 y 1968 cambia la clasificación (VII a VIII revisión) y aparece la 149: en Bogotá la 148 pasa de 334 (1967) a
  212 (1968) y la 149 suma 190.
