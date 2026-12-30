# Pendientes del proyecto

Estado al 29 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Explicar la diferencia con Salas en la inscripción tardía.** De Salas se deducen ~108.200 muertes de la guerra inscritas después de 1939; en el registro hay entre 42.600 y 72.400 (script 113, sección 4.4 del informe). Hace falta el libro. Si 1951 y 1952 son un hueco de los datos, faltan además unas 700.
2. **Aplicar los intervalos corregidos al modelo de Colombia** (`code/65`), con `intl_widen()` de `code/70` (escala logit, total nacional conocido: b = 0,104). Afecta a los años sin homicidios antes de la serie (1915–22). Calibración y límites en la sección 6.10 del [informe de validación](reporte_validacion_internacional.md); lo que falta para el artículo, en su sección 8 (los tres métodos ya están fuera de muestra, script 125).
3. **El piso de La Violencia del script 47 incluye suicidios.** El Cuadro 1 de Romero-Prieto y Meisel-Roca (2019) suma homicidios y suicidios, y el 47 lo compara con los homicidios solos. De las ~25.200 muertes que añade en 1950-1967, unas 8.900 vienen de esa diferencia; con homicidios solos serían ~16.300 (suponiendo la misma proporción de suicidios que en el registro). Los suicidios ya se corrigen aparte en el 42. Revisar también el script 124 (opción C), que lee la misma columna, y la frase del 47 que dice que el cuadro concuerda con la cobertura adulta.

## Datos

1. **España 1951 y 1952 (límite, sin explicación).** Las muertes de guerra casi desaparecen en esos dos años. La búsqueda del 24 de diciembre en los volúmenes del INE y en las normas del Registro Civil no encontró la causa; está en las notas del script 111. Tampoco pasaron en bloque a una causa no violenta. Queda por mirar: el BOE de 1950–53 y Salas (1977).
2. **Homicidios departamentales de 1966-1978: lo que queda** (la transcripción está en `data_input/historical/`, script 120; leer las notas antes de usarla).
   - **Para la sesión de Colombia:** hay defunciones registradas (148 + 149) de Bogotá 1966-1971, Santander y Norte de Santander 1974-1975, Risaralda 1972 y Valle 1977 (solo 148). El modelo 65 las usa todas menos Valle 1977. Ya están en la base de mortalidad (script 60, solo la causa 148) y en el script 53 (148 + 149, sin Valle).
   - **Para la sesión de Colombia:** el anuario de Justicia da además el reparto departamental de 1970-1975 (personas o delitos, no muertes). No usar 1971 sin leer sus notas: cambian la unidad y la encuesta (se inició el 1 de abril de 1971).
3. **Homicidios de 1925-1961: lo que queda** (script 121; la base, el script 53 y el modelo 65 ya los usan).
   - Poner al día las figuras de disponibilidad (script 32).
   - Comprobar si las muertes violentas y accidentales de 1945 de los dos Santanderes (537 y 312) están intercambiadas, como lo estaban las defunciones.
   - Falta el cuadro por departamento de 1950: `LD_70104_1950_EJ_2` trae cuadros de 1938 y 1939. Buscar el anuario de 1950 en la biblioteca del DANE, y otro ejemplar del de 1961 (falta la p. 109, homicidios del Tolima).
4. **Homicidios y suicidios por edad y sexo, 1945-1949, todo el país.** Están en los anuarios `LD_70104_1945` a `1949_EJ_2` (causas 163 a 168; páginas del PDF 99-100, 107-108, 94-95, 95-96 y 99-100). Con ellos el script 127 puede reproducir 1945-1948 y las columnas netas de Romero-Prieto y Meisel-Roca.

## DANE (repositorio `dane_biblioteca`)

Estado al 28 de diciembre de 2026. Los índices de todos los PDF descargados están catalogados.

1. **Descargar los PDF que faltan (unos 170).** El servidor de la biblioteca del DANE corta la conexión desde los scripts. El boletín 183 se pudo bajar a mano desde el navegador. Conviene empezar por el boletín 17 de 1952 (`BOL_17_1952-43.PDF`): trae las defunciones municipales de 1951 de Antioquia, Atlántico, Bolívar, Boyacá y Caldas, que faltan en `dane_defunciones_municipales_1951_1953.csv`.
2. **Muertes violentas de 1943-1945 (`col_gap_analysis_1920_1985_department_homicides_clean_v02.csv`).** Los anuarios de 1943 y 1944 confirman que no son homicidios solos (es el capítulo XVII completo). Además, 1944 incluye 2.855 menores de un mes, sobre todo en Caldas (940), Nariño (472) y Valle (349), que parecen mal clasificados; sin ellos el total baja de 7.478 a 4.623 (4.564 en 1943). Decidir si se corrige la serie. Ver `dane_defunciones_1943_1944_support/implausible_values.csv`. Desde el 28 de diciembre los scripts 53 y 60 ya no las usan como homicidios.
3. **Series departamentales de 1915-1931.** Decidir si se cambian con lo que muestran los anuarios:
   - `department_homicides_clean_v02`: faltan 1915 (34 homicidios en cuatro departamentos), Nariño 1927 (12) y las mujeres de Magdalena 1924 y Nariño 1929, que son cero. Las cifras están en `dane_muertes_violentas_1915_1930_departamento_sexo.csv`.
   - `department_deaths_clean_v06`: Bolívar 1931 tiene 5.000 muertes, probable estimación. El anuario de ese año da 3.545, pero es una copia exacta de 1930, así que no sirve para corregirla.
