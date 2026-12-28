# Pendientes del proyecto

Estado al 24 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Medir en España R (cuánto más mató el hambre a los hombres jóvenes) en 1939–40 con la tabla XXIII**, que ya está transcrita (script 102). Es el primer punto de la sección 8 del informe.
2. **Cruzar las muertes en prisión por provincia (1933–50) con el exceso de hombres.** El informe solo usa el total nacional.
3. **Explicar la diferencia con Salas en la inscripción tardía.** De Salas se deducen ~108.200 muertes de la guerra inscritas después de 1939; en el registro hay entre 42.600 y 72.400 (script 113, sección 4.4 del informe). Hace falta el libro. Si 1951 y 1952 son un hueco de los datos, faltan además unas 700.
4. **Volver a correr `code/60_build_mortality_database.R`.** El 24 de diciembre se corrigieron las muertes de Caquetá de 1961 (2.272 → 1.025) y 1962 (2.560 → 1.198) en la serie departamental `v06` y en su variante `_split`. Solo cambia `mortalidad_colombia_fuentes.csv.gz`, que todavía trae las cifras viejas como no elegidas. La base principal y los scripts 53 y 65 usan para esos años la fila de intendencias y comisarías, que no tenía el error.
5. **Aplicar los intervalos corregidos al modelo de Colombia** (`code/65`), con `intl_widen()` de `code/70` (escala logit, total nacional conocido: b = 0,104). Afecta a los años sin homicidios antes de la serie (1915–22). Calibración y límites en la sección 6.10 del [informe de validación](reporte_validacion_internacional.md); lo que falta para el artículo, en su sección 8.
6. **Activar la razón de sexos de 15–44 años en el modelo de Colombia** (`code/65`). La variante SY baja el error de 21 % a 16 % en 1954–1965 y de 20 % a 14 % en 1979–1984; resultados y recomendación en la sección 5.4 del [documento del modelo](modelo_homicidios_departamental.md). Falta:
   - Decidir si pasa a ser la principal. Obliga a volver a correr los scripts 66 a 69 y a actualizar las cifras de los informes que las citan.
   - Corregir antes los intervalos: en 1985–1997 los de 90 % cubren 79 %, porque las dos razones comparten muertes y el modelo trata sus errores como independientes.
   - Probar si ayuda 1957, cuya edad por departamento es en parte estimada.
   - Corregir a la vez un denominador en `code/65`: con anuarios incompletos (1923–1931, 1938 y 1939), la proporción nacional de homicidios se divide por las muertes de todo el país y no por las de las unidades con dato. Mueve la razón nacional no violenta en 0,014 o menos (0,018 en 1979, por otra suma del mismo bloque).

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
3. **Transcribir los homicidios de los anuarios de Justicia, 1970–1975.** Dan homicidios para todos los departamentos en años en que el modelo depende de la Policía. **No son muertes:** cuentan sumarios o delitos, y el cuadro de 1970 incluye tentativas («homicidio imperfecto»). Pueden servir para comparar el reparto entre departamentos con el de la Policía, no el nivel. Los PDF están en `D:/data/colombia/dane_pdfs/anuarios/justicia`:

   | Año | Homicidios, total nacional | Policía | Archivo y página del PDF |
   |---|---|---|---|
   | 1970 | 14.527 | 4.520 | `LD_70184_1969_1970_EJ_4`, p. 39 |
   | 1971 | 9.777 (4.112 rurales + 5.665 urbanos) | 4.952 | `LD_70184_1971_EJ_4`, pp. 15–16 |
   | 1972 | 11.906 (7.323 de día + 4.583 de noche) | 5.182 | `LD_70184_1972_EJ_4`, p. 15 |
   | 1973 | 11.110 | 5.241 | `LD_70184_1973_EJ_4`, p. 58 |
   | 1974 | 11.820 | 5.636 | `LD_70184_1974_EJ_4`, p. 36 |
   | 1975 | 11.750 (7.084 de día + 4.666 de noche) | 5.846 | `LD_70184_1975_EJ_4`, p. 51 |

   - Los totales se leyeron en la imagen de la página; falta comprobar las filas contra ellos.
   - Antes de comparar años, averiguar qué cuenta cada cuadro: la caída de 1970 a 1971 puede ser un cambio de definición.
   - El cuadro 17 del anuario de 1968 (p. 55) no sirve: da personas según su estado alcohólico, solo 1.523 en total.
   - Por comprobar: 1969 en `LD_70184_1969_1970_EJ_4` y 1976–1980 en `BOL_380_1983-207` («Criminalidad y justicia 1971–1980»).

## DANE (repositorio `dane_biblioteca`)

Estado al 28 de diciembre de 2026. Los índices de todos los PDF descargados están catalogados.

1. **Descargar los PDF que faltan (unos 170).** El servidor de la biblioteca del DANE corta la conexión desde los scripts. El boletín 183 se pudo bajar a mano desde el navegador.
2. **Muertes violentas de 1943-1945 (`col_gap_analysis_1920_1985_department_homicides_clean_v02.csv`).** Los anuarios de 1943 y 1944 confirman que no son homicidios solos (es el capítulo XVII completo). Además, 1944 incluye 2.855 menores de un mes, sobre todo en Caldas (940), Nariño (472) y Valle (349), que parecen mal clasificados; sin ellos el total baja de 7.478 a 4.623 (4.564 en 1943). Decidir si se corrige la serie. Ver `dane_defunciones_1943_1944_support/implausible_values.csv`.
3. **Reparto por sexo de `department_deaths_clean_v06`.** No coincide con la suma de los cuadros por causa en Atlántico 1943 (38 muertes), Nariño 1943, Tolima 1944 y Valle 1944 (10 cada uno); los totales sí coinciden salvo diferencias mínimas. Revisar cuál se corrige.
4. **Incorporar las defunciones por edad de 1915-1931 y 1940-1944** a `code/60_build_mortality_database.R` (sesión de modelamiento). En 1923-1931 hay que excluir los departamentos con `data_flag` `repeated_from_…`.
5. **Edad por departamento de 1957.** El año completo es en parte estimado (`dane_defunciones_1957_estimacion_*`, 13 % de las muertes). Decidir si se une a la serie de 1958-1964; si se une, dejar marcado que 1957 es estimado.
6. **Series departamentales de 1915-1931.** Decidir si se cambian con lo que muestran los anuarios:
   - `department_homicides_clean_v02`: faltan 1915 (34 homicidios en cuatro departamentos), Nariño 1927 (12) y las mujeres de Magdalena 1924 y Nariño 1929, que son cero. Las cifras están en `dane_muertes_violentas_1915_1930_departamento_sexo.csv`.
   - `department_deaths_clean_v06`: Bolívar 1931 tiene 5.000 muertes, probable estimación. El anuario de ese año da 3.545, pero es una copia exacta de 1930, así que no sirve para corregirla.
