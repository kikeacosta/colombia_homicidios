# Pendientes del proyecto

Estado al 28 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Explicar la diferencia con Salas en la inscripción tardía.** De Salas se deducen ~108.200 muertes de la guerra inscritas después de 1939; en el registro hay entre 42.600 y 72.400 (script 113, sección 4.4 del informe). Hace falta el libro. Si 1951 y 1952 son un hueco de los datos, faltan además unas 700.
2. **Aplicar los intervalos corregidos al modelo de Colombia** (`code/65`), con `intl_widen()` de `code/70` (escala logit, total nacional conocido: b = 0,104). Afecta a los años sin homicidios antes de la serie (1915–22). Calibración y límites en la sección 6.10 del [informe de validación](reporte_validacion_internacional.md); lo que falta para el artículo, en su sección 8.
3. **Activar la razón de sexos de 15–44 años en el modelo de Colombia** (`code/65`). La variante SY baja el error de 21 % a 16 % en 1954–1965 y de 20 % a 14 % en 1979–1984; resultados y recomendación en la sección 5.4 del [documento del modelo](modelo_homicidios_departamental.md). Falta:
   - Decidir si pasa a ser la principal. Obliga a volver a correr los scripts 66 a 69 y a actualizar las cifras de los informes que las citan.
   - Corregir antes los intervalos: en 1985–1997 los de 90 % cubren 79 %, porque las dos razones comparten muertes y el modelo trata sus errores como independientes.
   - Probar si ayuda 1957, cuya edad por departamento es en parte estimada.
   - Corregir a la vez un denominador en `code/65`: con anuarios incompletos (1923–1931, 1938 y 1939), la proporción nacional de homicidios se divide por las muertes de todo el país y no por las de las unidades con dato. Mueve la razón nacional no violenta en 0,014 o menos (0,018 en 1979, por otra suma del mismo bloque).
   - **Corregir la validación con años ocultos: usa en parte los homicidios que debía ocultar.** La razón nacional no violenta de 15–44 años (`rho_y`) de los años vecinos se calcula con homicidios del bloque oculto, y `hide_nat` interpola desde esos años. Sin eso, y volviendo a estimar los parámetros, el error absoluto mediano fuera de muestra de SY es 16,8 % en 1954–1965 (17,4 % en la tabla publicada) y 15,3 % en 1979–1984 (14,3 % en la publicada); el de S, 22,6 % y 18,9 %. SY sigue siendo mejor, pero el sesgo del total empeora: de −4,9 % a −11,2 % en 1954–1965 y de +11,2 % a +14,2 % en 1979–1984. En 1985–1997 no cambia. Falta corregirlo en `code/65` y rehacer el ajuste fuera de muestra (refit) de todos los casos.
4. **Revisar los homicidios imputados de 1941–1945 en el script 53.** Parecen altos: 1.405, 1.567, 1.896, 1.983 y 2.085, y caen a 1.184 en 1946, el primer año con registro. El modelo departamental (`code/65`, variante S) da entre 1.242 y 1.490 en esos cinco años. El tope de muertes violentas que se puso para 1943–1945 no llega a actuar en ninguna unidad. Contrastar con los homicidios de Bogotá de 1941–1945 (script 121).

## Datos

1. **España 1951 y 1952 (límite, sin explicación).** Las muertes de guerra casi desaparecen en esos dos años. La búsqueda del 24 de diciembre en los volúmenes del INE y en las normas del Registro Civil no encontró la causa; está en las notas del script 111. Tampoco pasaron en bloque a una causa no violenta. Queda por mirar: el BOE de 1950–53 y Salas (1977).
2. **Homicidios departamentales de 1966-1978: lo que queda** (la transcripción está en `data_input/historical/`, script 120; leer las notas antes de usarla).
   - **Para la sesión de Colombia:** hay defunciones registradas (148 + 149) de Bogotá 1966-1971, Santander y Norte de Santander 1974-1975, Risaralda 1972 y Valle 1977 (solo 148). Se pueden contrastar con la Policía en el script 65. No están en la base de mortalidad: la sesión de modelamiento tiene que añadirlas a los scripts 60 y 53. Los rótulos de las figuras de los scripts 65 y 68 que dan a la Policía como única fuente departamental de 1966-1978 hay que ajustarlos.
   - **Para la sesión de Colombia:** el anuario de Justicia da además el reparto departamental de 1970-1975 (personas o delitos, no muertes). No usar 1971 sin leer sus notas: cambian la unidad y la encuesta (se inició el 1 de abril de 1971).
3. **Unir a la base y a los modelos los homicidios de 1925-1961 transcritos el 28 de diciembre** (script 121; leer antes las notas de los dos archivos en `data_input/historical/`).
   - **Para la sesión de Colombia, corregir Valle del Cauca 1959:** son 995 homicidios (915 hombres y 80 mujeres), no 52. El impreso tiene la columna corrida una fila. El 52 está en `department_homicides_clean_v02` y lo leen los scripts 53, 60 y 65 (este lo trata como error grueso).
   - **Añadir Tolima 1961** (420, deducido: 377 hombres y 43 mujeres) y el **total nacional de 1950** (3.227). La OMS empieza en 1953 y no se solapa.
   - **Añadir Bogotá 1934-1961**, que da 1934, 1935, 1937, 1941-1945 y 1950, años sin homicidios de ningún departamento. No usar 1926-1933. En 1940-1961 hay que restarla de Cundinamarca, no sumarla.
   - Esperar a que se fusionen los cambios en curso de los scripts 53, 60 y 61.
   - Falta el cuadro por departamento de 1950: `LD_70104_1950_EJ_2` trae cuadros de 1938 y 1939. Buscar el anuario de 1950 en la biblioteca del DANE, y otro ejemplar del de 1961 (falta la p. 109, homicidios del Tolima).

## DANE (repositorio `dane_biblioteca`)

Estado al 28 de diciembre de 2026. Los índices de todos los PDF descargados están catalogados.

1. **Descargar los PDF que faltan (unos 170).** El servidor de la biblioteca del DANE corta la conexión desde los scripts. El boletín 183 se pudo bajar a mano desde el navegador. Conviene empezar por el boletín 17 de 1952 (`BOL_17_1952-43.PDF`): trae las defunciones municipales de 1951 de Antioquia, Atlántico, Bolívar, Boyacá y Caldas, que faltan en `dane_defunciones_municipales_1951_1953.csv`.
2. **Muertes violentas de 1943-1945 (`col_gap_analysis_1920_1985_department_homicides_clean_v02.csv`).** Los anuarios de 1943 y 1944 confirman que no son homicidios solos (es el capítulo XVII completo). Además, 1944 incluye 2.855 menores de un mes, sobre todo en Caldas (940), Nariño (472) y Valle (349), que parecen mal clasificados; sin ellos el total baja de 7.478 a 4.623 (4.564 en 1943). Decidir si se corrige la serie. Ver `dane_defunciones_1943_1944_support/implausible_values.csv`. Desde el 28 de diciembre los scripts 53 y 60 ya no las usan como homicidios.
3. **Reparto por sexo de `department_deaths_clean_v06`.** No coincide con la suma de los cuadros por causa en Atlántico 1943 (38 muertes), Nariño 1943, Tolima 1944 y Valle 1944 (10 cada uno); los totales sí coinciden salvo diferencias mínimas. Los cuadros por causa suman exactamente el total nacional por sexo del cuadro 32 del anuario de 1944 (85.465 hombres en 1943 y 83.879 en 1944), y `v06` no: conviene corregir `v06`. La base de mortalidad (script 60) ya usa los cuadros por causa. Corregir también `national_deaths_clean_v03`, que da 68.437 hombres en 1943.
4. **Edad por departamento de 1957.** El año completo es en parte estimado (`dane_defunciones_1957_estimacion_*`, 13 % de las muertes). Decidir si se une a la serie de 1958-1964; si se une, dejar marcado que 1957 es estimado.
5. **Series departamentales de 1915-1931.** Decidir si se cambian con lo que muestran los anuarios:
   - `department_homicides_clean_v02`: faltan 1915 (34 homicidios en cuatro departamentos), Nariño 1927 (12) y las mujeres de Magdalena 1924 y Nariño 1929, que son cero. Las cifras están en `dane_muertes_violentas_1915_1930_departamento_sexo.csv`.
   - `department_deaths_clean_v06`: Bolívar 1931 tiene 5.000 muertes, probable estimación. El anuario de ese año da 3.545, pero es una copia exacta de 1930, así que no sirve para corregirla.
