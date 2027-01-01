---
title: "Estado del proyecto: qué está hecho, qué falta y qué se puede mejorar"
date: 2026-12-29
lang: es
maxwidth: 68em
header-includes: |
  <style>
  table { font-size: 0.92em; margin: 1em 0; }
  th, td { padding: 0.3em 0.7em; vertical-align: top; }
  </style>
---

# 1. En breve

- **Los cuatro componentes tienen resultados completos, pero solo dos están cerca de poder publicarse:** la validación del método en América y el análisis de España. Los homicidios de Colombia siguen en prototipo, y la reconstrucción demográfica ya tiene mortalidad ajustada por departamento desde 1951, pero su nivel de 1958–1985 está en duda.
- **Hay más datos transcritos que datos usados.** Las defunciones de Colombia por departamento, sexo y edad de 1923–1931, 1943–1944 y 1957–1964 (1957, en parte estimado) y las municipales de 1951–1953 y 1961–1967 ya están en la base de mortalidad. De ellas, solo las defunciones por edad entran en un modelo, el departamental de homicidios. Tampoco buena parte de lo nuevo de España.
- **El modelo de homicidios de Colombia ya usa la razón de sexos de las muertes de 15–44 años,** desde el 29 de diciembre. Al ocultarle los homicidios, el error mediano baja de 21 % a 18 % en 1954–1965 y de 20 % a 15 % en 1979–1984 (sección 3.2). También lee los homicidios transcritos en diciembre.
- **En España, la cifra de la guerra bajó con dos correcciones:** la inscripción tardía la llevó de 280.000–300.000 a 235.000–265.000 muertes violentas, y descontar el hambre de 1936–1939, a 225.000–255.000. Con el error de esa cifra, el rango era 220.000–260.000. Mirar rubro por rubro lo inscrito en 1940–1946 lo estrecha a 225.000–250.000, con 239.000 como valor central. Queda sin explicar la diferencia con Salas (sección 5).
- **Lo más valioso por buscar:** homicidios por departamento de 1966–1978, los años de anuarios que faltan antes de 1951, y los microdatos censales de 1973 a 2005.

| Componente | Estado | Lo que más falta |
|---|---|---|
| 1. Reconstrucción demográfica de Colombia | Completa: país 1950–2023, departamentos 1951–2023 | Revisar la completitud nacional de 1958–1985 |
| 2. Homicidios de Colombia, 1915–2019 | Prototipo que corre completo; usa la edad desde el 29 de diciembre | Resolver 1966–1978; 1950 por departamento |
| 3. Validación en América | Terminada en lo esencial, ya fuera de muestra | Comparar con métodos publicados; quitar el sesgo hacia atrás |
| 4. España, 1926–1950 | Informe completo, corregido el 28 de diciembre | Explicar la diferencia con Salas |
| 5. Datos y biblioteca del DANE | Muy avanzada | Unos 170 PDF por descargar |

**Cómo leer este documento.** Los errores, coberturas y totales vienen de los informes del proyecto. Lo que comprobé hoy en los archivos es qué datos lee cada script, la cobertura de los anuarios, la prueba de 15–44 años y el estado de la biblioteca del DANE. No volví a correr los modelos, salvo el de homicidios de Colombia, rehecho el 29 de diciembre.

# 2. Componente 1: reconstrucción demográfica de Colombia

## Qué está hecho

- **Base de mortalidad** (`output/mortalidad_colombia/`): defunciones por nivel, sexo, edad y causa, con las fuentes comparadas y un diccionario por archivo. El 28 de diciembre se añadieron las edades de 1915–1931, 1940–1944 y 1957–1964 (1957 por departamento, en parte estimado), los homicidios de 1915–1930, los de Bogotá de 1934–1961, el total nacional de 1950, los de Valle 1959 y Tolima 1961, los de 1966–1977 que dan los anuarios departamentales (Bogotá, Santander, Norte de Santander, Risaralda y Valle) y las muertes municipales de 1951–1953 y 1961–1967.
- **Serie nacional ajustada 1950–2023** por sexo, edad y componente (natural, otras externas, violenta, crisis). La esperanza de vida de los hombres en 1985 pasa de 66,5 años con lo registrado a 62,0; Naciones Unidas (WPP 2024) da 62,4. Desde el 29 de diciembre, 1950–1952 usa las causas de muerte impresas en el anuario (3.227, 3.608 y 4.670 homicidios) y no una interpolación (4.032, 4.099 y 3.853). La edad y el sexo son los observados en 1951 y 1952; 1950 toma los de 1951, porque solo tiene el total impreso; la esperanza de vida cambia 0,2 años o menos.
- **Un solo criterio para el subregistro de muertes violentas** (opción C, 30 de diciembre), en la serie nacional y por departamento. Detalle en el [informe del criterio](criterio_subregistro_violentas.md). Cambia las muertes violentas nacionales: 1950–1961 −4,9 % y 1962–1968 −10,8 %, porque la cifra externa incluía suicidios que ya se contaban aparte; 1970–1978 +4 % y 1985–1997 +6 %. El 31 de diciembre se recalculó theta, de 0,41 a 0,47 (ver más abajo).
- **Serie ajustada por departamento 1951–2023:** 15 unidades hasta 1984 y 29 desde 1985. La de 1985–2023 se corrigió el 30 de diciembre (ver más abajo).
- **Completitud del registro** con varios métodos. Explica por qué el modelo municipal fallaba en el Caribe antes de 1998: allí faltaban muertes por registrar.

## Qué falta

| Pendiente | Por qué importa |
|---|---|
| Revisar el script 53 | Está marcado como primera versión. En los 11 casos de 1966–1975 (departamento y año) en que ya hay muertes violentas registradas, lo que estimaba con la razón de sexos quedaba un 21 % por debajo en conjunto (3.523 frente a 4.441). Desde el 28 de diciembre usa las registradas. También corrige Valle 1959, que tenía 52 homicidios por una errata del anuario y son 995 |

> **1941–1945, corregido.** En 1943–1945 el anuario suma homicidios, suicidios y accidentes (4.577, 7.478 y 5.214), y el script 53 los tomaba como muertes violentas. Desde el 28 de diciembre los estima, y usa la cifra del anuario solo como tope. La primera estimación seguía siendo alta (2.074 en 1945, frente a 1.184 registradas en 1946), porque la tendencia del modelo era demasiado suave y adelantaba el salto de 1949. Desde el 29 de diciembre cada departamento se ajusta a sus propios años registrados más cercanos: 1941–1945 queda en 1.271, 1.323, 1.387, 1.348 y 1.240. Ocultando años con registro, el error mediano por departamento baja en los siete periodos probados (de 37–47 % a 17–21 % en 1951–1965). Antes de 1950 sigue siendo grande, entre 44 % y 71 %. El modelo principal de homicidios (script 65) ya excluía 1943–1945.

## Mejoras posibles con los datos disponibles

1. **Usar la población reconstruida como denominador de las tasas de homicidio.** Los censos omiten entre 4 % y 12 % de la población y hoy no se corrige.
2. **Usar la mortalidad por causa de LAMBdA (1953–2009)** como contraste en los años sin datos de la OMS.

## Ajuste departamental de 1951–1964 (30 de diciembre, script 133)

Mortalidad por sexo, edad y componente para 15 unidades (los departamentos con sus límites de entonces y los Territorios), con el mismo esquema que el ajuste de 1985–2023.

**De dónde sale la completitud de cada unidad.** Es el promedio de dos medidas, ambas relativas al país:

- el índice del script 67: muertes registradas frente a las esperables;
- el balance de crecimiento entre los censos de 1951 y 1964, corregido por la migración que muestran los cuadros de lugar de nacimiento.

El nivel nacional es el del script 42. Las dos medidas ordenan parecido a las unidades (correlación de 0,59; 0,71 sin los Territorios), pero discrepan más de lo que explican sus errores conocidos. Por eso pesan igual, y la mitad de la discrepancia se toma como error.

| Unidad | Completitud a los 5 años o más, 1951–1964 | Esperanza de vida 1961, hombres | Mujeres |
|---|---|---|---|
| Bolívar + Córdoba + Sucre | 0,47 | 55,8 (54,0–59,4) | 57,6 (55,7–61,5) |
| Magdalena + Cesar | 0,53 | 55,1 (53,1–58,6) | 57,6 (55,4–61,4) |
| Territorios | 0,58 | 49,8 (47,4–53,2) | 53,3 (50,7–57,0) |
| Tolima | 0,73 | 49,6 (47,3–52,4) | 52,4 (49,9–55,7) |
| Cauca | 0,74 | 46,8 (43,7–49,5) | 48,4 (44,9–51,7) |
| Nariño | 0,77 | 49,7 (46,9–52,5) | 51,1 (48,2–54,0) |
| Boyacá | 0,80 | 54,6 (52,2–56,6) | 57,0 (54,4–59,2) |
| Huila | 0,81 | 52,6 (50,3–54,8) | 54,4 (51,9–57,1) |
| Antioquia | 0,89 | 54,3 (52,1–55,7) | 58,1 (55,7–59,5) |
| Atlántico | 0,91 | 60,3 (58,2–61,9) | 63,1 (60,9–64,9) |
| Santander | 0,92 | 52,3 (50,0–53,1) | 57,4 (54,9–58,0) |
| Caldas + Quindío + Risaralda | 0,93 | 51,1 (49,1–51,3) | 55,0 (52,6–55,4) |
| Valle del Cauca | 0,97 | 52,8 (51,1–52,8) | 58,0 (56,0–58,3) |
| Norte de Santander | 0,98 | 52,7 (50,0–53,2) | 57,3 (54,4–57,8) |
| Cundinamarca + Bogotá | 0,99 | 56,5 (54,6–56,8) | 59,8 (57,8–60,0) |

Entre paréntesis, el intervalo de 90 %. No incluye la incertidumbre del nivel nacional, de los censos ni de las muertes violentas.

![Completitud por unidad](../figures/07_departments/dept_1951-1964_completeness.png)

![Esperanza de vida por unidad](../figures/07_departments/dept_1951-1964_e0.png)

**Qué se comprobó**

- **Suma frente a la serie nacional:** las muertes naturales a los 5 años o más quedan entre 0,97 y 1,01 de la nacional, y las violentas coinciden. El total queda entre 0,4 % por debajo y 2,6 % por encima, por los menores de 5.
- **Menores de 5:** el registro de cada unidad, medido aparte, ordena a las unidades casi igual que la completitud a los 5 años o más: Bolívar, Magdalena y los Territorios al final.
- **Cambiar de medida:** usar solo el índice o solo el balance mueve la esperanza de vida 0,8 o 0,9 años (mediana), pero hasta 5 años en los Territorios.

**Límites**

- **1951–1956 no tienen edades por departamento.** Se conoce el total por sexo; el reparto por edad es estimado.
- **Los Territorios son la unidad menos segura:** el índice da 0,48 y el balance 1,00 respecto del país.
- **Los menores de 5 años no se forzaron a sumar el total nacional**, porque dejaría a las unidades con buen registro por debajo de sus propias muertes registradas. Los departamentos suman 2 % más que el país (mediana; como máximo, 4 %).
- **La cobertura distinta de los censos por unidad no se corrige**, y la completitud nacional puede ser alta desde 1958 (ver [pendientes](pendientes.md)).

**Error encontrado en el camino.** El censo de 1951 tenía mal leídas varias filas de Valle del Cauca. Corregirlo baja sus muertes violentas de 1950–1968 de 20.490 a 18.791 y sube las demás unidades entre 1 % y 3 %; los totales nacionales no cambian.

## Ajuste departamental de 1965–1984 (30 de diciembre, script 137)

Sigue el método de 1951–1964, con las mismas 15 unidades. La completitud relativa combina el índice del script 67 con cuatro balances de crecimiento: 1951–1964, 1964–1973, 1973–1985 y 1985–1995.

| Unidad | Completitud 1965–1974 | Completitud 1975–1984 | Hombres 1966 | Hombres 1984 | Mujeres 1966 | Mujeres 1984 |
|---|---|---|---|---|---|---|
| Bolívar + Córdoba + Sucre | 0,63 | 0,55 | 58,4 (57,0–60,9) | 66,9 (65,5–69,0) | 60,6 (59,2–63,3) | 71,7 (70,4–73,9) |
| Magdalena + Cesar | 0,68 | 0,59 | 57,7 (56,2–60,3) | 63,9 (62,6–66,2) | 61,0 (59,5–63,8) | 70,8 (69,5–73,4) |
| Territorios | 0,77 | 0,67 | 52,3 (50,1–54,8) | 59,6 (58,1–61,5) | 56,9 (54,5–59,7) | 68,2 (66,6–70,4) |
| Nariño | 0,86 | 0,68 | 52,7 (51,2–54,3) | 64,7 (63,1–66,7) | 54,5 (52,9–56,3) | 69,2 (67,6–71,3) |
| Tolima | 0,89 | 0,81 | 53,2 (51,4–55,1) | 63,3 (61,9–65,1) | 56,8 (55,0–58,9) | 69,1 (67,7–71,0) |
| Cauca | 0,95 | 0,83 | 50,0 (48,2–51,7) | 60,3 (58,9–61,9) | 52,1 (50,2–53,8) | 67,0 (65,5–68,9) |
| Boyacá | 0,89 | 0,88 | 56,5 (54,8–58,2) | 63,9 (62,4–65,6) | 59,3 (57,7–60,7) | 70,9 (69,3–72,6) |
| Norte de Santander | 1,00 | 0,90 | 54,7 (53,3–55,0) | 65,5 (64,1–67,2) | 59,7 (58,3–59,8) | 72,7 (71,1–74,6) |
| Huila | 0,91 | 0,92 | 54,2 (52,5–55,8) | 63,7 (62,3–64,9) | 57,9 (56,0–59,8) | 69,7 (68,2–70,9) |
| Valle del Cauca | 0,99 | 0,93 | 57,1 (55,5–57,5) | 65,3 (64,0–66,4) | 60,9 (59,2–61,3) | 72,0 (70,7–73,0) |
| Caldas + Quindío + Risaralda | 0,99 | 0,95 | 54,1 (53,0–54,1) | 64,0 (62,7–64,9) | 57,6 (56,2–57,7) | 70,2 (69,0–71,1) |
| Antioquia | 0,97 | 0,99 | 56,7 (55,1–57,5) | 62,9 (61,9–63,2) | 60,5 (58,8–61,3) | 70,1 (69,1–70,4) |
| Atlántico | 0,96 | 0,99 | 61,5 (59,7–62,6) | 67,0 (65,7–67,6) | 65,2 (63,4–66,3) | 73,9 (72,2–74,6) |
| Santander | 0,99 | 0,99 | 54,6 (52,9–54,9) | 64,2 (62,5–64,7) | 59,8 (58,1–60,3) | 71,7 (70,0–72,1) |
| Cundinamarca + Bogotá | 1,00 | 1,00 | 58,3 (57,3–58,6) | 66,7 (65,9–67,2) | 62,1 (61,0–62,3) | 72,5 (71,6–72,8) |

Completitud a los 5 años o más; esperanza de vida al nacer en años, con intervalo de 90 %. El intervalo no incluye la incertidumbre del nivel nacional, de la población ni de las muertes violentas.

![Esperanza de vida por unidad, 1951-2000](../figures/07_departments/dept_1951-2000_e0.png)

**Qué se comprobó**

- **Las dos medidas coinciden más que antes.** La correlación entre el índice y el balance es de 0,79 en 1964–1973, 0,89 en 1973–1985 y 0,91 en 1985–1995 (0,59 en 1951–1964).
- **El empalme de 1964 es bueno:** menos de 0,9 años de diferencia, salvo en las mujeres de los Territorios (1,3).
- **Suma frente a la serie nacional:** entre 0,98 y 1,01 en las muertes naturales a los 5 años o más. El total queda 1 % por encima (mediana), por los menores de 5.
- **Cambiar de medida:** mueve la esperanza de vida unos 0,2 años (mediana), y hasta 4 en los Territorios.

**Problemas de los datos**

- **Huecos:** en 12 casos (unidad y año) faltan departamentos enteros en las tablas por edad, como Caldas, Santander y Norte de Santander en 1979, o Cauca, Nariño y Valle en 1970. Se usó el total del script 67 con las edades de los años vecinos.
- **Saltos de un año:** en 1973 y 1983 las muertes registradas del Caribe suben entre 16 % y 44 % a todas las edades. Se tomó como un cambio del registro, no de la mortalidad.
- **Migración de 1973–1985:** no hay fuente. Es el promedio de 1964–1973 y 1985–1990.

**El empalme de 1985.** La diferencia con el ajuste de 1985–2023 es de 0,6 años (mediana) y como máximo de 1,9, en los dos sentidos. Antes de corregir ese ajuste era de 0,6 a 10 años, siempre hacia arriba. Las series no se fuerzan a coincidir.

**Límite principal.** En 1972–1976 la serie nacional supone un registro casi completo, y eso sube la esperanza de vida de Bolívar y Magdalena hacia 1974. Si esa completitud es alta, como sugiere el script 131, el abombamiento es artificial. El contraste con el DANE (siguiente apartado) lo respalda.

## Completitud de 1973 frente a las estimaciones del DANE (31 de diciembre, scripts 144 y 145)

El boletín 314 del DANE (1977) publica cuatro estimaciones de las muertes de 1973, por departamento, y las tablas de vida de Bayona para 1964 y 1973. Es una prueba: nada de esto entra en las series.

**A los 10–49 años, el resultado queda entre los dos scripts**

| Completitud de las muertes no violentas | Hombres | Mujeres |
|---|---|---|
| Script 42 (la que usa la serie), 1973 | 0,95 | 0,96 |
| Tabla de Bayona, 1973 | 0,90 | 0,86 |
| Script 131 (saltos entre censos), 1973 | 0,78 | 0,74 |

- **En 1964, Bayona y el 42 coinciden:** sus muertes a esas edades difieren en 2 %. En 1973, Bayona da 5 % más en hombres y 13 % más en mujeres. La diferencia aparece justo cuando el 42 pasa a usar el método empírico de Adair y Lopez (desde 1970).
- **Todas las edades:** las cuatro estimaciones dan un registro de 66 a 73 %, frente a 91 % en el 42. Buena parte de la diferencia son los menores de 5 años: aquellas suponen unas 70.000 muertes infantiles, y nosotros, con IGME, 49.500.
- **Caribe:** en Bolívar, Córdoba y Sucre, nuestro ajuste da 6,4 muertes por mil habitantes, menos que en Cundinamarca y Bogotá (6,9). Las cuatro estimaciones dan entre 11 y 14. En Magdalena y Cesar pasa lo mismo: 6,6 frente a 10–12. Nuestra mortalidad del Caribe en esos años es demasiado baja.

**Qué significa.** La completitud del 42 en los años setenta es probablemente alta, pero la del 131 parece demasiado baja. La orfandad materna de 1978 también quedaba en medio, para 1965–1966.

**Límites.** Bayona usa tablas modelo y un nivel de mortalidad infantil que hoy se considera alto, y eso puede subir también la de los adultos. Otras dos estimaciones parten del propio registro. Por eso no cambio la serie: el censo de 1985 (IPUMS) sigue siendo la prueba que puede fijar el valor.

## Corrección del ajuste departamental de 1985–2023 (30 de diciembre, script 50)

La esperanza de vida por departamento estaba sobrestimada en unos 2 años (mediana), y hasta en 9 en 1985. Había dos causas:

1. **La población de mayores del DANE.** La retroproyección tiene 400.000 personas de 80 y más en 1985; WPP, 158.000. Ahora la población de cada departamento se multiplica por la razón WPP/DANE del país, por año, sexo y edad (script 138).
2. **La completitud de algunos departamentos.** El método de Adair-Lopez daba 0,93 a Nariño en 1985. Ahora se promedia con un balance de crecimiento que tiene en cuenta la migración (script 136), como en 1951–1984. Nariño queda en 0,70, y Cauca pasa de 0,96 a 0,76.

| Esperanza de vida del país | Serie nacional | Suma de departamentos, antes | Suma de departamentos, ahora |
|---|---|---|---|
| Hombres, 1985 | 63,6 | 68,0 | 63,4 |
| Hombres, 2000 | 66,4 | 68,4 | 66,4 |
| Hombres, 2019 | 74,6 | 76,2 | 74,6 |
| Mujeres, 1985 | 70,7 | 73,8 | 70,4 |
| Mujeres, 2000 | 75,6 | 77,1 | 75,6 |
| Mujeres, 2019 | 80,2 | 82,4 | 80,2 |

Sin las muertes de Armero.

**Qué se comprobó**

- **La suma de los departamentos** da entre 0,994 y 1,02 veces las defunciones nacionales, y la esperanza de vida difiere como máximo en 0,3 años.
- **Las tablas de vida del DANE quedan más cerca:** la correlación entre departamentos sube en los siete quinquenios (de 0,84 a 0,93 en 2005–2010).
- **Usar una sola medida de completitud** mueve la esperanza de vida entre 0,3 y 0,7 años (mediana) en los departamentos grandes. El máximo es de 7 años, en La Guajira, donde las dos medidas no coinciden.
- **Las muertes violentas no cambian con esta corrección** (sí con la de theta, abajo). Tampoco la conclusión sobre la razón de sexos y los homicidios del conflicto (script 52).

**Límites**

- **Unidades pequeñas:** Amazonía, Chocó y La Guajira siguen siendo poco fiables. En la Amazonía las mujeres salen con 87 años en 1995, un valor imposible.
- **El balance no es del todo independiente del DANE,** porque usa su población proyectada y sus saldos migratorios.

## Theta recalculada: de 0,41 a 0,47 (31 de diciembre, scripts 10, 18, 33 y 67)

Theta es la parte del subregistro general que llega a los homicidios. Se mide comparando la Policía y el registro entre departamentos, según su completitud. Dos de las tres medidas de completitud usaban la población del DANE sin corregir; ahora las tres usan la escalada a WPP.

- **Valor:** 0,47, con intervalo de 0,30 a 0,85 (antes 0,41, de 0,25 a 0,68). La completitud se sigue limitando a 1; sin ese tope daría 0,43. Los datos no distinguen entre los dos valores.
- **Efecto nacional:** las muertes violentas suben 0,6 % en 1969–1977, 0,7 % en 1978–1984 y 0,9 % en 1985–1997. Antes de 1969 y desde 1998 no cambian. La esperanza de vida de los hombres baja 0,04 años como máximo.
- **Efecto por departamento, 1985–1997:** entre 3 % y 4 % más muertes violentas en el Caribe, los Territorios, Nariño y Cauca; 1,4 % o menos en los demás.
- **Esperanza de vida por departamento:** cambia 0,1 años (mediana) en 1985–1997, y como máximo 0,7 en toda la serie (Putumayo, 2017). Una parte viene del método de Adair-Lopez, que ahora usa también la población corregida.
- **Modelos municipales (scripts 15 y 20), repetidos:** la conclusión no cambia. Añadir la completitud mejora el ajuste (AIC 88 puntos menor en el 15 y 201 en el 20), pero casi no la predicción: en el 20, la correlación en años no usados para ajustar sube entre 0,001 y 0,002. La razón de sexos no predice mejor donde el registro es más completo.
- **Convergencia del script 15:** no convergía porque la tasa departamental entraba en una escala muy pequeña. Expresada por 1.000 habitantes, los cuatro modelos convergen. El coeficiente de la razón de sexos en 1998–2017 pasa de 0,89 a 0,87, igual que en 1985–1997 (0,87).

Detalle en el [informe del criterio](criterio_subregistro_violentas.md), sección 4.

## Mortalidad de menores de 5 años corregida (31 de diciembre, scripts 41 y 42)

Cambiaron dos reglas de la serie nacional:

1. **1–4 años.** La serie usaba lo registrado casi todos los años de 1951 a 1977, como si a esa edad no faltara ninguna muerte. Ahora divide esas muertes por la misma completitud que se aplica desde los 5 años, y usa el resultado cuando supera a UN IGME.
2. **Menores de 1 año.** Se usa la tasa de UN IGME. Antes se rebajaba entre 9 % y 13 % en 1955–1977 para que, con lo registrado a 1–4 años, el total de menores de 5 siguiera siendo el de UN IGME.

**Por qué**

- La encuesta de fecundidad de 1976 y NRC 1982 dan más mortalidad a 1–4 años que el registro en casi todos los años de 1951 a 1964.
- El registro de menores de 1 año queda en 0,83 (1955–1959) y 0,86 (1960–1964), como el de 5 años y más. Con la rebaja salía en 0,92 y 0,97.
- Los departamentos suman ahora 2 % más muertes de menores de 5 que el país en 1951–1964 (mediana). Antes sumaban 7 % más.

**Efecto en la serie nacional** (promedios)

| Periodo | Menores de 1 año | 1–4 años | Menores de 5 frente a UN IGME | Esperanza de vida (años) |
|---|---|---|---|---|
| 1950–1954 | +2 % | +28 % | +10 % | −1,1 |
| 1955–1959 | +11 % | +22 % | +13 % | −1,2 |
| 1960–1964 | +12 % | +16 % | +13 % | −1,0 |
| 1965–1969 | +14 % | +12 % | +13 % | −0,9 |
| 1970–1977 | +11 % | +7 % | +9 % | −0,5 |
| 1978–1984 | 0 % | +11 % | +2 % | −0,1 |
| 1985–2023 | +3 % | +7 % | +4 % | −0,04 |

- **Por departamento:** la esperanza de vida baja hasta 1,9 años en 1951–1964 (Territorios y Nariño) y hasta 1,5 en 1965–1984. Desde 1985 el cambio mediano es de −0,04 años. Solo 1991 sube, hasta 0,8 (ver abajo).
- **No cambian** theta (0,47) ni las muertes violentas (menos de 0,1 % en el país y 0,5 % como máximo en un departamento).
- **1991 tiene un error de edad en el registro:** muchas muertes de menores de 1 año están anotadas en edades mayores. La tasa registrada de menores de 1 año baja a la mitad y la de 1–4 se duplica, solo ese año. Por eso 1991 usa UN IGME en los dos grupos.

**Límites**

- Se supone que a 1–4 años se registraba igual que desde los 5, y eso no se puede comprobar directamente.
- **Las fuentes no coinciden en el total de menores de 5.** El de la serie se acerca a NRC 1982 y supera a UN IGME, a la encuesta de 1976 y al censo de 1973, que coinciden entre sí. NRC advierte que en el censo se omitieron hijos fallecidos.

La serie con las reglas anteriores está en `output/tables/mortality_adjusted_child_variant.csv`.

# 3. Componente 2: homicidios de Colombia

## Qué está hecho

- **Modelo departamental 1915–2019** (script 65), en 15 unidades. Combina anuarios, Policía, estadísticas vitales y la razón de sexos de las defunciones, de todas las edades y de 15–44 años.
- **Homicidios registrados estimados:** 19.000 en 1923–1945 (1915–1922 no debe usarse), 82.000 en 1946–1965, 73.400 en 1966–1978, 373.600 en 1979–1997 y 475.600 en 1998–2019.
- **Paso de registrados a totales** desde 1950 (script 67), reparto municipal de 1958–1960 (script 66) y comparación con un modelo más simple.

Error mediano al ocultarle al modelo los homicidios de cada periodo:

| Periodo oculto | Sin razón de sexos | Con razón de sexos |
|---|---|---|
| 1946–1953 | 39 % | 38 % |
| 1954–1965 | 24 % | 18 % |
| 1979–1984 | 18 % | 15 % |
| 1985–1997 | 19 % | 8 % |
| 1998–2010 | 16 % | 5 % |

**Lectura:** desde 1985 funciona bien. En 1954–1984 la razón de sexos aporta algo. En 1946–1953, sin edad por departamento, no aporta y el resultado depende de los anuarios.

## Qué tan cubierto está el periodo de los anuarios

Combinaciones de unidad y año con homicidios publicados, de las 15 unidades del modelo:

| Años | Con dato | Sin dato |
|---|---|---|
| 1923–1935 | 76 | 119 |
| 1936–1942 | 58 | 47 |
| 1943–1945 | 0 | 45 |
| 1946–1950 | 60 | 15 (todo 1950) |
| 1951–1957 | 105 | 0 |
| 1958–1965 | 120 | 0 |

En nueve de los años sin dato de Cundinamarca con Bogotá (1934, 1935, 1937, 1941–1945 y 1950) el modelo usa los homicidios de Bogotá, ampliados a la unidad entera.

## Qué falta

- **1966–1978 solo se puede validar en parte.** Las estadísticas vitales dan homicidios a nivel nacional en casi todos los años, pero no un cuadro para todos los departamentos. En Santander y Norte de Santander (1974–1975), el modelo, sin ver esos datos, queda entre 17 % por debajo y 7 % por encima. El reparto entre los demás depende sobre todo de la Policía, cuya serie cae 37 % en 1969 sin que lo hagan las estadísticas vitales.
- **Los intervalos ya están corregidos, menos en 1946–1953.** Desde el 29 de diciembre se amplían en los años sin conteo. Fuera de muestra, los del 90 % cubren 93 % en 1979–1984 (antes 80 %) y 73 % en 1946–1953 (antes 65 %), donde el modelo estima de más.
- **El arranque de La Violencia sale aplanado:** 1949 queda 15 % por debajo de los anuarios y se lee como error en Santander y Valle. El total nacional de 1950, ya incluido, no lo resuelve: falta el dato por departamento.
- **1915–1922 no debe usarse.** La estimación es inestable: 5.300 homicidios con la edad de 1957 y 3.800 sin ella.
- **Desde 1950, los totales no incluyen** las muertes del conflicto sin registrar ni las desapariciones.
- **El README describe solo el modelo municipal antiguo.**

## Mejoras posibles con los datos disponibles

### 3.1 Limitación de fondo

Antes de 1978 los homicidios eran entre 2 % y 5 % de todas las muertes, y la señal se pierde. Entre los 15 y los 44 años eran entre 10 % y 23 %, según los datos nacionales de la OMS. A esas edades la señal es entre cuatro y seis veces mayor.

### 3.2 La razón de sexos a los 15–44 años

**Hecho el 29 de diciembre.** El modelo principal lee ahora las dos razones de sexos (sección 5.4 de `documents/modelo_homicidios_departamental.md`). Lo que sigue es la prueba rápida que lo motivó.

Con los datos nuevos por edad predije los homicidios de cada departamento en 1958–1965 a partir de los demás departamentos, con una regresión sencilla. Son 14 unidades y 110 observaciones; excluí Valle 1959 por atípico.

| Prueba | Todas las edades | 15–44 años |
|---|---|---|
| Dejar fuera un departamento | 37 % | 24 % |
| Dejar fuera un año | 35 % | 21 % |

Con Valle 1959 incluido, la mejora se mantiene (36 % y 24 % en la primera prueba).

**Cautelas:**

- No mejora en todas partes. Gana en 12 de 14 unidades, sobre todo en Nariño, Atlántico, Bolívar y Boyacá. Empeora en Caldas (de 10 % a 20 %) y en Cundinamarca con Bogotá (de 11 % a 57 %).
- El error no se compara con el del modelo 65, que además aprovecha los años vecinos. Ese modelo ganó menos con la edad: de 21 % a 18 % en 1954–1965.
- Es una exploración. El código no está en el repositorio.

### 3.3 Lista de mejoras

1. ~~Añadir la razón de sexos de 15–44 años al modelo 65~~. Hecho. Confirma que el salto de la Policía en 1969 no es una caída de los homicidios.
2. ~~Corregir los intervalos con lo aprendido en la validación internacional~~. Hecho el 29 de diciembre.
3. **Recuperar 1943–1945** como tope: homicidios, suicidios y accidentes, sin los menores de un mes (4.623 en 1944 y 4.564 en 1943).
4. **Extender el reparto municipal a 1961–1967.** Los datos ya están, pero la ganancia esperada es pequeña: en 1958–1960 el error solo bajó de 20,5 % a 18,6 %.

# 4. Componente 3: validación en América

## Qué está hecho

Validación por estado o departamento en Brasil (1979–2020), México (1990–2024), Estados Unidos (1968–2019), Ecuador (1990–2024) y Colombia (1979–2019).

Desde el 29 de diciembre las cifras son del todo fuera de muestra y las diferencias entre métodos llevan intervalo.

- **Desde el 1 de enero, las tablas principales estiman con las edades 15–44** y pasan después a todas las edades (script 147), con intervalos propios. En Colombia el error baja de 18 % sin pistas a 8 % en años intermedios, y de 36 % a 12 % hacia atrás.
- En los demás países la mejora es menor: de 1 a 4 puntos en Brasil, México y EE. UU. en años intermedios. Hacia atrás solo es clara en Brasil (de 23 % a 15 %).
- El modelo principal gana o empata casi siempre. La excepción clara es Ecuador hacia atrás, donde gana la regresión. En Colombia, en totales de varios años, el estimador directo no se distingue de él.
- **Los tres métodos se compararon también con las edades 15–44** (script 148, sección 6.13). La desventaja media de la regresión baja de 4,0 a 2,3 puntos en años intermedios, y hacia atrás empata. El directo con tendencia es casi tan bueno como el modelo en Colombia, pero no en los demás países.
- **Todas las tablas y figuras de resultados son ya fuera de muestra y usan la versión por 15–44** (1 de enero, script 150, secciones 6.2 a 6.6), menos la primera tabla de intervalos (6.7) y la prueba logit (6.8). El modelo sirve sobre todo donde la violencia pasa del 5 % de las muertes: ahí mejora el 85 % de las unidades. En el año de mayor cambio de cada país es el mejor de los que no usan el total nacional, salvo en Colombia, donde el directo queda igual de cerca, y en Ecuador.
- **Se probó con violencia y COVID a la vez en Colombia 2020–2021** (1 de enero, script 151, sección 6.14). Con todas las edades el método falla: el directo estima más del doble de las muertes violentas registradas y el modelo un 40 % de más. Con las edades 15–44 sobra un 11 %, y con 15–29, un 3 %, como en un año corriente. Esa solución depende de que la epidemia mate a pocos jóvenes; con la gripe de 1918 no serviría.
- Los intervalos hacia atrás ya tienen corrección (sección 6.10 del informe), y se evaluaron los cambios de un año a otro.
- **La sobrestimación hacia atrás se reduce estimando con las edades 15–44** (31 de diciembre, script 146, sección 6.12). El error baja de 21 % a 12 % en Colombia y de 33 % a 15 % en Brasil; en los otros tres países baja menos y no se distingue del azar. La sobrestimación pasa de 29 % a 12 % en Colombia, de 26 % a 15 % en Brasil y de 39 % a 10 % en Ecuador. Darle una tendencia a la razón de sexos no violenta no sirve. El modelo de Colombia ya usaba esas edades.

## Qué falta

- **Ver si la razón de sexos hace falta cuando se conocen la edad y el total nacional.** En las pruebas casi no añade nada.
- **Comparar con los métodos publicados más cercanos** (Kobak y otros; Salomon y Murray; GBD) y hacer una búsqueda bibliográfica sistemática.

Todo esto se puede hacer con los datos disponibles. La comparación con los métodos publicados es lo que más probablemente pediría un revisor.

# 5. Componente 4: España

## Qué está hecho

El informe está completo. El 28 de diciembre se rehízo el ajuste por inscripción tardía con las causas detalladas de 1940–1961. El mismo día se midió aparte cuánto más mató el hambre a los hombres que a las mujeres, y se cruzaron las muertes en prisión por provincia. La violencia de 1940–1942 pasó de 61.000 a 65.000. Es un cambio pequeño, en parte por coincidencia: dos correcciones se compensan (sección 6.8 del informe). El 30 de diciembre se descontaron también el hambre y la enfermedad de 1936–1939, y la violencia de esos años pasó de 193.000 a 181.000 (sección 4.5 del informe). El mismo día, una referencia de 1947–1950 explicó el exceso de hombres de 1943–1946, y la violencia de esos años quedó en 29.000 (sección 6.11 del informe). Con el hambre de 1946 y ese cambio del nivel normal, la violencia de 1940–1942 pasó de 65.000 a 60.000 (sección 6.12). El 31 de diciembre se repartieron por provincia las muertes de guerra inscritas tarde: diez provincias reúnen el 65 % (sección 4.6). El mismo día se corrigió el exceso no violento de cada provincia por la población desplazada: cerca de un tercio del exceso del sureste republicano era más gente (sección 4.7). También se comprobó que la mayoría de los homicidios inscritos en 1940–1946 eran víctimas de la guerra en la zona republicana (sección 4.8). El 1 de enero de 2027 se midió cuánto puede equivocarse el nivel normal de muertes de hombres jóvenes, con cinco países donde se conoce la verdad (script 149): las cifras finales casi no cambian, y la prueba por edad de 1940–1942 baja de 60.000–88.000 a 53.000–80.000 (sección 6.14).

| Periodo | Resultado |
|---|---|
| 1936–1939 | 181.000 muertes violentas (178.000–185.000; de 160.000 a 225.000 con otros errores); el 88 % estaba registrado como homicidio, guerra o ejecución. Aparte, unos 12.400 hombres con edades de soldado murieron de enfermedad (sección 4.9) |
| 1940–1942 | 60.000 violentas (56.000–64.000; de 52.000 a 69.000 con otros supuestos) y unos 45.000 hombres de más por hambre y enfermedad |
| 1943–1946 | 29.000 violentas (27.000–33.000), más de la mitad de la guerra e inscritas tarde, y unos 10.000 hombres de más por el hambre de 1946 |
| Con la inscripción tardía (provisional) | Guerra, 239.000 (225.000–250.000; 205.000–290.000 con todos los errores); posguerra (1940–1946), 39.000 (25.000–55.000) |

Los resultados más novedosos son la separación entre hambre y violencia en la posguerra, y la prueba ciega del método.

## Qué falta en el informe

1. **Explicar la diferencia con Salas.** De sus tablas se deducen unas 108.200 muertes de la guerra inscritas después de 1939. En el registro hay entre 42.600 y 72.400. La diferencia está sobre todo en las ejecuciones: faltan al menos 22.700, frente a 13.000 muertes de guerra (sección 4.6). Salas casi seguro cuenta como de la guerra ejecuciones de posguerra: sin las inscritas en 1940–50, las 108.200 bajan a unas 93.900. Lo que falta sigue sin explicarse y hace falta el libro.
2. **Acotar más cuánto más mató el hambre a los hombres jóvenes** que a las mujeres. Medido en 1939–1940, subió su mortalidad 1,5 veces más (1,4–1,8). El hambre de 1946 es compatible con ese valor, pero no le pone techo. La edad de los muertos de 1940–1942 respalda las 60.000 y baja el extremo alto de 72.000 a 69.000 (sección 6.13). Es lo que más mueve esa cifra, y acotarlo más pide datos nuevos: la edad y la causa de los muertos en prisión.

## Mejoras posibles con los datos disponibles

Todos estos archivos están en `data_input/reference/`. El informe ya usa las muertes en prisión por provincia y la tabla de provincia, sexo, edad y causa de 1933–1940. De los demás usa poco o nada.

| Datos ya transcritos | Para qué sirven |
|---|---|
| Censos de 1930 y 1940 por provincia, sexo y edad | Pasar de razones a tasas. Las provincias infladas por refugiados en la guerra ya están corregidas con otros datos (sección 4.7) |
| Provincia, sexo y edad, 1947–1950, y 44 causas por provincia, 1941–1950 | Extender la serie hasta 1950 y ver dónde y cuándo se inscribieron muertes atrasadas |
| Causas violentas por edad, 1951–1979 | Fijar un nivel normal posterior. La inscripción tardía hasta 1961 ya está usada |
| Muertes por mes, 1926–1940 | Fechar el inicio del exceso nacional en 1936 y 1939 |

# 6. Componente 5: datos y biblioteca del DANE

## Qué está hecho

- **947 PDF en disco** e inventario de **29.722 tablas**, 3.101 de mortalidad. Es el recuento del 24 de diciembre.
- **Defunciones por departamento, sexo y edad** ya extraídas para 1923–1931, 1943–1944 y 1957–1978. Con las estadísticas vitales, la serie es continua desde 1957. En 1957 se estimó la edad del 13 % de las muertes.
- **Defunciones municipales por sexo** completas para 1958–1967, y sin sexo para parte de los departamentos en 1951–1953.

## Qué falta

- **Descargar unos 170 PDF**, según la lista de pendientes. El servidor corta la conexión a los scripts, así que hay que bajarlos a mano.

## Tablas identificadas en PDF que ya tenemos, sin transcribir

| Tabla | Utilidad |
|---|---|
| Omisión del censo de 1973 por edad y sexo, y por departamento (boletines 308 y 355) | Corregir denominadores |
| Nacimientos 1973–1984 por departamento y municipio, con retraso del registro | Mortalidad infantil y subregistro |
| Nacimientos 1915–1931 por departamento | Reconstruir la población antes de 1950 |
| Causas por edad 1987–1988, con estimación del subregistro (boletín 447) | Calibrar los años ochenta |

# 7. Datos adicionales que convendría buscar

La disponibilidad de estas fuentes viene de los inventarios del proyecto. No la verifiqué en línea.

## Colombia

| Prioridad | Qué buscar | Dónde | Qué resolvería |
|---|---|---|---|
| Alta | Homicidios por departamento, 1966–1978 | Archivo del DANE, *Revista Criminalidad*, Medicina Legal. Ningún PDF revisado los da para todos los departamentos; algunos anuarios departamentales, para el suyo | Solo se puede validar en parte |
| Alta | Homicidios por departamento en 1925–1926, 1932–1935, 1937, 1941–1942 y 1950, y separados de accidentes en 1943–1945 | Entre los 170 PDF pendientes; archivos departamentales | El comienzo de La Violencia; 1950 es el más importante |
| Alta | Microdatos censales de 1964 a 2005 | IPUMS International | Población por edad y departamento, migración y mortalidad infantil |
| Media | Definición y origen de la serie de la Policía 1962–2002 | Policía Nacional o quien entregó el archivo | Entender el salto de 1969 y poder citarla |
| Media | Homicidios por municipio desde 2003 | Medicina Legal (*Forensis*) y Policía (datos abiertos) | Medir el subregistro con tres fuentes |
| Media | Víctimas del conflicto por municipio | Observatorio de Memoria y Conflicto; Registro Único de Víctimas; JEP-CEV-HRDAG | Incluir las muertes no registradas |
| Media | Omisión censal por edad, 1985–2018 | Conciliaciones censales del DANE | Corregir denominadores recientes |
| Baja | Recuentos regionales de La Violencia | Guzmán, Fals Borda y Umaña; Oquist; archivos judiciales | Contraste externo para 1948–1953 |

## España

| Prioridad | Qué buscar | Qué resolvería |
|---|---|---|
| Alta | Salas Larrazábal (1977), en original | Las ~108.200 inscripciones tardías que no aparecen en el registro |
| Alta | Una muestra de libros del Registro Civil con fecha de muerte y de inscripción | Medir directamente la inscripción tardía |
| Media | Memorias de la Dirección General de Prisiones | Contrastar las muertes en prisión |
| Media | BOE de 1950–1953 | La caída sin explicar de 1951–1952 |
| Media | Recuentos de refugiados por provincia y exilio | Comprobar la corrección de la sección 4.7 y extenderla a 1939 |
| Baja | *España en llamas* (2003) y el camino de Málaga a Almería | Víctimas de bombardeos |

También hay que leer en original a Díez Nicolás (1985), Ortega y Silvestre (2006) y Del Arco Blanco (2021, 2025).


# 8. Orden recomendado

| Orden | Tarea | Esfuerzo | Por qué ahora |
|---|---|---|---|
| 1 | ~~Guardar en git los datos de 1915–1931 y 1940–1944~~ | Hecho | Terminado el 28 de diciembre |
| 2 | ~~Corregir el informe de España: sección 4.4, Lugo, secciones 2 y 8, HTML~~ | Hecho | Terminado el 28 de diciembre |
| 3 | ~~Añadir la razón de sexos de 15–44 años al modelo de Colombia~~ | Hecho | Terminado el 29 de diciembre |
| 4 | ~~Corregir los intervalos del modelo 65 y hacer la validación fuera de muestra~~ | Hecho | Terminado el 29 de diciembre |
| 5 | ~~Actualizar la base de mortalidad (scripts 60, 61 y 53)~~ | Hecho | Terminado el 28 de diciembre |
| 6 | ~~Estimar el efecto del hambre en España con la tabla de 1933–1940~~ | Hecho | Terminado el 28 de diciembre; la incertidumbre de 1940–1942 sigue dependiendo de ese efecto |
| 7 | ~~Ajuste departamental de 1951–2023~~ | Hecho | Terminado el 30 de diciembre |
| 8 | Buscar homicidios de 1950 y 1966–1978 | Incierto | Resultado no garantizado, pero sin sustituto |

**Primera publicación.** Recomiendo empezar por el artículo de método y validación en América. Es el componente que menos depende de datos por buscar, y da respaldo a los de España y Colombia. España sería el segundo, después de cotejar las cifras con el libro de Salas.

# 9. Mantenimiento del repositorio

- El README enlaza dos documentos que ya no existen: `report_missing_deaths_caribbean_09_2026.html` y `plan_cleanup_and_underregistration.md`.
- Los scripts 21 en adelante no están en `run_all.R`.
- Dos archivos de la OMS en `data_inter/` no tienen un script que los genere.
- El inventario general y el inventario de mortalidad son de noviembre y dan como huecos datos que ya están.
