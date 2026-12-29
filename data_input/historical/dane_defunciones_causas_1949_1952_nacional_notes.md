# Defunciones por causa, Colombia, 1949-1952

`dane_defunciones_causas_1949_1952_nacional.csv`: defunciones registradas, total nacional, 44 causas de la nomenclatura
internacional abreviada. Sin sexo ni edad.

## Fuente

*Anuario General de Estadística 1951-1952*, cuadro 45, p. 55 impresa: `LD_70104_1951_1952_EJ_2`, p. 67 del PDF
(`D:/data/colombia/dane_pdfs/anuarios/nacionales`). Leído en la imagen, no en el OCR. El cuadro trae también 1938, que no se copió.

## Comprobaciones

- 1950, 1951 y 1952: las 44 causas suman el total impreso, que es el mismo de la serie nacional de defunciones.
- 1950: las 44 cifras son las de `dane_homicidios_1950_1961_support/nacional_1950_causas.csv`, transcritas antes por separado.
- Homicidios (causa 41) de 1949, 1951 y 1952: 3.285, 3.608 y 4.670, iguales a la suma de los departamentos en la serie v02.

El script `code/40_deaths_three_components.R` repite estas comprobaciones de 1950-1952 y se detiene si algo no cuadra.

## Correcciones

Ninguna.

## Límites

- **1949:** las causas suman 154.641 y el total impreso es 154.662, 21 más. Se revisaron las 44 cifras en la imagen y se
  conservan como están impresas.
- Las mal definidas son la senilidad (39) y las no especificadas (44): equivalen a A136 y A137 de la CIE-7.
- El mismo anuario trae las causas por sexo y edad de 1951 (cuadro 50, desde la p. 78 del PDF) y de 1952 (cuadro 51, desde la p. 84),
  y por departamento y sexo (cuadros 48 y 49, pp. 70-77). No están transcritos aquí.
