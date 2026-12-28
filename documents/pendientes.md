# Pendientes del proyecto

Estado al 24 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Explicar la diferencia con Salas en la inscripción tardía.** De Salas se deducen ~108.200 muertes de la guerra inscritas después de 1939; en el registro hay entre 42.600 y 72.400 (script 113, sección 4.4 del informe). Hace falta el libro. Si 1951 y 1952 son un hueco de los datos, faltan además unas 700.
2. **Volver a correr `code/60_build_mortality_database.R`.** El 24 de diciembre se corrigieron las muertes de Caquetá de 1961 (2.272 → 1.025) y 1962 (2.560 → 1.198) en la serie departamental `v06` y en su variante `_split`. Solo cambia `mortalidad_colombia_fuentes.csv.gz`, que todavía trae las cifras viejas como no elegidas. La base principal y los scripts 53 y 65 usan para esos años la fila de intendencias y comisarías, que no tenía el error.
3. **Actualizar la cifra de España 1940–42 en los otros documentos.** El informe da ahora 65.000 muertes violentas (60.000–69.000), 40.000 hombres de más por hambre y 27.000–56.000 en la posguerra (script 118). `estado_proyecto_2026-12.md` y `revision_literatura_demografia_historica_espana.md` todavía citan 61.000, 44.000 y 23.000–53.000.

## Datos

1. **España 1951 y 1952 (límite, sin explicación).** Las muertes de guerra casi desaparecen en esos dos años. La búsqueda del 24 de diciembre en los volúmenes del INE y en las normas del Registro Civil no encontró la causa; está en las notas del script 111. Tampoco pasaron en bloque a una causa no violenta. Queda por mirar: el BOE de 1950–53 y Salas (1977).

## DANE (repositorio `dane_biblioteca`)

Estado al 24 de diciembre de 2026. Los índices de todos los PDF descargados están catalogados.

1. **Descargar los PDF que faltan (unos 170).** El servidor de la biblioteca del DANE corta la conexión desde los scripts. El boletín 183 se pudo bajar a mano desde el navegador.
