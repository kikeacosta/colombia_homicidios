# Homicidios en Bogotá, 1925-1961

`dane_bogota_homicidios_1925_1961.csv`: **defunciones registradas** por homicidio en la ciudad de Bogotá, un año por fila.
Comprobado por `code/121_dane_homicides_1925_1961_check.R`.

## Fuente

Anuarios municipales de Bogotá, en `D:/data/colombia/dane_pdfs/anuarios/departamentales`. Todo se leyó en la imagen de la
página, no en el OCR.

| Dato | PDF y páginas |
|---|---|
| 1925-1952, por tipo (165 infanticidio, 166 arma de fuego, 167 cortante, 168 otros) y total de defunciones | `LD_70123_1952` pp. 80-81 |
| 1953-1961 (AE-149) y total de defunciones | `LD_70123_1961_EJ_2` pp. 81-82 |
| `ed1953` a `ed1961`: la misma serie en otras ediciones | `LD_70123_1953_EJ_2` p. 73 (solo 1926-1935); `1954_EJ_2` pp. 77-78; `1955_EJ_2` pp. 71-72; `1956_EJ_2` pp. 64-65; `1957_EJ_2` pp. 76-77; `1961_EJ_2` pp. 81-82 |
| Hombres y mujeres, 1952-1961 | cuadros anuales de toda edad: 1952 pp. 70-71; 1953 pp. 63-64; 1954 pp. 67-68; 1955 pp. 61-62; 1956 pp. 54-55; 1957 pp. 66-67; 1958 pp. 65-66; 1959 pp. 70-71; 1960 pp. 72-73; 1961 pp. 75-76 |

`c184` y `c185` son accidentes por arma de fuego y por instrumento cortante: no son homicidios. Están para juzgar la
clasificación. La `c185` solo se transcribió hasta 1934.

## Comprobaciones

- 1925-1952: las causas 165 a 168 suman el homicidio de las ediciones posteriores.
- 1926-1957: la cifra es la misma en todas las ediciones leídas. La de 1925 solo está en la de 1952.
- 1952-1961: hombres + mujeres = total, y la fila de homicidio por edad suma el total de cada sexo.
- 1952: el texto del anuario (p. 6) da también 126.
- 1940-1961: Bogotá nunca supera a Cundinamarca, que la incluye.

## Correcciones

Ninguna.

## Límites

- **No usar 1926-1933** (`not_usable_misclassified`): hay entre 1 y 17 homicidios al año, y en 1927-1931 son todos
  infanticidios. A la vez, los «accidentes» con arma de fuego y cortante suman entre 29 y 88; en 1934 los homicidios saltan a 90.
  Lo más probable es que los homicidios se contaran como accidentes.
- **1948** (`343_firearm_accidents`): 76 homicidios, pero 343 muertes por «accidente» con arma de fuego, frente a 25 en 1947 y 2
  en 1949. Es probable que sean los muertos del 9 de abril. Los 76 subestiman la violencia de ese año.
- **No sumar a Cundinamarca.** En la serie `department_homicides_clean_v02`, Cundinamarca incluye Bogotá en 1940-1961: hay que
  restarla. Solo 1936, 1938 y 1939 están ya separados.
- Las cifras de 1936 y 1938 (54 y 58) difieren de las de la serie v02 (53 y 54): son dos recuentos distintos. El total de
  defunciones de la ciudad también difiere del de DANE (en 1957, 10.863 frente a 11.447).
- No se sumó la columna completa de causas contra el total de defunciones.
