# Pendientes del proyecto

Estado al 31 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Explicar la diferencia con Salas en la inscripción tardía.** De Salas se deducen ~108.200 muertes de la guerra inscritas después de 1939; en el registro hay entre 42.600 y 72.400 (script 113, sección 4.4 del informe). La diferencia está sobre todo en sus ejecuciones y homicidios: faltan al menos 22.700, frente a 13.000 heridas de guerra (script 139, sección 4.6). Hace falta el libro (*Pérdidas de la guerra*, Planeta, 1977): el cuadro por provincia de ejecuciones en zona gubernamental, si los de zona nacional incluyen la posguerra (parece que sí) y cómo contó las inscripciones tardías. Según Wikipedia, Salas volvió a publicar las tablas en *Los fusilados en Navarra en la guerra de 1936* (1983). Si 1951 y 1952 son un hueco de los datos, faltan además unas 700.
2. **Artículo de la validación en América:** lo que falta está en la sección 8 del [informe](reporte_validacion_internacional.md).
3. **La completitud del script 42 puede ser alta en 1958-1985.** Al estimar la cobertura de los censos (script 131), la de 1969-1977 a los 10-49 años sale en 0,78 en hombres y 0,75 en mujeres, frente a 0,92 y 0,94 en el 42. Ninguna variante pasa de 0,82. Si es así, faltan muertes no violentas en esos años (18 % en hombres y 26 % en mujeres a esas edades) y las violentas corregidas con theta 0,47 subirían un 8 % y un 11 %. No cambiar el 42 todavía: WPP 2024 y el método empírico dan valores altos, y la primera prueba independiente no respalda del todo al 131. La orfandad materna de la encuesta de hogares de 1978 (cuadro 52 de NRC 1982, transcrito en [las notas](notas_nrc1982_capitulo_mortalidad.md)) da para las mujeres de 25 a 60 o 65 años, en 1965-1966, entre 2 % y 6 % más mortalidad que el 42 y entre 6 % y 9 % menos que el 131. NRC descarta sus fechas posteriores a 1966, así que no dice nada de 1969-1977.
   - **En espera:** extracto del censo de 1985 en IPUMS International (variable `MORTMOT`, si la madre sigue viva, preguntada a todas las personas), que el usuario va a pedir. Mediría la mortalidad de las mujeres adultas hacia 1971-1978. Guardarlo en `data_input/micro/ipums_co1985/` de la carpeta principal, sin subirlo a git. Ningún otro censo de Colombia tiene esa variable en IPUMS.
   - **Al recibirlo:** revisar la calidad (falta de respuesta, y si la proporción con madre viva baja con la edad; el módulo se aplicó en una muestra ampliada), estimar la mortalidad y compararla con el 42, el 131 y WPP.
4. **La mortalidad nacional de 1-4 años de 1951-1964 es un mínimo.** En el script 42 es casi siempre igual a la registrada, pero Bolívar y Magdalena registran cerca de la mitad de lo esperable. Las unidades del script 133 suman 7 % más que la nacional en menores de 5. Decidir si se sube la nacional.
5. **Repetir el script 20 (modelos municipales) con la completitud corregida.** El 31 de diciembre los scripts 10, 18 y 33 pasaron a usar la población escalada a WPP. El 20 usa la completitud del 18 como variable y no se ha vuelto a correr. El 15 sí (mismo resultado), pero da avisos de convergencia: revisarlo a la vez. Prioridad baja: añadir la completitud casi no mejora ese modelo.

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
