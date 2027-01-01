# Mortalidad registrada en Colombia, 1915-2025 (fase 1)

Defunciones **registradas** (no ajustadas, no imputadas) por causa (todas, homicidio), sexo (total, hombres, mujeres) y
nivel geográfico (nacional, departamental, municipal), sin edad todavía. Generado por `code/60_build_mortality_database.R`
a partir de los archivos ya extraídos del proyecto.

## Archivos

| archivo | contenido |
|---|---|
| `mortalidad_colombia.csv.gz` | una fuente por celda (la mejor, según la prioridad de abajo) |
| `mortalidad_colombia_fuentes.csv.gz` | todas las fuentes sin armonizar, mismas columnas más `elegida` (TRUE = la fila pasó a la tabla 1) |
| `poblacion_colombia.csv.gz` | denominadores: proyecciones y retroproyecciones DANE, y totales censales |
| `unidades_colombia.csv` | cada nombre de unidad encontrado en cada fuente, su cod y la convención territorial |
| `verification.csv`, `verificacion_nacional_vs_departamentos.csv`, `verificacion_cobertura_inventario.csv` | controles |

## Columnas de `mortalidad_colombia.csv.gz` y `_fuentes`

| columna | definición |
|---|---|
| nivel | `nacional`, `departamental`, `municipal` |
| cod | DIVIPOLA: `00` nacional, 2 dígitos departamento, 5 dígitos municipio. `TN` = intendencias y comisarías agrupadas; `TN_I` / `TN_C` = solo intendencias / solo comisarías (así publicadas en 1938-39 en los homicidios de col_gap). Vacío (NA) solo para jurisdicciones de Policía que no son un departamento y para municipios de col_gap sin emparejamiento único; `unidad` siempre está llena |
| unidad | nombre de la unidad (departamentos y municipios con el nombre actual de DIVIPOLA) |
| anio | año de registro (EEVV: año de registro; las demás fuentes, el año que publican) |
| causa | `todas` = todas las causas; `homicidio` (definición abajo) |
| sexo | `total`, `hombres`, `mujeres` |
| edad | `total` en esta fase |
| def_registradas | defunciones registradas tal como las publica la fuente |
| fuente_id | clave en `documents/inventory/fuentes.csv` |
| archivo | archivo de origen, relativo a la raíz del proyecto |
| calidad | `observada`; `imputada_por_la_fuente` (la transcripción marca cifras copiadas del año anterior, estimadas o completadas por la fuente); `deducida` (homicidios de Valle 1959 y Tolima 1961: la cifra no está impresa, sale de una resta); `corregida` no se usa en esta fase |
| cobertura | `completa` o `parcial`: la fuente marca subregistro (cuadro 2 del Registro 1970-1978: `*`, `**`; notas DANE de col_gap), cubre solo parte de las unidades, el año es corto (EEVV 1979), el concepto difiere, o la fila de sexo no suma el total de su fuente |
| nota | avisos: marcas de la fuente, límites territoriales históricos, sexo no registrado, etc. |
| elegida | (solo en `_fuentes`) TRUE si la fila está en la tabla 1 |

## Prioridad de fuentes

Por (nivel, unidad, año, causa) se elige **una** fuente para todo el grupo total/hombres/mujeres, en este orden:
1. EEVV microdatos 1979-2025 (`dane_eevv`). El año 1979 (año corto: 110 400 defunciones frente a 135 925 del Registro) se degrada por debajo de cualquier otra fuente, salvo en homicidio departamental (la única alternativa es la Policía, parcial). Los microdatos de 1979-1981 dan a Caquetá el código de departamento 83, que no existe en DIVIPOLA; `code/02` lo pasa a 18 (los códigos de municipio son los mismos). En todas las causas de 1979, Caquetá no tiene fila departamental: sus muertes están dentro de `TN`, que viene del Registro.
2. Registro de defunciones 1970-1978: cuadro 2 (por sección y sexo, 1970-1984) y cuadro 1 (total nacional 1915-1984).
3. Estadística vital 1958-1960 (cuadros departamental y municipal) y anuarios 1965-1967 y 1968-1969 (fila `all` = todas las edades).
4. Boletines 1951-1953 y 1961-1967 (municipal), anuario de 1944 (1940-1944, nacional y por sección), col_gap (transcripciones de los anuarios) y anuarios 1915-1931, en ese orden: defunciones nacionales, departamentales (archivo `_split` cuando la unidad aparece por separado, `_aggregated` para los años con intendencias y comisarías agrupadas), municipales; homicidios departamentales 1923-1965 (los de Bogotá 1934-1961, de los anuarios de la ciudad) y, en algunos departamentos, 1966-1977 (anuarios departamentales).
5. OMS (totales nacionales por sexo, 1953-2023). 6. LAMBdA (suma de edades, 1926-2015, solo todas las causas). 7. Policía Nacional (homicidios, 1962-2002). 8. Suma nacional de los homicidios departamentales de col_gap (parcial; solo cuando no hay nada mejor).

Reglas: (a) una celda tiene una sola fuente: nunca se combinan fuentes dentro de un grupo; (b) si la ganadora solo trae total y una fuente inferior trae sexos con **exactamente el mismo total**, se usa esa (es la misma cifra publicada; la nota lo dice); (c) si los sexos de una fuente no suman su total se conserva el total y las filas de sexo quedan `parcial` con nota; (d) en años con unidades agrupadas, ver convención territorial.

## Convención territorial

Departamentos de la Constitución de 1991 más Bogotá D.C. Las fuentes que publican las intendencias y comisarías agrupadas (Registro 1970-1978 cuadro 2, anuarios 1965-1967, Estadística vital 1958-1960, col_gap en años agrupados) conservan una unidad `Intendencias y comisarías (agrupadas)` con cod `TN`; no se reparten. Para col_gap se usa el archivo `_split` cuando la unidad existe por separado y el `_aggregated` para los años agrupados, nunca los dos para la misma unidad-año: en un año, las unidades separadas pasan a la tabla 1 solo si su suma coincide con el agregado `TN`; si no coincide, se usa `TN` y las unidades separadas quedan solo en `_fuentes` (`elegida` FALSE). En 1958-1960 las sumas municipales por departamento se usan solo para las unidades que el cuadro departamental publica por separado.
Los límites son los de la época: Caldas incluye Quindío y Risaralda hasta 1966, Bolívar incluye Córdoba y Sucre antes de 1952 y Sucre hasta 1966, Magdalena incluye Cesar (y La Guajira hasta 1963), Cundinamarca incluye Bogotá hasta 1955, etc. Ver `nota` y `unidades_colombia.csv`. No se reconstruyen los límites actuales.

## Definición de las causas

- `todas`: todas las defunciones no fetales registradas por la fuente.
- `homicidio` en las EEVV: código 101 de la Lista 105 Colombia de DANE (agresiones; CIE-9 E960-E969 hasta 1997, CIE-10 X85-Y09 desde 1998), igual que `dx_h` en `code/02_summarise_deaths.R` y `dx_homicide` en `code/11_shared_dataset.R`. No incluye intención indeterminada (102) ni intervención legal (103).
- Homicidio en otras fuentes: el que publica cada una (OMS: agresiones; col_gap 1923-1965: homicidios de los anuarios, con las excepciones de 1943-1945, años en que la fuente es `muertes violentas accidentales`, marcados parcial; anuarios departamentales 1966-1977: causa 148, homicidio e intervención legal; las muertes de la causa 149, en las que se ignora la intención, no se suman y van en la nota; Policía: homicidios registrados por la Policía, no del registro civil).
- Las EEVV son por **lugar de ocurrencia** de la defunción; el Registro y los anuarios, por la sección donde se registró; no es residencia.
- Las EEVV incluyen defunciones de sexo no registrado en el total (nota); el subregistro del Caribe antes de 1998 no se corrige.

## Cobertura de la tabla 1 (años presentes por nivel y causa)

| nivel | causa | años | n años | filas | años sin ninguna fila dentro del rango |
|---|---|---|---|---|---|
| nacional | homicidio | 1915-2025 | 92 | 262 | 1916, 1917, 1918, 1919, 1920, 1921, 1922, 1925, 1926, 1932, 1933, 1934, 1935, 1937, 1941, 1942, 1943, 1944, 1945 |
| nacional | todas | 1915-2025 | 111 | 307 | ninguno |
| departamental | homicidio | 1915-2025 | 100 | 6605 | 1916, 1917, 1918, 1919, 1920, 1921, 1922, 1925, 1926, 1932, 1933 |
| departamental | todas | 1915-2025 | 111 | 8122 | ninguno |
| municipal | homicidio | 1979-2025 | 47 | 149580 | ninguno |
| municipal | todas | 1924-2025 | 71 | 202899 | 1933, 1934, 1937, 1938, 1939, 1940, 1941, 1942, 1943, 1944, 1945, 1946, 1947, 1948, 1949, 1950, 1954, 1955, 1956, 1957, 1968, 1969, 1970, 1971, 1972, 1973, 1974, 1975, 1976, 1977, 1978 |

## Fuentes cargadas (tabla `_fuentes`)

| variante | fuente_id | años | filas | filas elegidas |
|---|---|---|---|---|
| ane_57 | dane_anuarios | 1957-1957 | 51 | 0 |
| ane_5864 | dane_anuarios | 1958-1964 | 408 | 3 |
| ane_6567 | dane_anuarios | 1965-1967 | 198 | 198 |
| ane_6869 | dane_anuarios | 1968-1969 | 192 | 192 |
| ane_d23 | dane_anuarios | 1923-1931 | 513 | 0 |
| ane_d43 | dane_anuarios | 1943-1944 | 90 | 90 |
| ane_h15 | dane_anuarios | 1915-1930 | 285 | 81 |
| ane_h15n | dane_anuarios | 1915-1930 | 21 | 21 |
| ane_h50 | dane_anuarios | 1950-1961 | 7 | 7 |
| ane_h66 | dane_anuarios | 1966-1977 | 30 | 30 |
| ane_hbog | dane_anuarios | 1925-1961 | 57 | 45 |
| ane_n15 | dane_anuarios | 1915-1931 | 37 | 10 |
| ane_n40 | dane_anuarios | 1940-1944 | 15 | 12 |
| ane_t66 | dane_anuarios | 1966-1975 | 11 | 0 |
| bol_mun | dane_boletines | 1961-1967 | 18735 | 18735 |
| bol_mun51 | dane_boletines | 1951-1953 | 1578 | 1578 |
| eevv | dane_eevv | 1979-2025 | 308712 | 308619 |
| gap_dep | dane_anuarios | 1915-1984 | 4252 | 2266 |
| gap_hom | dane_anuarios | 1923-1965 | 1476 | 1334 |
| gap_homsum | dane_anuarios | 1923-1965 | 91 | 27 |
| gap_mun | dane_anuarios | 1924-1960 | 32949 | 25524 |
| gap_nat | dane_anuarios | 1923-1984 | 180 | 84 |
| lambda | lambda | 1926-2015 | 228 | 6 |
| policia | policia_homicidios | 1962-2002 | 1314 | 477 |
| reg_c1 | dane_registro_def_1970_1978 | 1915-1984 | 70 | 12 |
| reg_c2 | dane_registro_def_1970_1978 | 1970-1984 | 1134 | 750 |
| vit_dep | dane_vitales_1958_1960 | 1958-1960 | 55 | 0 |
| vit_dsum | dane_vitales_1958_1960 | 1958-1960 | 165 | 120 |
| vit_mun | dane_vitales_1958_1960 | 1958-1960 | 7482 | 7482 |
| who_homicidio | who_mdb | 1953-2023 | 195 | 72 |
| who_todas | who_mdb | 1953-2023 | 147 | 0 |

## Población (`poblacion_colombia.csv.gz`)

Columnas: nivel, cod, unidad, anio, sexo (`total`, `hombres`, `mujeres`), poblacion, fuente_id, archivo, tipo (`censo`, `proyeccion`, `retroproyeccion`). Nacional 1950-2070 (suma de edades, área total) y departamental 1985-2050 de las proyecciones DANE; municipal 1985-2025 de `output/deaths_pop_munic_1985_2025.csv.gz` (DANE, retroproyecciones hasta 2017 y proyecciones desde 2018); totales censales (1905, 1912, 1918, 1928, 1938, 1951, 1964, 1973) de las transcripciones col_gap. Las proyecciones son por lugar de residencia.

## Vacíos conocidos

- Antes de 1979 no hay datos municipales salvo 1924-1936 (col_gap, con vacíos), 1951-1953 (boletines, provisionales, sin sexo y solo 10, 9 y 14 departamentos), 1958-1960 y 1961-1967 (boletines, provisionales).
- 1978 no existe en las EEVV; 1979 es un año corto.
- Homicidio departamental 1966-1978: registro civil solo en Bogotá 1966-1971, Risaralda 1972, Santander y Norte de Santander 1974-1975 y Valle 1977; en lo demás, la Policía (jurisdicciones, no departamentos; Antioquia, Cundinamarca y Valle sin su área metropolitana). Las dos fuentes no son comparables: el paso de una a otra en una misma unidad no es un cambio real.
- Las jurisdicciones de Policía sin cod (Metropolitana Bogotá, Magdalena Medio, etc.) son filas aparte: sumarlas con los departamentos del registro civil duplica muertes (por ejemplo, Bogotá 1962-1971).
- Homicidio nacional antes de 1953: total de los anuarios en 1915, 1923, 1924 y 1927-1930, total impreso en 1950, y suma de los departamentos de col_gap en los demás años; siempre parcial, salvo 1950.
- Homicidio en Bogotá 1940-1961: está incluido en Cundinamarca. No sumar las dos filas; para Cundinamarca sin Bogotá, restar. En 1936, 1938 y 1939 están separadas. En 1934, 1935, 1937, 1941-1945 y 1950 solo hay dato de Bogotá.
- Homicidio 1943-1945: no hay. Los anuarios juntan homicidios, suicidios y accidentes; esas cifras están solo en `_fuentes`, sin elegir.
- Total nacional de 1920 y 1930: se usa el del anuario, que es la suma de las edades (83 099 y 94 125); el Registro 1970-1978 da 83 999 y 94 025.
- LAMBdA y OMS se incluyen para comparar; no se verificó si LAMBdA corrige subregistro.
- Subregistro: el Registro 1970-1978 marca `*` y `**` en varios departamentos; el subregistro del Caribe en las EEVV antes de 1998 no está marcado en las fuentes y no se corrige aquí.
- Lo que no reconcilia está en `verification.csv`.

## Cómo reconstruir

Desde la raíz del proyecto: `Rscript code/60_build_mortality_database.R` (usa solo archivos ya extraídos; tarda unos minutos).
