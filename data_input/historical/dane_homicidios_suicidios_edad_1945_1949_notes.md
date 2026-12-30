# Suicidios y homicidios por sexo y edad, Colombia, 1945-1949

`dane_homicidios_suicidios_edad_1945_1949.csv`: defunciones registradas, total nacional, por suicidio (causas 163 y 164) y
homicidio (165 a 168) de la nomenclatura internacional detallada, sexo y 17 grupos de edad más la edad no especificada. Una fila
por celda, sin filas de total. `defunciones` es la cifra que se debe usar e `impreso` la del anuario.
Lo escribe y comprueba `code/128_dane_homicide_suicide_age_1945_1949.R`.

Son solo las causas 163-168: no incluyen accidentes ni las demás muertes violentas (169-198).

`_support/filas_impresas.csv`: las filas como están impresas, con los totales de cada una (`con_certificado`,
`sin_certificado`, `total` en 1948 y 1949, `resumen_h` y `resumen_m` en 1948).

Grupos de edad: menos de 1 mes, 1 a 11 meses (en el impreso, «menores de 1 año», que no incluye a los menores de 1 mes), 1,
2-4, 5-9, quinquenales hasta 45-49, decenales 50-59, 60-69 y 70-79, 80 y más, y no especificada. No son los de 1951-1952
(`dane_defunciones_causas_edad_1951_1952.csv`), que son quinquenales hasta 85 y más.

## Fuente

Cuadro «Defunciones, por causas, sexo, edad y asistencia médica» de los *Anuarios Generales de Estadística*
(`D:/data/colombia/dane_pdfs/anuarios/nacionales/LD_70104_<año>_EJ_2.PDF`). Leído en la imagen, no en el OCR. Un guion es cero.

| Año | Cuadro | Páginas del PDF | Páginas impresas | Totales por sexo del resumen |
|---|---|---|---|---|
| 1945 | 34 | 99-102 | 84-87 | no hay |
| 1946 | 39 | 107-108 | 90-91 | cuadro 36 (p. 74 del PDF) |
| 1947 | 38 | 94-95 | 86-87 | cuadro 35 (p. 61) |
| 1948 | 38 | 95-96 | 86-87 | cuadro 35 (p. 62) |
| 1949 | 38 | 99-100 | 90-91 | cuadro 36 (p. 66) |

El total de cada causa (suicidios y homicidios) se comprobó con el resumen de 44 causas: cuadro 32 de los anuarios de 1947
(p. 56 del PDF, da 1945-1947) y 1948 (p. 57), y cuadro 33 de 1949 (p. 61).

## Cifras

| Año | Suicidios | Homicidios |
|---|---|---|
| 1945 | 256 | 1.290 |
| 1946 | 234 | 1.184 |
| 1947 | 202 (impreso 203) | 1.212 (impreso 1.214) |
| 1948 | 315 | 1.715 |
| 1949 | 172 | 3.285 |

1949 coincide con `dane_defunciones_causas_1949_1952_nacional.csv`, tomado de otro anuario.

## Comprobaciones

- Cada fila contra su total impreso, salvo las dos diferencias de 1947 que se listan abajo.
- Suicidios y homicidios de cada año contra el resumen de 44 causas, y por sexo de 1946 a 1949. Todo cuadra salvo 1947.
- En 1948, cada fila también contra su resumen impreso por sexo.
- El infanticidio (165) solo tiene menores de 1 año, y las otras causas de homicidio ninguno.

## Correcciones

| Año | Causa | Celda | Impreso | Usado | Por qué |
|---|---|---|---|---|---|
| 1947 | 168 | hombres, edad no especificada | en blanco | 3 | la fila (98 + 212 = 310) y los totales por sexo señalan 3 hombres |
| 1948 | 163bc | hombre o mujer, 35-39 | 1 en la columna de mujeres | 1 en hombres | el resumen de la fila y los totales de suicidios por sexo dicen que es un hombre |

## Límites

- **1947, causa 166 (armas de fuego).** Las celdas suman 438 y el total impreso es 440; el resumen por sexo también espera dos
  hombres más. No se sabe en qué celda, así que se dejan las celdas impresas.
- **1947, causa 163ad (otros venenos).** Las celdas suman 10 (con 3 + sin certificado 3 = 6). El resumen de suicidios (203;
  177 hombres) pide un hombre más que la suma de las celdas (202). Se dejan las celdas impresas.
- **1948, causa 164b (suicidio por sumersión).** 111 muertes, 49 de ellas de 10 a 14 años (22 hombres y 27 mujeres). Cuadra con la
  fila y con los totales, pero es inverosímil: parecen ahogamientos accidentales mal clasificados. Infla los suicidios de 1948.
- Las sumas por fila y por sexo no detectan una cifra puesta en otro grupo de edad del mismo sexo y la misma causa: la edad se
  comprobó solo mirando la imagen.
- En 1948 y 1949 hay una fila «a) Suicidio por substancias tóxicas o corrosivas» (163a) con cifras propias o en blanco, además de
  las cuatro siguientes (aa-ad). Se conserva como `163a`; no es un subtotal.
- Son muertes registradas, sin corregir el subregistro. En los resúmenes de 44 causas, las mal definidas pasan de 34.000 cada año.
