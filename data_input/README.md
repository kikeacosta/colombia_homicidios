# Input data

## Mapa de fuentes: de dónde sale cada cosa (resumen en español)

Registro completo: `documents/inventory/fuentes.csv` (fuentes) y `documents/inventory/archivos.csv` (archivos, con uso y script);
`output/tables/data_catalog_files.csv` trae el sha256 y el estado en git. Los PDF están en `dane_pdfs/`, no se versionan y se bajan de
`https://biblioteca.dane.gov.co/media/libros/<nombre>.PDF`. Desde el 2026-11-24 `dane_pdfs/` guarda solo los PDF de los que salen
datos extraídos (19); la colección completa (952 PDF, entre ellos los anuarios 1915-1931 de las series `col_gap_analysis_*`) está en
el proyecto `dane_biblioteca`, en `D:\data\colombia\dane_pdfs` y en las releases de su repositorio en GitHub.

| Carpeta o archivo | Qué es | Fuente y PDF de origen |
|---|---|---|
| `micro/` | defunciones no fetales 1979-2025, un archivo por año | DANE, Estadísticas Vitales (microdatos.dane.gov.co); diccionarios en `documents/metadata/` |
| `DANEpop/` | población municipal por área, sexo y edad simple 1985-2042 | DANE, proyecciones (xlsx) |
| `lifetables/tablas_utf8.txt`, `reference/dane_lifetables_nmx_1985_2020.csv` | tablas abreviadas nacionales y departamentales 1985-2020 | `dane_pdfs/estudios/estudios_postcensales_08.pdf` |
| `historical/col_gap_analysis_1920_1985_*.csv` | muertes, homicidios y población 1905-1985 (nacional, departamental, municipal) | transcripciones de los anuarios `LD_70104_*` (1915-1931, en la colección `dane_biblioteca`, no aquí) y `LD_70106_1968_1969` y de boletines `BOL_*`. El 28 de diciembre de 2026 se corrigieron los sexos de siete departamentos-año de 1943-1944 en `department_deaths_clean_v06` y el nacional de esos años en `national_deaths_clean_v03`; ver `code/historical/README.md` |
| `historical/dane_vitales_1958_1960_*.csv` | población y estadística vital departamental y municipal 1958-1960 | `dane_pdfs/vitales/LD_558_1958_1960_EJ_2.pdf` |
| `historical/dane_defunciones_1968_1969_*.csv` | defunciones por sexo y edad, 31 secciones | `dane_pdfs/anuarios/LD_70106_1968_1969_EJ_3.pdf` |
| `historical/dane_defunciones_1970_1978_*.csv` | cuadros 1, 2, 3, 6, 10 y 11 | `dane_pdfs/vitales/LD_8789_1970_1978_EJ_3.pdf` |
| `historical/dane_defunciones_1923_1931_departamento_sexo_edad.csv` (y `dane_defunciones_1915_1931_support`) | defunciones por departamento, sexo y edad (21 grupos), 1923-1931. Mirar siempre `data_flag`: `repeated_from_<año>` = la fuente copia las cifras de otro año (Bolívar 1926 y 1931; Tolima 1926 y 1927); `age_not_reported` = todas las muertes figuran sin edad y las edades van vacías; `partial_year` = Bolívar 1925, tres trimestres. Los totales nacionales incluyen las cifras repetidas. Huila 1929 incluye Caquetá. En 1927, Boyacá y Santander difieren de `department_deaths_clean_v06`, que usa los totales revisados en los anuarios de 1928 y 1929. En `_support`: celdas corregidas (`corrected_cells.csv`), lo que no cuadra en la fuente y las comparaciones con `v06` y con la serie de homicidios `v02` | anuarios `LD_70104_1915`, `LD_70104_1918_1923` (1923), `LD_70104_1923_24` (1924), `LD_70104_1925`, `LD_70104_1924_1926` (1926), `LD_70104_1927`, `LD_70104_1928`, `LD_70104_1929`, `LD_70104_1930_EJ_2` y `LD_70104_1931_EJ_2`, en la colección `dane_biblioteca`, no aquí; script `R/dane_defunciones_1915_1931.R` de `dane_biblioteca` |
| `historical/dane_defunciones_1915_1931_nacional_edad.csv` | defunciones nacionales por edad 1915-1931; por sexo solo en 1915 y 1923-1931. Los grupos reales de 1915 son 3-5, 6-10, 11-15…, aunque los anuarios posteriores los rotulan 3-4, 5-9, 10-14… (columna `note`); puede pasar lo mismo en 1916-1919. En 1915-1919 los 70-79 van juntos. En 1915 el 41 % de las muertes no tiene edad | anuarios `LD_70104_1927` (p. 216 del PDF), `LD_70104_1928` (p. 221) y `LD_70104_1931_EJ_2` (p. 128); el sexo, de los cuadros de cada año; mismo script |
| `historical/dane_muertes_violentas_1915_1930_nacional_sexo_edad.csv` y `historical/dane_muertes_violentas_1915_1930_departamento_sexo.csv` | suicidios, homicidios, infanticidios, otras violencias, muertes violentas de causa desconocida y total del capítulo de causas externas: nacional por sexo y edad (1915, 1923, 1924 y 1927-1930) y por departamento y sexo (los mismos años sin 1923). No es el capítulo completo, salvo en el cuadro nacional de 1915. Cada año faltan departamentos: `no_cause_data` (sin datos, celdas vacías), `second_half_only` (Antioquia 1915) y `zero_homicides_not_credible` (cero homicidios con 100 o más muertes violentas). No usar como suicidios los números 155-163 de 1915, 1923 y 1924: incluyen cientos de menores de un año, y en 1923-1924 la fuente ni siquiera rotula así los 155-162 (`group` = `suicide or accident`) | anuarios `LD_70104_1915`, `LD_70104_1918_1923` (1923), `LD_70104_1923_24` (1924), `LD_70104_1925`, `LD_70104_1924_1926` (1926), `LD_70104_1927`, `LD_70104_1928`, `LD_70104_1929`, `LD_70104_1930_EJ_2` y `LD_70104_1931_EJ_2`, en la colección `dane_biblioteca`, no aquí; script `R/dane_defunciones_1915_1931.R` de `dane_biblioteca` |
| `historical/dane_defunciones_1943_1944_*` | defunciones por sección del país, sexo, edad (18 grupos; «1-11 months» no incluye «under 1 month») y 18 capítulos de causas, 1943-1944; `chapter` 0 = todas las causas. El capítulo XVII junta homicidios, suicidios y accidentes: no es una serie de homicidios. En 1944 incluye 2.855 menores de un mes, probable clasificación errónea de la fuente (`_support/implausible_values.csv`): excluirlos para usar las muertes violentas de ese año. Las 27 celdas en blanco, cortadas o mal impresas que se dedujeron de los totales están en `_support/corrected_cells.csv`, y lo que no cuadra en la fuente, en `source_inconsistencies.csv` | anuarios `LD_70104_1943_EJ_2` (cuadro 26) y `LD_70104_1944_EJ_2` (cuadro 31), en la colección `dane_biblioteca`, no aquí; script `R/dane_defunciones_1943_1944.R` de `dane_biblioteca` |
| `historical/dane_defunciones_1940_1944_nacional_sexo_edad.csv` | defunciones nacionales por sexo y edad 1940-1944, como están impresas. En 1944 los hombres de 35-39 y 60-69 difieren en unas 300 muertes, en sentidos opuestos, de la suma de los cuadros por causa | anuario `LD_70104_1944_EJ_2` (cuadro 32); mismo script |
| `historical/dane_defunciones_1957_enero_septiembre_secciones_sexo_edad.csv` (y `dane_defunciones_1957_support`) | defunciones por sección del país, sexo y edad de **enero a septiembre** de 1957, no del año: no se conoce ningún cuadro del año completo. Cubre el 74 % de las muertes de 1957, entre el 68 % (Chocó y Huila) y el 81 % (Boyacá), ver `_support/share_of_year_covered.csv`. No comparar sin ajustar con otros años. Los menores de 1 año van desglosados (cinco grupos) y 1 y 2-4 por separado, a diferencia de `dane_defunciones_1958_1964_*`. Bogotá va dentro de Cundinamarca. Trece cifras mal impresas se dedujeron de los totales (`_support/corrected_cells.csv`) | boletín `BOL_82_1958-55` (pp. 6-7), en la colección `dane_biblioteca`, no aquí; script `R/dane_defunciones_1957.R` de `dane_biblioteca` |
| `historical/dane_defunciones_1957_estimacion_secciones_sexo_edad.csv` (y `dane_defunciones_1957_estimacion_support`) | **estimación, no dato publicado** (en la base de mortalidad por edad, `calidad = estimada_en_parte`): defunciones por sección del país, sexo y edad, 1957, año completo, en los grupos de edad de `dane_defunciones_1958_1964_*`. Las filas `status = estimated` (5 años y más, y edad no especificada, por sección) suman a enero-septiembre 22.305 muertes cuya edad por sección se estimó; las columnas `*_estimated` dicen cuántas en cada celda. Las filas `published` son del año completo publicado. Cuadra con los totales de cada sección y con las edades nacionales. Método, supuestos y prueba en `_support/LEEME.md`; en celdas de menos de 50 muertes el error puede ser grande | las tres tablas de 1957 de esta sección y `department_deaths_clean_v06`; script `R/dane_defunciones_1957_estimacion.R` de `dane_biblioteca` |
| `historical/dane_defunciones_1957_menores_5_secciones_sexo_edad.csv` | defunciones de menores de 5 años por sección del país, sexo y edad (siete grupos), 1957, año completo. La fuente marca como deficientes los datos de Bolívar, Córdoba y Magdalena | anuario `LD_70104_1957_EJ_2` (cuadro 51); mismo script |
| `historical/dane_defunciones_1957_nacional_zona_sexo_edad.csv` | defunciones nacionales por zona (`urban`, `rural`, `total`), sexo y edad, 1957, año completo; los totales coinciden con `department_deaths_clean_v06` | anuario `LD_70104_1957_EJ_2` (cuadro 50); mismo script |
| `historical/dane_defunciones_1958_1964_*` | defunciones por sección del país, sexo y edad 1958-1964, en el formato de 1965-1967. Bogotá va dentro de Cundinamarca en 1958, 1959 y 1961; no usar sin revisar Caldas, Tolima y Boyacá 1960, mujeres de 85 y más (`_support/implausible_values.csv`) | boletines `BOL_98_1959-57` (1958) y `BOL_121_1961-61` (1959) y anuarios `LD_70104_1960_EJ_3` a `LD_70104_1963_EJ_3` y `LD_70104_1964_EJ_2` (en la colección `dane_biblioteca`, no aquí); script `R/dane_defunciones_1958_1964.R` de `dane_biblioteca` |
| `historical/dane_defunciones_1965_1967_*` | defunciones por sección del país, sexo y edad 1965-1967 | `dane_pdfs/anuarios/LD_70104_1965_EJ_3.pdf` y `LD_70104_1966_1967_EJ_3.pdf`; script `code/historical/33` |
| `historical/dane_defunciones_municipales_1951_1953.csv` (y `_support`) | defunciones por municipio, 1951-1953, **solo el total: la fuente no separa por sexo**. Solo hay año completo para 10 departamentos en 1951 (faltan Antioquia, Atlántico, Bolívar, Boyacá y Caldas), 9 en 1952 (faltan Bolívar, Cauca, Chocó, Córdoba, Cundinamarca, Magdalena y Santander) y 14 en 1953 (faltan Cauca y Cundinamarca); sin intendencias ni comisarías, salvo Santiago y Mocoa dentro de Nariño en 1953. Los boletines son provisionales: casi todos los departamentos difieren menos del 5 % de `department_deaths_clean_v06`, pero Cauca 1951, Chocó 1951, Boyacá 1952, Bolívar 1953 y Córdoba 1953 entre el 7 y el 11 % (`_support/department_totals_printed.csv`). La fuente declara deficientes los registros de Bolívar y Magdalena en 1953. Las casillas vacías son falta de dato, no cero. Dos erratas corregidas (`misprints_in_source.csv`) y las cifras de lectura dudosa van señaladas en `flag`; revisar también `source_inconsistencies.csv` e `implausible_values.csv` | boletines `BOL_18_1952-44` (1951), `BOL_26_1953-45` y `BOL_27_1953-45` (1952), `BOL_38_1954-47` y `BOL_39_1954-47` (1953), en la colección `dane_biblioteca`, no aquí; script `R/dane_defunciones_municipales_1951_1953.R` de `dane_biblioteca` |
| `historical/dane_defunciones_municipales_1961_1967.csv` (y `_support`) | defunciones por municipio y sexo, todas las edades y menores de 1 año, 1961-1967, en el formato de `dane_vitales_1958_1960_municipal.csv`. Los boletines son provisionales: los departamentos difieren poco de los anuarios (casi siempre menos del 1 %), y en 1966-1967 coinciden en todas las edades. Bogotá va dentro de Cundinamarca en 1961, y en 1964 y 1965 solo se imprime su total. Las localidades anexadas a Bogotá y varios corregimientos no llevan código. Las 24 cifras corregidas están en `_support/misprints_in_source.csv` y señaladas en `flag`; revisar también `implausible_values.csv` | boletines `BOL_134_1962-63` (1961), `BOL_146_1963-65` (1962), `BOL_158_1964-67` (1963), `BOL_170_1965-69` (1964), `BOL_183_1966-71` (1965), `BOL_204_1968-75` (1966) y `BOL_210_1968-77` (1967), en la colección `dane_biblioteca`, no aquí; script `R/dane_defunciones_municipales_1961_1967.R` de `dane_biblioteca` |
| `historical/dane_causas_violentas_*` | defunciones por causas violentas, sexo y sección 1951-1957 | `dane_pdfs/anuarios/LD_70104_1951_1952_EJ_2.pdf` a `LD_70104_1957_EJ_2.pdf`; script `code/historical/32` |
| `historical/dane_anuarios_dept_homicidios_*` | defunciones registradas por homicidio (148) e intención ignorada (149): Bogotá 1966-1971, Santander y Norte de Santander 1974-1975, Risaralda 1972 y Valle 1977 (solo 148) | anuarios departamentales en `D:\data\colombia\dane_pdfs\anuarios\departamentales`; comprobación `code/120` |
| `historical/dane_justicia_homicidios_1970_1975_sumarios_no_son_muertes.csv` | homicidio por departamento 1970-1975 en los anuarios de Justicia. **No son muertes:** personas sumariadas (1970) o delitos en sumarios (1971-1975) | `anuarios\justicia\LD_70184_*` de la misma colección; comprobación `code/120` |
| `historical/dane_bogota_homicidios_1925_1961.csv` | defunciones registradas por homicidio en Bogotá, 1925-1961 (por sexo desde 1952). No usar 1926-1933. En 1940-1961 están dentro de Cundinamarca en la serie v02: no sumar | anuarios de Bogotá `LD_70123_*`; script `code/121`; ver sus notas |
| `historical/dane_defunciones_causas_1949_1952_nacional.csv` | defunciones por 44 causas, total nacional sin sexo ni edad, 1949-1952 | anuario `LD_70104_1951_1952_EJ_2`, p. 67 del PDF; lo usa y comprueba `code/40`; ver sus notas |
| `historical/dane_homicidios_1950_1961_nuevos.csv` (y `_support`) | homicidios: Colombia 1950 (3.227, impreso), Valle del Cauca 1959 (995) y Tolima 1961 (420), estos dos **deducidos por diferencia** | anuarios `LD_70104_1951_1952_EJ_2`, `LD_70104_1959_EJ_2` y OMS; script `code/121`; ver sus notas |
| `historical/dane_defunciones_causas_edad_1951_1952.csv` (y `_support`) | defunciones por causa (44 causas), sexo y edad, total nacional, 1951 y 1952; dos erratas corregidas y algunas celdas dudosas de mujeres de 1952 | anuario `LD_70104_1951_1952_EJ_2`, cuadros 50 y 51 (pp. 78-89 del PDF); script `code/122`; ver sus notas |
| `historical/dane_homicidios_suicidios_edad_1945_1949.csv` (y `_support`) | suicidios (causas 163-164) y homicidios (165-168) por sexo y edad, total nacional, 1945-1949; dos diferencias con los totales impresos en 1947 y suicidios por sumersión inverosímiles en 1948 | anuarios generales del DANE 1945 a 1949, cuadro «Defunciones, por causas, sexo, edad y asistencia médica»; script `code/128`; ver sus notas |
| `historical/census_tables/` | tablas de los censos 1938, 1951, 1964 y 1973 | `dane_pdfs/censos/1938/LD_771_1938_V_1.pdf`, `1951/LD_771_1951.pdf`, `1964/LD_771_1964.pdf`, `1973/LB_771_1973.pdf`; muestra de 1973: `1973/LD_1007_1973_EJ_4.pdf` |
| `historical/dane_conciliacion_1985_2005_*.csv` | tablas de vida 1985, 1993, 2005 y quinquenales, e0, mortalidad infantil, factores de ajuste y omisión de defunciones | `dane_pdfs/censos/5Mortalidad85_05.pdf` (cuadros 3.3, 3.13, 3.14 y anexos 1 a 4; scripts `code/historical/31a-d`) |
| `historical/lambda_Col_*.txt` | defunciones, población y tablas de vida | LAMBdA (documentación en `reference/LAMBdA_documentation.pdf`) |
| `historical/Homicidio 1962-2002 por depto de Policía_v1.xlsx` | homicidios por departamento de Policía | Policía Nacional |
| `reference/dane_proyecciones_*` | población por área, sexo y edad simple: nacional 1950-2070 y departamental 1985-2050 | DANE, proyecciones (base censo 2018); extraídas de `dane_pdfs/censos/*.xlsx` con `code/historical/34` |
| `reference/who*`, `who_mdb/` | homicidios y causas por edad y sexo 1953-1977 | OMS, Mortality Database |
| `reference/wpp2024_*`, `251208_MortalityCrises.zip` | población, fecundidad, tablas de vida y mortalidad por crisis | Naciones Unidas, WPP 2024 |
| `reference/unigme2024_*`, `nrc1982_*`, `trussell_*`, `coale_demeny_*`, `romero_meisel_2019_*` | mortalidad en la niñez, tablas de vida de 1982, modelos y muertes violentas 1945-1969 | UN IGME 2024; National Research Council 1982; Manual X (paquete `u5mr`); Romero-Prieto y Meisel-Roca 2019 |
| `census_raw/`, `reference/undata_*` | censos 1951-2018 por edad y sexo; nacidos en el extranjero | UNdata |
| `migration/*.xlsx` | stock de migrantes por edad y sexo | UN DESA, International Migrant Stock 2020 y 2024 |
| `migration/dane_internal/bol314_*.csv` | migración interdepartamental 1964-1973 (cuadros 6, 10-15) | `dane_pdfs/boletines/BOL_314_1977-141.pdf`; script `code/historical/29` |
| `migration/dane_internal/epc07_*.csv` | saldo neto migratorio y migración a 5 años, censo 2005 | `dane_pdfs/estudios/estudios_postcensales_07.pdf`; script `code/historical/28` |
| `conflict/`, `ucdp/` | homicidios del conflicto 1985-2018; eventos georreferenciados | JEP-CEV-HRDAG; UCDP GED 25.1 |
| `reference/DIVIPOLA-*.csv` | códigos de municipios | DANE, DIVIPOLA |

### PDF de `dane_pdfs/` y qué se sacó de cada uno

Solo están los PDF de los que salen datos del proyecto. Los demás (sin extraer, o fuente de las series
`col_gap_analysis_*`) se sacaron el 2026-11-24 y siguen en la colección `dane_biblioteca`.

| PDF | Contenido | Extraído a |
|---|---|---|
| `censos/1938/LD_771_1938_V_1.pdf`, `1951/LD_771_1951.pdf`, `1964/LD_771_1964.pdf`, `1973/LB_771_1973.pdf` | resúmenes de los censos | `historical/census_tables/` |
| `censos/1973/LD_1007_1973_EJ_4.pdf` | muestra de avance del censo de 1973 | `historical/census_tables/census_1973_muestra_*.csv` |
| `censos/5Mortalidad85_05.pdf` | conciliación censal, mortalidad 1985-2005 | `historical/dane_conciliacion_1985_2005_*.csv` |
| `vitales/LD_558_1958_1960_EJ_2.pdf` | estadística vital 1958-1960 | `historical/dane_vitales_1958_1960_*.csv` |
| `vitales/LD_8789_1970_1978_EJ_3.pdf` | registro de defunciones 1970-1978 | `historical/dane_defunciones_1970_1978_*.csv` |
| `anuarios/LD_70104_1951_1952_EJ_2.pdf`, `1953_EJ_2`, `1954_EJ_2`, `1955_EJ_2`, `1957_EJ_2` | anuarios generales de estadística | `historical/dane_causas_violentas_dept_1951_1964.csv` |
| `anuarios/LD_70104_1965_EJ_3.pdf`, `LD_70104_1966_1967_EJ_3.pdf` | anuarios generales de estadística | `historical/dane_defunciones_1965_1967_secciones_sexo_edad.csv` |
| `anuarios/LD_70106_1968_1969_EJ_3.pdf` | anuario demográfico 1968-1969 | `historical/dane_defunciones_1968_1969_*.csv` |
| `boletines/BOL_314_1977-141.pdf` | boletín 314, migración interdepartamental | `migration/dane_internal/bol314_*.csv` |
| `estudios/estudios_postcensales_07.pdf` | estudios postcensales n.º 7 | `migration/dane_internal/epc07_*.csv` |
| `estudios/estudios_postcensales_08.pdf` | tablas de mortalidad 1985-2020 | `lifetables/tablas_utf8.txt` |

## Detalle (inglés)


Only `reference/`, `historical/`, `conflict/` and this file are versioned. Place the rest as below; script 01 expects
exactly the 47 files listed in `micro/`.

## micro/ (DANE EEVV, defunciones no fetales, 1979-2025)

Download from DANE's microdata catalogue, https://microdatos.dane.gov.co
(Estadísticas Vitales, Defunciones no fetales, one file per year).
Dictionaries are in `documents/metadata/`.

2024 and 2025 are the final (not preliminary) files, downloaded on 2027-01-01 from catalogue entries 878
(`BD-EEVV-Defuncionesnofetales-2024.zip`) and 915 (`BD-EEVV-Defuncionesnofetales-2025.zip`); the `.csv` of each
zip was renamed. Same layout and codes as 2023, with a few variables more, which 01 does not read. Their rows equal DANE's
published totals (275,778 and 284,254).

| file | bytes |
|---|---|
| Defun1979.txt | 4968113 |
| Defun1980.txt | 5650898 |
| Defun1981.txt | 6277838 |
| Defun1982.txt | 6195623 |
| Defun1983.txt | 6313253 |
| Defun1984.txt | 6173618 |
| Defun1985.txt | 6927728 |
| Defun1986.txt | 6585683 |
| Defun1987.txt | 6838178 |
| Defun1988.txt | 6888128 |
| Defun1989.txt | 6961343 |
| Defun1990.txt | 6960938 |
| Defun1991.txt | 7366253 |
| Defun1992.txt | 8890434 |
| Defun1993.txt | 8938368 |
| Defun1994.txt | 8934168 |
| Defun1995.txt | 9004415 |
| Defun1996.txt | 9195865 |
| Defun1997.txt | 9332447 |
| Defunciones 1998.txt | 19472282 |
| Defunciones_1999.txt | 20608162 |
| Defunciones_2000.txt | 23324715 |
| Defunciones_2001.txt | 24244415 |
| Defunciones_2002.txt | 24335638 |
| Defunciones_2003.txt | 24319617 |
| Defunciones_2004.txt | 23972210 |
| Defunciones_2005.txt | 24121859 |
| Defunciones_2006.txt | 24870190 |
| Defunciones_2007.txt | 25247079 |
| Defun_2008.txt | 36981185 |
| Defun_2009.txt | 38350992 |
| Defun_2010.txt | 42477168 |
| Defun_2011.txt | 45990164 |
| Defun_2012.txt | 47415969 |
| Defun_2013.txt | 48908425 |
| Defun_2014.txt | 49403024 |
| Defun_2015.txt | 51669592 |
| Nofetal_2016.txt | 53650053 |
| nofetal2017.csv | 36235677 |
| nofetal2018.csv | 37540563 |
| nofetal2019.csv | 35605603 |
| nofetal2020.csv | 72718654 |
| nofetal2021.csv | 89063048 |
| nofetal2022.csv | 69771386 |
| nofetal2023.csv | 65288762 |
| nofetal2024.csv | 69227659 |
| nofetal2025.csv | 71436430 |

## DANEpop/ (municipal population projections 1985-2017)

DANE, Proyecciones de población, municipal by area, sex and age:
`DCD-area-sexo-edad-proypoblacion-Mun-1985-1994.xlsx`,
`DCD-area-sexo-edad-proypoblacion-Mun-1995-2004.xlsx`,
`DCD-area-sexo-edad-proypoblacion-Mun-2005-2017_VP.xlsx`.

## ucdp/ (historical module only)

`GEDEvent_v25_1.csv` and `GEDEvent_v25_01_25_12.csv`, from
https://ucdp.uu.se/downloads/ (UCDP GED global version 25.1 and the
January-December 2025 monthly release).

## conflict/ (versioned)

`mse_national_age5_1985-2018.rds`: the JEP-CEV-HRDAG multiple-systems
estimates of conflict homicides and enforced disappearances, national, by
year, sex and 5-year age group (mean and 95 % interval over 10 replicates x
1,000 draws), summarised by `code/21_census_who_inputs.R` from the draws of
the `colombia_bereavement_pdr` repository on the Drive.
`mse_documented_dept_1985-2018.csv` and `mse_regional_age5_1985-2018.csv`:
the caches of `code/51_mse_departments.R`, the documented conflict victims by
department and year (mean of the 10 verdata replicates, version 2) and the
mean of the MSE draws by natural region, year, sex and age; the replicates
(1.5 GB) and the draws stay in that repository.

## reference/ and historical/ (versioned)

`reference/`: DIVIPOLA municipality codes (DANE, March 2026); UNdata census
tables; the WPP 2024 Colombia extracts written by `code/31_wpp_lifetables_inputs.R`
from the full WPP downloads kept outside the repository
(`wpp2024_colombia_lt_complete_1950-2100.csv`, complete life tables by sex,
estimates and medium-variant projections; `wpp2024_colombia_pop_single_age_1950-2023.csv`;
`wpp2024_colombia_pop_1jan_single_age_1950-2024.csv`, population at 1 January by
single age and sex extracted by `code/37_reconstruction_ccmpp.R`;
`wpp2024_colombia_fertility_age1.csv`, age-specific fertility 1950-2100) and the
crisis-mortality extracts of `code/26_wpp_crises_inputs.R`.
`trussell_child_mortality_coefficients.csv` (coefficients of the child
mortality multipliers k(i) and of the time reference t(i), UN 1983 Manual X,
tables 47 and 48) and `coale_demeny_child_q_by_level.csv` (q(1) … q(20) by
level of the Coale-Demeny model life tables, four families, by sex), both
taken from the R package `u5mr` 0.1.1 (archived on CRAN) and read by
`code/43_child_mortality_census1973.R`.
`romero_meisel_2019_violent_deaths_1945_1969.csv`: violent deaths by sex
1945-1969 estimated from censuses, vital records and life tables by
Romero-Prieto and Meisel-Roca (2019, *Análisis demográfico de la Violencia
en Colombia*, Cuadernos de Historia Económica 50, Banco de la República,
Cuadro 1), transcribed by hand: all violent deaths and the variant net of
the 1945-1947 level, with rates per 100,000. Their violent deaths are
homicides **plus suicides** (section 2.3 of the paper), not homicides alone;
read by `code/47_crisis_deaths.R` as a floor of the registered violent deaths
and replicated by `code/127_replicate_romero_meisel_2019.R`.
`historical/census_tables/`: population tables extracted from the 1938, 1951,
1964 and 1973 census summary PDFs by `code/historical/23_census_tables_ocr.R`
(national single ages by sex 1938, 1964 and 1973; 5-year ages by sex and
department for 1938, 1951 and 1964, the last also by zone; coverage-adjusted
population by department and zone 1973; place of birth by place of
residence, sex and broad age group in 1964, the lifetime migration matrix
between departments (Cuadro 14);
women aged 15+ by children ever born and surviving in 1973, by age group and
by department), with the OCR grids, corrections and transcriptions in `ocr_support/`; see its
`README.md`. The PDFs themselves are kept in `dane_pdfs/censos/` (see the section on `dane_pdfs/` below); not versioned.
The same folder holds the **1973 muestra de avance** (`LD_1007_1973_EJ_4.pdf` in
`data_input/dane_pdfs/`, not versioned), read by
`code/historical/27_censo_1973_muestra_avance.R`:
`census_1973_muestra_single_age_sex_dept.csv` (population by sex and single age,
0-84 and 85+, for 22 departments and Bogotá D.E., plus the 23 sections added as
`cod_dpto` `00`; long format: `cod_dpto`, `department`, `sex`, `age`, `age_start`,
`population`) and `census_1973_muestra_age5_sex_dept.csv` (the same by 5-year age
group, same layout as the 1964 file plus `cod_dpto`; the national block also by
zone). **They are sample-expanded figures, not the final census count**: one
private household in 25 (28 in Bogotá) expanded, without collective households,
armed forces, indigenous population or any intendencia or comisaría (19.7 million
persons against 20.67 million censused and 22.49 million adjusted for the same 23
sections), so every cell is a multiple of 25 (28 in Bogotá) and small cells carry
a sampling error of 10-25 % or more. This is the only 1973 population by age and
department. The 1973 national single-age table of the resumen
(`census1973_single_age_sex.csv`) is compared with it by age in
`ocr_support/compare_1973_census_vs_muestra_single_age.csv`.
`historical/dane_vitales_1958_1960_*.csv`: DANE "Estadística vital 1958 a
1960" (1962) read from the library scan `LD_558_1958_1960_EJ_2.pdf` (not
versioned) by `code/historical/24_dane_vitales_1958_1960.R`: the departmental
table (population, marriages, baptisms, deaths, infant deaths, 16 departments
by year) and the municipal tables (marriages; baptisms, infant deaths and
deaths by sex; 828-872 municipalities, intendencias and comisarías per year,
with DIVIPOLA codes). Every municipal column was checked against its unit
TOTAL and the departmental table; `vitales_1958_1960_support/` holds the
manual corrections, the rows read by eye and the verification reports
(`verification_unit_columns.csv`, `differences_vs_col_gap_analysis.csv`). The
column `flag` marks the few units whose printed figures do not add up and
`nodata_in_source` the cells printed as "..." (no information).
`historical/dane_defunciones_1970_1978_*.csv`: six tables of DANE/UNICEF
"Registro de defunciones en Colombia, 1970-1978" read from the library scan
`LD_8789_1970_1978_EJ_3.pdf` (not versioned) by
`code/historical/25_dane_defunciones_1970_1978.R`: `cuadro01` registered
deaths, national, 1915-1984; `cuadro02` deaths by sex and sección, 1970-1984
(with the printed under-registration marks); `cuadro03` national deaths by
zone, sex and age group, 1970-1978; `cuadro06` national deaths by age group,
sex and cause (ICD-8 list A, 134-139 causes per year), 1973-1978; `cuadro10`
deaths under five by detailed age and sex, by sección, 1970-1978; `cuadro11`
deaths by sex and age group, national and by sección, 1970-1978. Secciones
are 22 departments, Bogotá D.E. and "Intendencias y comisarías" pooled; ages
are under 1 day, 1-6 and 7-29 days, 1-5 and 6-11 months, 12-23 months, 2-4,
5-9 ... 80-84, 85+ and not stated. All cells are tied by 47,874 accounting
identities, within and between tables; `dane_defunciones_1970_1978_support/`
holds the manual readings, the cells corrected (`cells_corrected.csv`), the
misprints of the print (`misprints_in_source.csv`) and the 112 identities
the printed source itself does not satisfy (`source_inconsistencies.csv`,
left as printed).
`historical/dane_defunciones_1968_1969_secciones_sexo_edad.csv`: deaths by sex
and age group for the 31 secciones and the national total (`Total nacional`,
cod_dpto 00), 1968 (Cuadro 30) and 1969 (Cuadro 76), from the DANE Anuario de
Estadísticas Vitales 1968-1969 (library scan `LD_70106_1968_1969_EJ_3.pdf`,
not versioned), built by `code/historical/26_dane_defunciones_1968_1969.R`.
Columns `year, unit, cod_dpto, age, male, female, total`, with the same age
labels as `dane_defunciones_1970_1978_cuadro11_secciones_edad.csv` (`all`,
under 1 day, 1-6 and 7-29 days, 1-5 and 6-11 months, 12-23 months, 2-4, 5-9
... 80-84, 85+, not stated: the printed groups are the same), so the two files
stack. Unlike the 1970-1978 volume, the intendencias and comisarías are
printed one by one (Arauca, Caquetá, Putumayo, San Andrés y Providencia,
Amazonas, Guainía, Vaupés, Vichada; Putumayo is a comisaría in 1968 and an
intendencia in 1969) and are kept apart; to stack with 1970-1978 add them into
"Intendencias y comisarías". Putumayo 1968 prints no "Edad desconocida" row
(its 24 age rows add up to the total); it is 0. The national total equals
Cuadro 1 of the 1970-1978 volume (169.007 and 153.882) and the department rows
equal `col_gap_analysis_..._territories_split.csv` except Vaupés 1969 (here 7:
5 + 2, there 8: 5 + 3). Every cell is tied by total = men + women, age rows =
TOTAL row and secciones = TOTAL NACIONAL (2,012 identities);
`dane_defunciones_1968_1969_support/` holds the manual readings from 300-dpi
crops (`corrections.csv`), every cell not taken from the text layer
(`cells_corrected.csv`: 103 text-layer misreadings, 3 misprints of the print
listed in `misprints_in_source.csv`, 24 read by eye), the verification report
and the 12 identities the printed source itself fails
(`source_inconsistencies.csv`: Bolívar 1968 1-6 days and La Guajira 1968 85+,
men and women swapped in print; Guainía 1969, total row against its only age
row), left as printed. The cause tables (Cuadros 29 and 75) are not extracted.
`historical/`: series transcribed from DANE anuarios estadísticos and boletines
(`col_gap_analysis_1920_1985_*.csv`): deaths by department 1915-1984 (three
territorial variants), by municipality 1924-1960 and national 1923-1984;
homicides by department 1923-1965; census population by department
(1905-1973), municipality (1938-1964) and national (1905-1985). The files
whose name ends in `department_deaths_*`, `department_population_*`,
`national_deaths_*` and `national_population_*` are `;`-separated, the others
`,`-separated. `archive_v01_v02/` holds the previous transcription, read by no
script. Also LAMBdA extracts for Colombia (`lambda_Col_*.txt`) and the
Policía Nacional homicide series 1962-2002 (xlsx). See
`code/historical/README.md`.

## dane_pdfs/ (DANE library scans, not versioned)

`data_input/dane_pdfs/` holds only the DANE PDFs that project data are extracted from (19 PDFs, plus 6
projection xlsx in `censos/`), grouped by series. The other PDFs were removed on 2026-11-24; the full
collection (952 PDFs) is kept by the `dane_biblioteca` project (`D:/data/colombia/dane_pdfs` and the
GitHub releases of that repository). Catalogues: `documents/catalogo_dane_pdfs.md` (mortality) and
`documents/catalogo_migracion_interdepartamental.md` (migration) describe the earlier, larger set.

| folder | contents |
|---|---|
| `censos/1938/`, `1951/`, `1964/`, `1973/` | census summaries (`LD_771_*`, `LB_771_1973`) and the 1973 muestra de avance (`LD_1007_1973_EJ_4`); `5Mortalidad85_05` (1985-2005 reconciliation) |
| `anuarios/` | *Anuario General de Estadística* 1951-1957 and 1965-1967 (`LD_70104_*`), *Anuario demográfico* 1968-1969 (`LD_70106`) |
| `vitales/` | vital statistics: deaths 1958-1960 and 1970-1978 |
| `boletines/` | *Boletín Mensual de Estadística* 314 (interdepartmental migration) |
| `estudios/` | postcensal studies 7 (migration) and 8 (life tables) |

`reference/LAMBdA_documentation.pdf` is not a DANE publication and was moved to `reference/`.
Scripts read PDFs from these paths (`code/historical/23`-`30`); the three PDFs that used to be
duplicated in `historical/` (`LD_771_1964`, `LD_558_1958_1960_EJ_2`, `LD_8789_1970_1978_EJ_3`) exist only here.

## spain_mortality/ (Spain, INE; not versioned)

`data_input/spain_mortality/` of the main checkout holds the INE volumes *Movimiento natural de la población de España*
1933-1946 (`ine_historia_<year>.pdf`, from `https://www.ine.es/inebase_historia/<year>.pdf`) and, in `pre1933/`, the
summary page of deaths by province for 1926-1932. The transcriptions taken from them are in `reference/spain_*.csv`
(see each file's `_notes.md` and `code/spain_ocr/README.md`).

`spain_mortality/ine_serie_historica/` (downloaded 2026-12-18, `download_log.csv`): the INE historical series of deaths
by place of registration, CSV from `https://www.ine.es/jaxiT3/files/t/csv_bdsc/<table>.csv` (also on datos.gob.es; INE
legal notice). `;`-separated, `.` as the thousands mark.

| table | contents | years |
|---|---|---|
| `ine_6553.csv` (6554 by autonomous community) | deaths by province and sex | 1930-1974; **sex only from 1951**, 1930-1950 totals only |
| `ine_6555.csv` (6556) | by province, sex and single year of age | 1960-1974 |
| `ine_6557.csv` (6558) | by province, sex and five-year age group | 1960-1974 |
| `ine_6559.csv` (6560) | deaths before 24 hours (at birth, and later within 24 h) by province and sex | 1941-1974 |
| `ine_6563.csv` (6564) | deaths by province and month, no sex | 1941-1974 |

Check against `reference/spain_ine_deaths_province_sex_1926-1946.csv` (men + women), 50 provinces:
1930 and 1931 equal in every province. From 1932 the INE series is 0.6-1.2 % higher in every province, because it
adds the deaths before 24 hours, which the volumes counted apart: in 1941-1946 the INE total equals our total plus
table 6559 in all 300 province-years. The national total of 1946 also adds Ceuta and Melilla (1,950 deaths), listed
apart from that year. So the series confirms the transcription but is not an independent source: it adds
deaths under 24 hours by province and sex (1941-1946) and the monthly deaths by province from 1941.

`spain_mortality/pre1933/` also holds, from the INE archive (`https://www.ine.es/inebaseweb/`), the national tables of
deaths by cause, sex and age group and by month for 1926-1932 (`code/101_spain_national_1926_1932.R`). The archive has no
ages by province for those years.

`spain_mortality/census/` (`download_log.csv`): population by province, sex and age in the censuses of 1930 (50 provinces,
single years) and 1940 (19 provinces, Navarra to Zaragoza in alphabetical order). For the other 31 provinces of 1940, for
the 1940 summary tables and for the age groups of Cádiz in 1930 the INE server returned empty files (0 bytes) on 2026-12-23.
Read by `code/100_spain_census_population.R`.
The INE tables by province, sex and single age (`census/ine_t20_e245_<year>.csv`, 1920, 1930, 1940 and, in age groups, 1950;
https://www.ine.es/jaxi/Tabla.htm?path=/t20/e245/p06/l0/&file=1940.px&L=0) equal every transcribed cell and give those 31 provinces.

`spain_mortality/hmd/ESP/`: Human Mortality Database, Spain (file of 20 Feb 2025, downloaded with the user's account on 2026-12-23).
Used only as a check of the transcriptions (`code/104_spain_hmd_check.R`). Its age 0 adds the babies who died in their first
24 hours (area 130), which the INE tables of deaths leave out.

`spain_mortality/work/` holds the transcriptions cell by cell: `spain_census/`, `spain_national_pre/`,
`spain_prov_age_cause/` (deaths by province, sex, age group and cause, table XXIII of the volumes 1933-1940, the 43 causes complete) and
`spain_months/` (national deaths by month); the last two are assembled by `code/102_spain_province_age_cause.R`. `spain_births/` holds the births by province 1933-1946, assembled by `code/103_spain_province_births.R`.
