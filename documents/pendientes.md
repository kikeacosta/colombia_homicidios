# Pendientes del proyecto

Estado al 28 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Explicar la diferencia con Salas en la inscripción tardía.** De Salas se deducen ~108.200 muertes de la guerra inscritas después de 1939; en el registro hay entre 42.600 y 72.400 (script 113, sección 4.4 del informe). Hace falta el libro. Si 1951 y 1952 son un hueco de los datos, faltan además unas 700.
2. **Aplicar los intervalos corregidos al modelo de Colombia** (`code/65`), con `intl_widen()` de `code/70` (escala logit, total nacional conocido: b = 0,104). Afecta a los años sin homicidios antes de la serie (1915–22). Calibración y límites en la sección 6.10 del [informe de validación](reporte_validacion_internacional.md); lo que falta para el artículo, en su sección 8.
3. **Probar si la edad de 1957 ayuda al modelo de Colombia** (`code/65`). Es en parte estimada por departamento. Desde el 29 de diciembre el modelo principal ya usa la razón de sexos de 15–44 años (versión SYC, sección 5.4 del [documento del modelo](modelo_homicidios_departamental.md)), pero no la de ese año.
4. **Volver a correr el script 67 cuando se haga el punto 5.** Sus salidas en `main` ya usan el modelo nuevo, pero no la corrección de 1950–1952 del script 40. El efecto es mínimo: 0,08 % o menos en los totales de homicidios.
5. **Usar la edad observada de 1951 y 1952 en el script 40.** Ya puede leerla de `data_input/historical/dane_defunciones_causas_edad_1951_1952.csv` (44 causas, sexo y edad; script 122) en lugar del patrón de 1953; 1950 sigue sin edad. Homicidios: causa 41; otras externas: 40, 42 y 43; mal definidas: 39 y 44. Leer antes las notas: hay 32 y 68 homicidios sin edad, las celdas difieren en una o dos muertes de algunos totales impresos y las mujeres de 1952 tienen celdas dudosas en causas naturales.

## Datos

1. **España 1951 y 1952 (límite, sin explicación).** Las muertes de guerra casi desaparecen en esos dos años. La búsqueda del 24 de diciembre en los volúmenes del INE y en las normas del Registro Civil no encontró la causa; está en las notas del script 111. Tampoco pasaron en bloque a una causa no violenta. Queda por mirar: el BOE de 1950–53 y Salas (1977).
2. **Homicidios departamentales de 1966-1978: lo que queda** (la transcripción está en `data_input/historical/`, script 120; leer las notas antes de usarla).
   - **Para la sesión de Colombia:** hay defunciones registradas (148 + 149) de Bogotá 1966-1971, Santander y Norte de Santander 1974-1975, Risaralda 1972 y Valle 1977 (solo 148). El script 115 las contrasta con el modelo 65, que no las usa. Ya están en la base de mortalidad (script 60, solo la causa 148) y en el script 53 (148 + 149, sin Valle).
   - **Para la sesión de Colombia:** el anuario de Justicia da además el reparto departamental de 1970-1975 (personas o delitos, no muertes). No usar 1971 sin leer sus notas: cambian la unidad y la encuesta (se inició el 1 de abril de 1971).
3. **Llevar al modelo 65 los homicidios de 1925-1961 transcritos el 28 de diciembre** (script 121; leer antes las notas de los dos archivos en `data_input/historical/`). La base (script 60) y el script 53 ya los usan; faltan el 65 y las figuras de disponibilidad (script 32).
   - **Para la sesión de Colombia, corregir Valle del Cauca 1959:** son 995 homicidios (915 hombres y 80 mujeres), no 52. El impreso tiene la columna corrida una fila. El 52 está en `department_homicides_clean_v02` y lo sigue leyendo el script 65, que lo trata como error grueso.
   - **Para la sesión de Colombia, corregir las defunciones de 1945 de los dos Santanderes:** el anuario de 1945 las imprime intercambiadas. Los de 1947 (p. 63 del PDF), 1948 (p. 64) y 1949 (p. 59) dan Norte de Santander 7.799 y Santander 12.300. Los scripts 53 y 60 ya lo corrigen; el 65 lee todavía la serie `department_deaths_clean_v06` sin corregir. Falta comprobar si las muertes violentas y accidentales de 1945 (537 y 312) también están intercambiadas.
   - **Añadir Tolima 1961** (420, deducido: 377 hombres y 43 mujeres) y el **total nacional de 1950** (3.227). La OMS empieza en 1953 y no se solapa.
   - **Añadir Bogotá 1934-1961**, que da 1934, 1935, 1937, 1941-1945 y 1950, años sin homicidios de ningún departamento. No usar 1926-1933. En 1940-1961 hay que restarla de Cundinamarca, no sumarla.
   - Falta el cuadro por departamento de 1950: `LD_70104_1950_EJ_2` trae cuadros de 1938 y 1939. Buscar el anuario de 1950 en la biblioteca del DANE, y otro ejemplar del de 1961 (falta la p. 109, homicidios del Tolima).

## DANE (repositorio `dane_biblioteca`)

Estado al 28 de diciembre de 2026. Los índices de todos los PDF descargados están catalogados.

1. **Descargar los PDF que faltan (unos 170).** El servidor de la biblioteca del DANE corta la conexión desde los scripts. El boletín 183 se pudo bajar a mano desde el navegador. Conviene empezar por el boletín 17 de 1952 (`BOL_17_1952-43.PDF`): trae las defunciones municipales de 1951 de Antioquia, Atlántico, Bolívar, Boyacá y Caldas, que faltan en `dane_defunciones_municipales_1951_1953.csv`.
2. **Muertes violentas de 1943-1945 (`col_gap_analysis_1920_1985_department_homicides_clean_v02.csv`).** Los anuarios de 1943 y 1944 confirman que no son homicidios solos (es el capítulo XVII completo). Además, 1944 incluye 2.855 menores de un mes, sobre todo en Caldas (940), Nariño (472) y Valle (349), que parecen mal clasificados; sin ellos el total baja de 7.478 a 4.623 (4.564 en 1943). Decidir si se corrige la serie. Ver `dane_defunciones_1943_1944_support/implausible_values.csv`. Desde el 28 de diciembre los scripts 53 y 60 ya no las usan como homicidios.
3. **Series departamentales de 1915-1931.** Decidir si se cambian con lo que muestran los anuarios:
   - `department_homicides_clean_v02`: faltan 1915 (34 homicidios en cuatro departamentos), Nariño 1927 (12) y las mujeres de Magdalena 1924 y Nariño 1929, que son cero. Las cifras están en `dane_muertes_violentas_1915_1930_departamento_sexo.csv`.
   - `department_deaths_clean_v06`: Bolívar 1931 tiene 5.000 muertes, probable estimación. El anuario de ese año da 3.545, pero es una copia exacta de 1930, así que no sirve para corregirla.
