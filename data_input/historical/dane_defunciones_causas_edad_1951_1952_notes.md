# Defunciones por causa, sexo y edad, Colombia, 1951 y 1952

`dane_defunciones_causas_edad_1951_1952.csv`: defunciones registradas, total nacional, por las 44 causas de la nomenclatura
internacional abreviada, sexo y 20 grupos de edad más la edad no especificada. Una fila por celda; no trae filas de total.
`defunciones` es la cifra que se debe usar e `impreso` la del anuario: solo difieren en las dos erratas corregidas.
Lo escribe y comprueba `code/122_dane_causes_age_1951_1952.R`.

`_support/cuadro50_1951_impreso.csv` y `cuadro51_1952_impreso.csv`: los cuadros completos como están impresos, con la fila y las
columnas de totales y las muertes con y sin certificado médico (`h_` hombres, `m_` mujeres, `ne` edad no especificada).

## Fuente

*Anuario General de Estadística 1951-1952*, `LD_70104_1951_1952_EJ_2` (`D:/data/colombia/dane_pdfs/anuarios/nacionales`):

| Año | Cuadro | Páginas del PDF | Páginas impresas |
|---|---|---|---|
| 1951 | 50 | 78-83 | 66-71 |
| 1952 | 51 | 84-89 | 72-77 |

Leído en la imagen, no en el OCR. Un guion en el impreso es cero.

## Comprobaciones

- Las 44 causas suman el total impreso en cada una de las 42 columnas de edad y sexo de cada año, y las edades suman el total de
  hombres y de mujeres de cada causa, salvo las diferencias de una muerte que se listan abajo.
- Los totales de las 44 causas son los del cuadro 45 (p. 67 del PDF), copiado aparte: 165.169 muertes en 1951 y 153.738 en 1952.
- Suicidios, homicidios, accidentes automovilísticos y otras violentas, por sexo: iguales a la suma de los departamentos
  (cuadros 48 y 49, `dane_causas_violentas_dept_1951_1964.csv`), que es otra transcripción.
- No hay hombres con causas maternas ni senilidad antes de los 65 años.

## Correcciones

La fila y la columna indican el mismo valor, distinto del impreso:

| Año | Causa | Sexo y edad | Impreso | Usado |
|---|---|---|---|---|
| 1951 | 21, meningitis simple | hombres, menores de 1 año | 513 | 518 |
| 1952 | 27, neumonías y bronconeumonías | hombres, 80-84 | 190 | 90 |

Otras lecturas y erratas (los archivos de `_support` ya llevan el 24 y el 1852):

- 1952, cáncer (15), hombres de 25-29: la segunda cifra está dañada; es 24 por la fila y la columna.
- 1951, total de mujeres de 40-44: impreso «1.52», corregido a mano en el ejemplar como 1852, que es lo que suman las causas.
- 1952, total sin certificado médico: impreso 87.688; las causas suman 87.668, que es lo que cuadra con 153.738.
- 1951, p. 82: la causa 3 está rotulada «Paludismo»; es escarlatina. En la p. 80 los números de las causas 39 a 44 están
  desplazados respecto a los rótulos; se siguió el orden de las filas, que cuadra con los totales.

## Límites

- **Diferencias de una muerte.** Se revisaron en la imagen y se conservan las celdas impresas, porque los totales no
  señalan una sola celda. Suma de las celdas menos total impreso:
  - 1951, hombres: 25-29 (+1), 35-39 (-1), 40-44 (-1), edad no especificada (+1), otras violentas (+1: 3.336 y no 3.335) y mal
    definidas (-1: 21.960 y no 21.961). El total de hombres cuadra.
  - 1952, mujeres: menores de 1 año (+1), 20-24 (+1), tos ferina (+1) y otras del aparato digestivo (+1). Las celdas suman
    73.681 mujeres y no 73.679, y 153.740 muertes en total.
- **Mujeres de 1952, celdas sospechosas.** Las sumas cuadran, así que se dejan, pero parecen errores de tabulación del anuario:
  edad no especificada en paludismo (295; hombres, 12), bronquitis (133; 13) y neumonías (489; 24), y 70-74 años en
  paludismo (175; 46) y bronquitis (89; 14). Por ellas hay 1.257 mujeres sin edad y solo 480 hombres. No afectan a las causas 39 a 44.
- Las mal definidas son la senilidad (39) y las no especificadas (44): 28 % de las muertes en 1951 y 26 % en 1952. Un homicidio sin
  causa declarada puede estar en la 44.
- Son muertes registradas, sin corregir el subregistro. En 1952 los datos departamentales de Córdoba son solo del segundo semestre
  (nota del cuadro 49).
- Homicidios sin edad: 32 en 1951 y 68 en 1952.
- Los cuadros 48 y 49 (pp. 70-77, por departamento y sexo) no se copiaron aquí; sus causas violentas están en
  `dane_causas_violentas_dept_1951_1964.csv`.
