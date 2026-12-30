# Pendientes del proyecto

Estado al 30 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Explicar la diferencia con Salas en la inscripción tardía.** De Salas se deducen ~108.200 muertes de la guerra inscritas después de 1939; en el registro hay entre 42.600 y 72.400 (script 113, sección 4.4 del informe). Hace falta el libro. Si 1951 y 1952 son un hueco de los datos, faltan además unas 700.
2. **Artículo de la validación en América:** lo que falta está en la sección 8 del [informe](reporte_validacion_internacional.md).
3. **La completitud del script 42 puede ser alta en 1958-1985.** Al estimar la cobertura de los censos (script 131), la de 1969-1977 a los 10-49 años sale en 0,78 en hombres y 0,75 en mujeres, frente a 0,92 y 0,94 en el 42. Ninguna variante pasa de 0,82. Si es así, faltan muertes no violentas en esos años (18 % en hombres y 26 % en mujeres a esas edades) y las violentas corregidas con theta 0,41 subirían un 7 % y un 10 %. No cambiar el 42 todavía: WPP 2024 y el método empírico dan valores altos, y falta una prueba de mortalidad adulta que no use ni el registro ni la cobertura de los censos, como la orfandad materna.
4. **La mortalidad nacional de 1-4 años de 1951-1964 es un mínimo.** En el script 42 es casi siempre igual a la registrada, pero Bolívar y Magdalena registran cerca de la mitad de lo esperable. Las unidades del script 133 suman 7 % más que la nacional en menores de 5. Decidir si se sube la nacional.
5. **Ajuste departamental de 1965-1984.** Falta para unir el script 133 (1951-1964) con el 50 (1985-2023).

## Datos

1. **España 1951 y 1952 (límite, sin explicación).** Las muertes de guerra casi desaparecen en esos dos años. La búsqueda del 24 de diciembre en los volúmenes del INE y en las normas del Registro Civil no encontró la causa; está en las notas del script 111. Tampoco pasaron en bloque a una causa no violenta. Queda por mirar: el BOE de 1950–53 y Salas (1977).
2. **Homicidios departamentales de 1966-1978: lo que queda** (la transcripción está en `data_input/historical/`, script 120; leer las notas antes de usarla).
   - **Para la sesión de Colombia:** hay defunciones registradas (148 + 149) de Bogotá 1966-1971, Santander y Norte de Santander 1974-1975, Risaralda 1972 y Valle 1977 (solo 148). El modelo 65 las usa todas menos Valle 1977. Ya están en la base de mortalidad (script 60, solo la causa 148) y en el script 53 (148 + 149, sin Valle).
   - **Para la sesión de Colombia:** el anuario de Justicia da además el reparto departamental de 1970-1975 (personas o delitos, no muertes). No usar 1971 sin leer sus notas: cambian la unidad y la encuesta (se inició el 1 de abril de 1971).
3. **Homicidios de 1925-1961: lo que queda** (script 121; la base, el script 53 y el modelo 65 ya los usan).
   - Poner al día las figuras de disponibilidad (script 32).
   - Comprobar si las muertes violentas y accidentales de 1945 de los dos Santanderes (537 y 312) están intercambiadas, como lo estaban las defunciones.
   - Falta el cuadro por departamento de 1950. `LD_70104_1950_EJ_2` es otro ejemplar del anuario de 1939, y no se sabe si el de 1950 se publicó. Quedan por mirar los boletines 1 a 17 (1951-1952) y los *Anales de Economía y Estadística* 61 a 76, que no están descargados. Los sumariados por homicidio (script 126) no lo sustituyen.
   - Tolima 1961 (p. 109 del anuario): el catálogo del DANE solo tiene el ejemplar al que le falta esa página.

## DANE (repositorio `dane_biblioteca`)

Estado al 28 de diciembre de 2026. Los índices de todos los PDF descargados están catalogados.

1. **Descargar los PDF que faltan (unos 170).** El servidor de la biblioteca del DANE corta la conexión desde los scripts. El boletín 183 se pudo bajar a mano desde el navegador. Conviene empezar por el boletín 17 de 1952 (`BOL_17_1952-43.PDF`): trae las defunciones municipales de 1951 de Antioquia, Atlántico, Bolívar, Boyacá y Caldas, que faltan en `dane_defunciones_municipales_1951_1953.csv`.
2. **Muertes violentas de 1943-1945 (`col_gap_analysis_1920_1985_department_homicides_clean_v02.csv`).** Los anuarios de 1943 y 1944 confirman que no son homicidios solos (es el capítulo XVII completo). Además, 1944 incluye 2.855 menores de un mes, sobre todo en Caldas (940), Nariño (472) y Valle (349), que parecen mal clasificados; sin ellos el total baja de 7.478 a 4.623 (4.564 en 1943). Decidir si se corrige la serie. Ver `dane_defunciones_1943_1944_support/implausible_values.csv`. Desde el 28 de diciembre los scripts 53 y 60 ya no las usan como homicidios.
3. **Series departamentales de 1915-1931.** Decidir si se cambian con lo que muestran los anuarios:
   - `department_homicides_clean_v02`: faltan 1915 (34 homicidios en cuatro departamentos), Nariño 1927 (12) y las mujeres de Magdalena 1924 y Nariño 1929, que son cero. Las cifras están en `dane_muertes_violentas_1915_1930_departamento_sexo.csv`.
   - `department_deaths_clean_v06`: Bolívar 1931 tiene 5.000 muertes, probable estimación. El anuario de ese año da 3.545, pero es una copia exacta de 1930, así que no sirve para corregirla.
