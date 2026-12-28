# Pendientes del proyecto

Estado al 24 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Medir en España R (cuánto más mató el hambre a los hombres jóvenes) en 1939–40 con la tabla XXIII**, que ya está transcrita (script 102). Es el primer punto de la sección 8 del informe.
2. **Cruzar las muertes en prisión por provincia (1933–50) con el exceso de hombres.** El informe solo usa el total nacional.
3. **Explicar la diferencia con Salas en la inscripción tardía.** De Salas se deducen ~108.200 muertes de la guerra inscritas después de 1939; en el registro hay entre 42.600 y 72.400 (script 113, sección 4.4 del informe). Hace falta el libro. Si 1951 y 1952 son un hueco de los datos, faltan además unas 700.
4. **Volver a correr `code/60_build_mortality_database.R`.** El 24 de diciembre se corrigieron las muertes de Caquetá de 1961 (2.272 → 1.025) y 1962 (2.560 → 1.198) en la serie departamental `v06` y en su variante `_split`. Solo cambia `mortalidad_colombia_fuentes.csv.gz`, que todavía trae las cifras viejas como no elegidas. La base principal y los scripts 53 y 65 usan para esos años la fila de intendencias y comisarías, que no tenía el error.

## Datos

1. **España 1951 y 1952 (límite, sin explicación).** Las muertes de guerra casi desaparecen en esos dos años. La búsqueda del 24 de diciembre en los volúmenes del INE y en las normas del Registro Civil no encontró la causa; está en las notas del script 111. Tampoco pasaron en bloque a una causa no violenta. Queda por mirar: el BOE de 1950–53 y Salas (1977).
2. **Transcribir los homicidios de los anuarios departamentales de Colombia, 1966–1978.** Son defunciones registradas por causa, el único contraste departamental para el modelo de homicidios en esos años. Los PDF están en `D:/data/colombia/dane_pdfs/anuarios/departamentales`. Sumar las causas 148 (homicidio e intervención legal) y 149 (intención ignorada), como hace el modelo:

   | Unidad | Años | 148 + 149 | Archivo y página del PDF |
   |---|---|---|---|
   | Bogotá | 1966–1971 | 327, 334, 402, 484, 595, 663 (la 149 solo existe desde 1968) | `LR_70123_1970_1971_EJ_2`, p. 41 |
   | Santander | 1974, 1975 | 482, 463 | `LD_70110_1974_1975_EJ_3`, pp. 50 y 53 |
   | Norte de Santander | 1974, 1975 | 301, 241 | `LD_70117_1974_1975_EJ_3`, pp. 32 y 35 |
   | Risaralda | 1972 | 149 | `LD_70119_1972`, p. 35 |
   | Valle | 1977 | 551, solo la 148 | `LD_70129_1979_EJ_3`, p. 43 |

   - Las cifras se leyeron en la imagen de la página, pero falta comprobar las filas y columnas contra los totales impresos.
   - En el modelo, Bogotá está dentro de Cundinamarca y Risaralda dentro de Caldas: no se comparan directamente.
   - Caldas 1973 solo da el grupo «accidentes, violencias e intoxicaciones», que no separa los homicidios.
   - Al terminar, ajustar `inventario_datos_mortalidad.md`, que todavía da a la Policía como única fuente departamental de 1966–1978, y los rótulos de las figuras de los scripts 65 y 68.

## DANE (repositorio `dane_biblioteca`)

Estado al 28 de diciembre de 2026. Los índices de todos los PDF descargados están catalogados.

1. **Descargar los PDF que faltan (unos 170).** El servidor de la biblioteca del DANE corta la conexión desde los scripts. El boletín 183 se pudo bajar a mano desde el navegador.
2. **Muertes violentas de 1943-1945 (`col_gap_analysis_1920_1985_department_homicides_clean_v02.csv`).** Los anuarios de 1943 y 1944 confirman que no son homicidios solos (es el capítulo XVII completo). Además, 1944 incluye 2.855 menores de un mes, sobre todo en Caldas (940), Nariño (472) y Valle (349), que parecen mal clasificados; sin ellos el total baja de 7.478 a 4.623 (4.564 en 1943). Decidir si se corrige la serie. Ver `dane_defunciones_1943_1944_support/implausible_values.csv`.
3. **Reparto por sexo de `department_deaths_clean_v06`.** No coincide con la suma de los cuadros por causa en Atlántico 1943 (38 muertes), Nariño 1943, Tolima 1944 y Valle 1944 (10 cada uno); los totales sí coinciden salvo diferencias mínimas. Revisar cuál se corrige.
4. **Incorporar las defunciones por edad de 1915-1931 y 1940-1944** a `code/60_build_mortality_database.R` (sesión de modelamiento). En 1923-1931 hay que excluir los departamentos con `data_flag` `repeated_from_…`.
5. **Series departamentales de 1915-1931.** Decidir si se cambian con lo que muestran los anuarios:
   - `department_homicides_clean_v02`: faltan 1915 (34 homicidios en cuatro departamentos), Nariño 1927 (12) y las mujeres de Magdalena 1924 y Nariño 1929, que son cero. Las cifras están en `dane_muertes_violentas_1915_1930_departamento_sexo.csv`.
   - `department_deaths_clean_v06`: Bolívar 1931 tiene 5.000 muertes, probable estimación. El anuario de ese año da 3.545, pero es una copia exacta de 1930, así que no sirve para corregirla.
