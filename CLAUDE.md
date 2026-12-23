# Instrucciones para trabajar en este repositorio

Responder en español. Leer primero el [README](README.md) (los cuatro proyectos, la tabla de scripts y los datos) y [documents/pendientes.md](documents/pendientes.md) (qué falta por hacer).

## Una sesión para cada cosa

| Sesión | Qué hace | Qué no hace |
|---|---|---|
| Modelamiento e informes | Estimadores, validación e informes de todos los países, España incluida | Transcribir datos |
| Datos | Recoger, transcribir, verificar y catalogar datos de Colombia y España | Modelos y cambios en los informes |
| DANE PDFs | La biblioteca del DANE, en otro repositorio: `C:\Users\kikep\gits\dane_biblioteca` (plan en su `docs/PLAN_MAESTRO.md`) | Poner sus scripts aquí |

Si una sesión de datos encuentra algo que afecta a un informe, lo anota en `documents/pendientes.md`.

## Cómo correr los scripts

- Usar R 4.5.2: `"/c/Program Files/R/R-4.5.2/bin/Rscript.exe" code/<script>.R`, desde la raíz del proyecto. `Rscript` no está en el PATH, y solo esa versión tiene `colmaps`, que `code/00_setup.R` necesita.
- No pasar acentos dentro de `Rscript -e` desde Git Bash: R se cierra. Escribir un archivo de script.
- Los informes se escriben en Markdown y se convierten a HTML con `quarto pandoc archivo.md -s --embed-resources -o archivo.html`.

## Dónde va cada cosa

- Datos, documentos fuente y entregables van en la carpeta principal, `C:\Users\kikep\gits\colombia_homicidios`. No deben quedar solo en una copia de `.claude/worktrees/`.
- Casi todo `data_input/` está fuera de git. Se versionan `data_input/reference/`, `data_input/historical/`, `data_input/conflict/` y `data_input/README.md`. Una copia de trabajo no tiene los datos sin versionar: hay que leerlos de la carpeta principal.
- Los volúmenes del INE de España y las lecturas intermedias están en `data_input/spain_mortality/` de la carpeta principal. `D:/data/spain_mortality` es una copia vieja. No usar discos externos para corridas largas.
- Los PDF de la biblioteca del DANE están en `D:/data/colombia/dane_pdfs`.
- Cuando cambie un informe, copiar su HTML a `G:\My Drive\00_Research Projects\colombia_homicidios_municipales\reportes_html`. La versión oficial es la de `documents/`.

## Scripts y datos nuevos

- Buscar el primer número libre en `main` y en las ramas abiertas antes de crear un script. En diciembre de 2026 está usado hasta el 112. El 104 está repetido (`104_spain_hmd_check.R` y `104_spain_prison_deaths_war_causes.R`).
- Cada script nuevo lleva una fila en la tabla del README.
- Cada archivo nuevo de `data_input/reference/` lleva su `_notes.md`: fuente y página, comprobaciones, correcciones y límites.
- En las transcripciones, comprobar cada fila y columna contra los totales impresos, y parar el script si algo no cuadra. Si solo discrepa un total, se conserva la celda impresa. Si la fila y la columna indican el mismo valor distinto, se usa ese y se anota el impreso.

## Git

- Trabajar en una rama y llegar a `main` con un pull request. `gh` tiene la sesión iniciada.
- Hacer commit, subir o fusionar solo cuando el usuario lo pida.
- No dejar cambios sin commit al cerrar una sesión: avisar de ellos.

## Costo

Para tareas mecánicas (catalogar archivos, correr scripts, regenerar HTML, extraer tablas) basta un modelo más barato, como Sonnet con esfuerzo medio. El modelo caro es para diseño, juicio y análisis.
