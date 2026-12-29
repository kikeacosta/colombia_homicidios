# Pendientes del proyecto

Estado al 28 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Explicar la diferencia con Salas en la inscripción tardía.** De Salas se deducen ~108.200 muertes de la guerra inscritas después de 1939; en el registro hay entre 42.600 y 72.400 (script 113, sección 4.4 del informe). Hace falta el libro. Si 1951 y 1952 son un hueco de los datos, faltan además unas 700.
2. **Aplicar los intervalos corregidos al modelo de Colombia** (`code/65`), con `intl_widen()` de `code/70` (escala logit, total nacional conocido: b = 0,104). Afecta a los años sin homicidios antes de la serie (1915–22). Calibración y límites en la sección 6.10 del [informe de validación](reporte_validacion_internacional.md); lo que falta para el artículo, en su sección 8.
3. **Activar la razón de sexos de 15–44 años en el modelo de Colombia** (`code/65`). La versión recomendada es SYC, que ya tiene los intervalos corregidos: en 1985–1997 los de 90 % cubren 87 % fuera de muestra (SY, 75 %). Baja el error de 21 % a 18 % en 1954–1965 y de 20 % a 16 % en 1979–1984; resultados en la sección 5.4 del [documento del modelo](modelo_homicidios_departamental.md). Falta:
   - Decidir si pasa a ser la principal. Obliga a volver a correr los scripts 66 a 69 y a actualizar las cifras de los informes que las citan.
   - Probar si ayuda 1957, cuya edad por departamento es en parte estimada.
   - Corregir a la vez un denominador en `code/65`: con anuarios incompletos (1923–1931, 1938 y 1939), la proporción nacional de homicidios se divide por las muertes de todo el país y no por las de las unidades con dato. Mueve la razón nacional no violenta en 0,014 o menos (0,018 en 1979, por otra suma del mismo bloque).
4. **Revisar los homicidios imputados de 1941–1945 en el script 53.** Parecen altos: 1.405, 1.567, 1.896, 1.983 y 2.085, y caen a 1.184 en 1946, el primer año con registro. El modelo departamental (`code/65`, variante S) da entre 1.242 y 1.490 en esos cinco años. El tope de muertes violentas que se puso para 1943–1945 no llega a actuar en ninguna unidad. Los homicidios registrados en Bogotá apuntan a lo mismo: 85, 97, 75, 87 y 55 en 1941–1945, frente a 117 en 1940 y 66 en 1946, es decir, sin subida. Desde el 29 de diciembre el script 53 usa esos registros de Bogotá para Cundinamarca, pero las cifras nacionales casi no cambian (1.418, 1.593, 1.891, 2.000 y 2.074): el problema está en los demás departamentos.
5. **Volver a correr el script 67.** Sus salidas en `main` no corresponden a sus datos de entrada actuales: al correrlo, el total central de homicidios de 1978 cambia en 60 (de 7.403) y el alto en 171 (de 8.185). No viene de la corrección de 1950-1952 (script 40). Hacerlo junto con el punto 3.

## Datos

1. **España 1951 y 1952 (límite, sin explicación).** Las muertes de guerra casi desaparecen en esos dos años. La búsqueda del 24 de diciembre en los volúmenes del INE y en las normas del Registro Civil no encontró la causa; está en las notas del script 111. Tampoco pasaron en bloque a una causa no violenta. Queda por mirar: el BOE de 1950–53 y Salas (1977).
2. **Homicidios departamentales de 1966-1978: lo que queda** (la transcripción está en `data_input/historical/`, script 120; leer las notas antes de usarla).
   - **Para la sesión de Colombia:** hay defunciones registradas (148 + 149) de Bogotá 1966-1971, Santander y Norte de Santander 1974-1975, Risaralda 1972 y Valle 1977 (solo 148). Se pueden contrastar con la Policía en el script 65. Ya están en la base de mortalidad (script 60, solo la causa 148) y en el script 53 (148 + 149, sin Valle). Los rótulos de las figuras de los scripts 65 y 68 que dan a la Policía como única fuente departamental de 1966-1978 hay que ajustarlos.
   - **Para la sesión de Colombia:** el anuario de Justicia da además el reparto departamental de 1970-1975 (personas o delitos, no muertes). No usar 1971 sin leer sus notas: cambian la unidad y la encuesta (se inició el 1 de abril de 1971).
3. **Llevar al modelo 65 los homicidios de 1925-1961 transcritos el 28 de diciembre** (script 121; leer antes las notas de los dos archivos en `data_input/historical/`). La base (script 60) y el script 53 ya los usan; faltan el 65 y las figuras de disponibilidad (script 32).
   - **Para la sesión de Colombia, corregir Valle del Cauca 1959:** son 995 homicidios (915 hombres y 80 mujeres), no 52. El impreso tiene la columna corrida una fila. El 52 está en `department_homicides_clean_v02` y lo sigue leyendo el script 65, que lo trata como error grueso.
   - **Añadir Tolima 1961** (420, deducido: 377 hombres y 43 mujeres) y el **total nacional de 1950** (3.227). La OMS empieza en 1953 y no se solapa.
   - **Añadir Bogotá 1934-1961**, que da 1934, 1935, 1937, 1941-1945 y 1950, años sin homicidios de ningún departamento. No usar 1926-1933. En 1940-1961 hay que restarla de Cundinamarca, no sumarla.
   - Falta el cuadro por departamento de 1950: `LD_70104_1950_EJ_2` trae cuadros de 1938 y 1939. Buscar el anuario de 1950 en la biblioteca del DANE, y otro ejemplar del de 1961 (falta la p. 109, homicidios del Tolima).
4. **Transcribir las causas por edad y sexo de 1951 y 1952.** Están en `LD_70104_1951_1952_EJ_2`, cuadros 50 y 51 (pp. 78-89 del PDF); los cuadros 48 y 49 (pp. 70-77) las dan por departamento y sexo. El script 40 usa los totales impresos de 1950-1952, pero reparte la edad con el patrón de 1953.

## DANE (repositorio `dane_biblioteca`)

Estado al 28 de diciembre de 2026. Los índices de todos los PDF descargados están catalogados.

1. **Descargar los PDF que faltan (unos 170).** El servidor de la biblioteca del DANE corta la conexión desde los scripts. El boletín 183 se pudo bajar a mano desde el navegador. Conviene empezar por el boletín 17 de 1952 (`BOL_17_1952-43.PDF`): trae las defunciones municipales de 1951 de Antioquia, Atlántico, Bolívar, Boyacá y Caldas, que faltan en `dane_defunciones_municipales_1951_1953.csv`.
2. **Muertes violentas de 1943-1945 (`col_gap_analysis_1920_1985_department_homicides_clean_v02.csv`).** Los anuarios de 1943 y 1944 confirman que no son homicidios solos (es el capítulo XVII completo). Además, 1944 incluye 2.855 menores de un mes, sobre todo en Caldas (940), Nariño (472) y Valle (349), que parecen mal clasificados; sin ellos el total baja de 7.478 a 4.623 (4.564 en 1943). Decidir si se corrige la serie. Ver `dane_defunciones_1943_1944_support/implausible_values.csv`. Desde el 28 de diciembre los scripts 53 y 60 ya no las usan como homicidios.
3. **Rehacer el modelo 65 con los sexos corregidos.** El 28 de diciembre se corrigieron hombres y mujeres de siete departamentos-año de 1943-1944 en `department_deaths_clean_v06`. El script 53 ya se rehízo (cambio máximo: 5 muertes violentas, Atlántico 1943). El 65 usa la razón de sexos de esos años y no se ha vuelto a ejecutar; el cambio esperado es pequeño.
4. **Series departamentales de 1915-1931.** Decidir si se cambian con lo que muestran los anuarios:
   - `department_homicides_clean_v02`: faltan 1915 (34 homicidios en cuatro departamentos), Nariño 1927 (12) y las mujeres de Magdalena 1924 y Nariño 1929, que son cero. Las cifras están en `dane_muertes_violentas_1915_1930_departamento_sexo.csv`.
   - `department_deaths_clean_v06`: Bolívar 1931 tiene 5.000 muertes, probable estimación. El anuario de ese año da 3.545, pero es una copia exacta de 1930, así que no sirve para corregirla.
