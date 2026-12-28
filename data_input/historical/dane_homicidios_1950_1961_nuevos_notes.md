# Homicidios: nacional 1950, Valle del Cauca 1959 y Tolima 1961

`dane_homicidios_1950_1961_nuevos.csv`: defunciones registradas por homicidio. **Solo la de 1950 está impresa; las otras dos son
deducciones por diferencia.** Comprobado por `code/121_dane_homicides_1925_1961_check.R`.

| Dato | Total | Hombres | Mujeres | Cómo se obtuvo |
|---|---|---|---|---|
| Colombia 1950 | 3.227 | sin dato | sin dato | impreso en `LD_70104_1951_1952_EJ_2`, p. 67 (cuadro 43) |
| Valle del Cauca 1959 | 995 | 915 | 80 | deducido; corrige el 52 de la serie v02 |
| Tolima 1961 | 420 | 377 | 43 | deducido; la serie v02 no tiene dato |

## Colombia 1950

Las 44 causas suman el total impreso, 160.378 (`_support/nacional_1950_causas.csv`). La OMS empieza en 1953: no hay solape.
Es nacional; no se encontró el cuadro por departamento. El PDF `LD_70104_1950_EJ_2` trae cuadros de 1938 y 1939, no de 1950.

## Valle del Cauca 1959: error de imprenta

En `LD_70104_1959_EJ_2`, p. 109, la columna del Valle está corrida una fila hacia abajo desde la causa 126 o 127: las causas mal
definidas (981 y 816) aparecen como accidentes de vehículos. Los 37 hombres y 15 mujeres de la fila «homicidio» son los
suicidios, y el homicidio no se imprimió. Dos cuentas independientes dan la misma cifra para cada sexo:

- total impreso de la columna (10.464 y 8.684) menos la suma de sus causas (9.549 y 8.604) = 915 y 80;
- homicidios nacionales (5.044 y 469, p. 85, iguales a los de la OMS) menos los demás departamentos = 915 y 80.

La columna impresa está en `_support/valle_1959_columna_impresa.csv`. **No usar sus causas 126 a 149 sin moverlas una fila.**

## Tolima 1961: falta una página

Al PDF `LD_70104_1961_EJ_3` le falta la p. 109 impresa (la 125 del PDF es la 108 y la 126 es la 110), la de las causas violentas
del Tolima. La cifra es el total nacional de la OMS (4.731 y 530) menos los demás departamentos de la serie v02. No tiene una
segunda comprobación: si apareciera otro ejemplar del anuario, conviene leerla ahí.
