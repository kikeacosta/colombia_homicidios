# Pendientes del proyecto

Estado al 24 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Revisar la sección 4.4 del informe de España (inscripción tardía).** Supone entre 29.500 y 100.500 muertes de la guerra inscritas como violentas después de 1946. Los datos nuevos:

   | Inscritas como guerra | Muertes | Fuente |
   |---|---|---|
   | 1940 | 7.700 | ya en el informe |
   | 1941–46 | 27.307, más 7.332 ejecuciones | script 104 (prisiones y guerra) |
   | 1947–50 | 5.262, más 336 ejecuciones | script 105 |
   | 1951–61 | 2.299 (13 en 1951 y 13 en 1952; casi todas en 1953–59) | scripts 111 y 112 |

   - Después de 1946 salen unas 7.600 inscritas como guerra. Es un mínimo: no incluye las inscritas con otra causa.
   - El mínimo de L(1940–46), que en el informe es de 7.700, sube a unas 35.000 solo con las de guerra.
   - La diferencia con las ~108.200 que se deducen de Salas queda sin explicar.
   - Desde 1953 la edad inscrita parece la edad al morir, lo que ayuda a separar por edad las muertes tardías.
2. **Corregir la explicación de Lugo en la sección 5.1.** El informe dice que estamos por encima de Salas en Lugo probablemente por las ejecuciones de la zona republicana. Lugo estuvo en la zona nacional desde el comienzo de la guerra.
3. **Actualizar lo que el informe de España da por no transcrito.** Las secciones 2 y 8 piden la tabla XXIII (provincia, sexo, edad y causa) y otras tablas que ya están en `data_input/reference/`: ver los scripts 100 a 112. Con la tabla XXIII se puede precisar R en 1939–40, el primer punto de la sección 8.
4. **Regenerar el HTML del informe de España con la figura de disponibilidad nueva** (`94b`). Desde el 24 de diciembre llega a 1979, con las causas violentas de 1951–1979 y las series descargadas del INE y de la HMD. El informe la incrusta en la sección 2.
5. **Volver a correr `code/60_build_mortality_database.R`.** El 24 de diciembre se corrigieron las muertes de Caquetá de 1961 (2.272 → 1.025) y 1962 (2.560 → 1.198) en la serie departamental `v06` y en su variante `_split`. Solo cambia `mortalidad_colombia_fuentes.csv.gz`, que todavía trae las cifras viejas como no elegidas. La base principal y los scripts 53 y 65 usan para esos años la fila de intendencias y comisarías, que no tenía el error.

## Datos

1. **España 1951 y 1952 (límite, sin explicación).** Las muertes de guerra casi desaparecen en esos dos años. La búsqueda del 24 de diciembre en los volúmenes del INE y en las normas del Registro Civil no encontró la causa; está en las notas del script 111. Tampoco pasaron en bloque a una causa no violenta. Queda por mirar: el BOE de 1950–53 y Salas (1977).

## DANE (repositorio `dane_biblioteca`)

Estado al 28 de diciembre de 2026. Los índices de todos los PDF descargados están catalogados.

1. **Descargar los PDF que faltan (unos 170).** El servidor de la biblioteca del DANE corta la conexión desde los scripts. El boletín 183 se pudo bajar a mano desde el navegador.
2. **Muertes violentas de 1943-1945 (`col_gap_analysis_1920_1985_department_homicides_clean_v02.csv`).** Los anuarios de 1943 y 1944 confirman que no son homicidios solos (es el capítulo XVII completo). Además, 1944 incluye 2.855 menores de un mes, sobre todo en Caldas (940), Nariño (472) y Valle (349), que parecen mal clasificados; sin ellos el total baja de 7.478 a 4.623 (4.564 en 1943). Decidir si se corrige la serie. Ver `dane_defunciones_1943_1944_support/implausible_values.csv`.
3. **Reparto por sexo de `department_deaths_clean_v06`.** No coincide con la suma de los cuadros por causa en Atlántico 1943 (38 muertes), Nariño 1943, Tolima 1944 y Valle 1944 (10 cada uno); los totales sí coinciden salvo diferencias mínimas. Revisar cuál se corrige.
4. **Incorporar las defunciones por edad de 1915-1931 y 1940-1944** a `code/60_build_mortality_database.R` (sesión de modelamiento). En 1923-1931 hay que excluir los departamentos con `data_flag` `repeated_from_…`.
5. **Series departamentales de 1915-1931.** Decidir si se cambian con lo que muestran los anuarios:
   - `department_homicides_clean_v02`: faltan 1915 (34 homicidios en cuatro departamentos), Nariño 1927 (12) y las mujeres de Magdalena 1924 y Nariño 1929, que son cero. Las cifras están en `dane_muertes_violentas_1915_1930_departamento_sexo.csv`.
   - `department_deaths_clean_v06`: Bolívar 1931 tiene 5.000 muertes, probable estimación. El anuario de ese año da 3.545, pero es una copia exacta de 1930, así que no sirve para corregirla.
