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
6. **Aplicar los intervalos corregidos al modelo de Colombia** (`code/65`), con `intl_widen()` de `code/70` (escala logit, total nacional conocido: b = 0,104). Afecta a los años sin homicidios antes de la serie (1915–22). Calibración y límites en la sección 6.10 del [informe de validación](reporte_validacion_internacional.md); lo que falta para el artículo, en su sección 8.

## Datos

1. **España 1951 y 1952 (límite, sin explicación).** Las muertes de guerra casi desaparecen en esos dos años. La búsqueda del 24 de diciembre en los volúmenes del INE y en las normas del Registro Civil no encontró la causa; está en las notas del script 111. Tampoco pasaron en bloque a una causa no violenta. Queda por mirar: el BOE de 1950–53 y Salas (1977).

## DANE (repositorio `dane_biblioteca`)

Estado al 24 de diciembre de 2026. Los índices de todos los PDF descargados están catalogados.

1. **Descargar los PDF que faltan (unos 170).** El servidor de la biblioteca del DANE corta la conexión desde los scripts. El boletín 183 se pudo bajar a mano desde el navegador.
