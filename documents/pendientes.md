# Pendientes del proyecto

Estado al 24 de diciembre de 2026. Al terminar un punto, borrarlo de aquí. Lo que falta en el análisis de España, por orden de importancia, está además en la sección 8 del [informe](reporte_prueba_ciega_estimador_espana.md).

## Modelamiento e informes

1. **Volver a correr los scripts 87, 91, 93, 97 y 99.** Sus datos de entrada tienen celdas corregidas en diciembre de 2026. Después, actualizar las cifras del informe de España que cambien. Las correcciones están en las notas de cada archivo de `data_input/reference/`.
2. **Revisar la sección 4.4 del informe de España (inscripción tardía).** Supone entre 29.500 y 100.500 muertes de la guerra inscritas como violentas después de 1946. Los datos nuevos:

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
3. **Corregir la explicación de Lugo en la sección 5.1.** El informe dice que estamos por encima de Salas en Lugo probablemente por las ejecuciones de la zona republicana. Lugo estuvo en la zona nacional desde el comienzo de la guerra.
4. **Actualizar lo que el informe de España da por no transcrito.** Las secciones 2 y 8 piden la tabla XXIII (provincia, sexo, edad y causa) y otras tablas que ya están en `data_input/reference/`: ver los scripts 100 a 112. Con la tabla XXIII se puede precisar R en 1939–40, el primer punto de la sección 8.

## Datos

1. **Decidir si se versionan los tres archivos `mse_*` de `data_input/conflict/`** (unos 600 KB). Los usan los modelos y solo están en un equipo. `data_input/README.md` dice que esa carpeta está versionada, pero solo lo están los dos archivos `verdata_*`.
2. **Decidir qué hacer con `data_input/reference/LAMBdA_documentation.pdf`** (17 MB), sin versionar en la carpeta principal.
3. **Añadir 1951–1979 a la figura de disponibilidad de España** (`94b`), que termina en 1950.
4. **España 1951 y 1952:** no se sabe por qué casi desaparecen las muertes de guerra en esos dos años. Los volúmenes del INE no lo explican.

## DANE (repositorio `dane_biblioteca`)

Estado al 24 de noviembre de 2026, sin volver a comprobar:

1. Faltan por catalogar 785 de los 945 PDF con índice extraído.
2. El script de descargas terminó con error en la última corrida (23 de noviembre), aunque no quedó ninguna descarga fallida.
3. La tarea nocturna de Claude `dane-descargas-inventario` está pausada. Decidir si se reactiva.
