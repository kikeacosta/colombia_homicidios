# Personas sumariadas por homicidio, por departamento, 1940-1958. NO SON MUERTES

`dane_justicia_homicidios_1940_1958_sumarios_no_son_muertes.csv`: personas a las que se abrió sumario por homicidio.
Comprobado por `code/126_dane_homicide_suspects_1940_1958_check.R`.

## Fuente

PDF en `D:/data/colombia/dane_pdfs/boletines`, leídos en la imagen de la página.

| Dato | PDF y página |
|---|---|
| Homicidio, 1940-1958, 17 secciones y total | `BOL_112_1960-60`, p. 6 |
| Homicidio y asesinato juntos, solo 1950 | `BOL_88_1958-56`, p. 3 (trae 1948-1957; el resto no se copió, la imagen es peor) |

## Comprobaciones

- Las secciones suman el total impreso en los 19 años y en la columna de 1950 del boletín 88.
- Los totales de 1949-1955 y las 17 secciones de 1955 son los del *Anuario General 1955*, cuadro 137 (`LD_70104_1955_EJ_2`, p. 196).
- 1951 y 1952: iguales en Antioquia, Atlántico, Bolívar, Boyacá y Caldas al *Anuario 1951-1952*, cuadro 278 (`LD_70104_1951_1952_EJ_2`, p. 417).
- 1950: el boletín 88 da 6.224, que son los 5.756 homicidios más los 468 asesinatos del anuario de 1955. Ninguna sección queda por debajo.

## Correcciones

Ninguna.

## Límites

- **Cuenta personas, no víctimas**, y depende de la actividad de los juzgados. En el país hay entre 1,3 y 2,6 sumariados por
  homicidio registrado: 2,6 en 1946-1947 y 1,3 en 1952 y 1957.
- **No incluye los asesinatos**, que son otro delito en el cuadro (468 en 1950).
- Córdoba aparece desde 1952 (antes, en Bolívar) y Chocó desde 1948 (antes no figura aparte).
- 1949: las intendencias y comisarías están repartidas entre los departamentos (nota del cuadro).
- Cundinamarca incluye Bogotá.
- **No sustituye a los homicidios de 1950.** En ocho años con los dos datos, repartir el total nacional con los sumariados
  da un error mediano de 17 %, casi igual que hacerlo con los años vecinos (18 %), y el error cuadrático es algo mayor.

## Qué se buscó para 1950 y no se encontró (29 de diciembre de 2026)

- **`LD_70104_1950_EJ_2` no es el anuario de 1950:** es otro ejemplar del de 1939, mal rotulado en la biblioteca del DANE.
- El anuario de 1950 sí se preparó: el boletín 18 de 1952 (`BOL_18_1952-44`, p. 3) dice que sus originales estaban ya en la
  Imprenta Nacional. No se ha podido confirmar si se publicó.
- El *Anuario 1951-1952* da para 1950 las defunciones por departamento (cuadro 38, p. 61 del PDF) y las causas solo del país
  (cuadro 45, p. 67).
- Los textos (OCR) de los anuarios de 1949 y 1951-1959 y de los boletines descargados no tienen homicidios de 1950 por
  departamento. El OCR es imperfecto. El PDF de 1956 (`LD_70104_1956_EJ_2`) está dañado: una página web pisó sus primeros 2 KB. Se
  buscó en una copia temporal reparada, con 516 de sus 519 páginas; el original no se tocó.
- Sin revisar, porque no están descargados: boletines 1 a 17 (1951-1952) y *Anales de Economía y Estadística* 61 a 76 (1950-1952).
- **Tolima 1961:** el catálogo del DANE solo tiene un ejemplar del anuario de 1961, el que no trae la p. 109.
