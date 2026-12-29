---
title: "Un solo criterio para el subregistro de muertes violentas en Colombia"
subtitle: "Comparación de opciones, 1950-2023"
date: "29 de diciembre de 2026"
lang: es
---

*Script: `code/124_violent_underregistration_options.R`. Tablas: `output/tables/violent_underreg_options.csv`, `violent_underreg_evidence.csv` y `violent_underreg_option_c_steps.csv`. **Decisión del 29 de diciembre de 2026: opción C, la combinada.** Todavía no está aplicada: los scripts siguen con las reglas anteriores. Las cifras del script 67 se moverán un poco cuando se vuelva a correr el modelo 65; el 124 lee las tablas y se puede repetir.*

# 1. En breve

- **La opción escogida es la C, la combinada.** Aplica la corrección del script 67 hasta 1997, conserva las muertes del conflicto y los conteos externos que ya usa el 42, y suma cada muerte una sola vez.
- **A nivel nacional cambia poco frente a lo actual:** nada en 1950-1969 ni desde 1998; +3 % de muertes violentas en 1969-1977, +2 % en 1978-1984 y +5 % en 1985-1997. La esperanza de vida de los hombres baja como mucho 0,2 años.
- **El cálculo completo está en la sección 8:** fuentes, fórmulas, años y ejemplos.
- **Donde sí cambia es por departamento.** En el Caribe, los totales de 1985-1997 pasan de 1,3 a 1,7 veces lo registrado.
- **La diferencia de «3 % a 12 %» no es la que hay entre las dos series.** Es el tamaño de la corrección del 67 sobre sus propios registrados. Entre las series publicadas, la del 42 va de 7 % por debajo a 49 % por encima en 1950-1997, y queda de 9 % a 39 % por encima en 1998-2018.
- **El 42 no deja las muertes violentas sin corregir.** Les añade el conflicto y, a través del script 47, los conteos de la Policía y de Romero-Prieto y Meisel-Roca. Lo que no tiene es una corrección ligada a la calidad del registro.

# 2. Qué supone cada script

| | Script 42 (con el 47) | Script 67, escenario central |
|---|---|---|
| Punto de partida | Violentas registradas a nivel nacional | Violentas registradas que estima el modelo 65 en 15 unidades |
| Concepto desde 1979 | Homicidio, intención no determinada e intervención legal | El mismo |
| Concepto antes de 1979 | Homicidio en 1950-1967; desde 1968 también intención no determinada. 1970 y 1971 son aproximados | Homicidio de los anuarios hasta 1965; Policía y total nacional de la OMS después |
| Subregistro general | No lo corrige | Hasta 1997, divide por la completitud elevada a 0,41; desde 1998 no corrige |
| Conflicto, 1985-2018 | Suma los homicidios del conflicto que superan a los registrados, y las desapariciones | No los incluye |
| Conteos externos | Sube el total nacional hasta Romero-Prieto y Meisel-Roca (1950-1969) o la Policía (1962-1984), si alguno es mayor | Ninguno en el escenario central |
| Población para las tasas | Naciones Unidas (WPP 2024) | Censos y DANE |

*Completitud* es la parte de las muertes que llega a registrarse. *Theta* (0,41) indica cuánto del subregistro general afecta a los homicidios: 0 es nada y 1 es igual que a cualquier otra muerte.

Hay una **tercera regla**: el script 30 aplica a las violentas, fuera de 1985-2018, el factor de todas las muertes.

# 3. De dónde sale la diferencia

Diferencia entre la serie del 42 y la del 67, en porcentaje de la del 67. Las columnas suman el total.

| Periodo | Total | Criterio (theta) | Homicidios del conflicto | Desapariciones | Policía | Romero-Meisel | Registradas de partida |
|---|---|---|---|---|---|---|---|
| 1950-1961 | +24,0 | −7,4 | 0 | 0 | 0 | +30,1 | +1,3 |
| 1962-1968 | +40,3 | −4,3 | 0 | 0 | +25,8 | +21,3 | −2,6 |
| 1969-1977 | +0,2 | −3,3 | 0 | 0 | +0,1 | +1,0 | +2,5 |
| 1978-1984 | −1,5 | −6,0 | 0 | 0 | +6,0 | 0 | −1,6 |
| 1985-1997 | +3,8 | −5,5 | +0,4 | +9,2 | 0 | 0 | −0,3 |
| 1998-2018 | +24,0 | 0 | +3,6 | +20,9 | 0 | 0 | −0,5 |

- **El criterio de subregistro** explica entre 3 y 7 puntos hasta 1997, siempre en contra del 42.
- **El concepto** pesa más desde 1985: son sobre todo las desapariciones, que el 67 no cuenta.
- **Las fuentes externas** pesan más antes de 1969.
- **Las cifras registradas de partida** casi coinciden: la diferencia es de 3 puntos o menos por periodo.
- En las tasas hay una diferencia adicional, porque las poblaciones no son las mismas (4 % en 1950).

# 4. Qué evidencia hay

## A favor de corregir según la calidad del registro (67)

- **La comparación con la Policía da theta = 0,41.** El script 67 publica un error de cerca de 0,1 por cada medida de completitud. Volviendo a sortear los 23 departamentos, el intervalo del 95 % es de **0,25 a 0,68**: excluye tanto el 0 como el 1.
- **No depende mucho del concepto.** Solo con homicidios, sin intención no determinada, sale 0,35 (0,18 a 0,64).
- **En otros periodos sale parecido** (0,37 en 1962-1965 y 0,46 en 1979-1984), con errores de 0,2. En 1962-1965 no se distingue de cero.
- **El cambio de certificado de 1998 lo respalda.** Entre 1995-1997 y 1998-2000, en los 10 departamentos con peor registro las violentas registradas suben 51 % y la Policía no cambia. En los otros 13 no cambian las registradas y la Policía baja 6 %. No parece un aumento de la violencia, sino muertes que antes no se registraban. Ese salto equivale a una theta de 0,77, mayor que 0,41.
- **Desde 1998** theta baja a 0,14 y no se distingue de cero (−0,07 a 0,30).

## A favor de conservar lo que añade el 42

- **El conflicto falta de verdad en el registro.** El script 52 muestra que esas muertes no están bajo otra causa: como mucho lo estaría un 10 %. No entraron al registro.
- **Son muchas:** la estimación por sistemas múltiples añade unas 32.200 en 1985-1997 y 112.800 en 1998-2018, casi todas desapariciones. La regla del 67 las deja fuera.
- **Parecen muertes distintas de las que recupera theta.** En 1985-1997 lo que añade el conflicto casi no depende de la calidad del registro del departamento (pendiente de 0,12; de 0,00 a 0,31).
- **Antes de 1969 los conteos externos superan a lo que da theta.** La Policía está 27 % por encima de las registradas en 1962-1968, y theta solo añade 4,5 %.

## Lo que la evidencia no resuelve

- **Theta puede estar subestimada.** Si la Policía también cuenta peor donde el registro es malo, la pendiente sale demasiado baja.
- **Romero-Prieto y Meisel-Roca quizá no sea una prueba independiente.** En 1950-1951 su cifra equivale a dividir las registradas por la completitud general (1,32 y 1,29 frente a 1,32), es decir, a theta = 1. Después la supera (1,65 frente a 1,12 en 1967). El [resumen del trabajo](https://www.banrep.gov.co/es/analisis-demografico-violencia-colombia) dice que usan métodos para registros incompletos, pero no pude abrir el texto completo para ver cómo tratan las violentas.
- **El déficit de homicidios del conflicto es un mínimo.** Solo cuenta cuando el conflicto supera a *todas* las violentas registradas del mismo sexo y edad. En 1998-2018 los homicidios del conflicto equivalen al 92 % de las registradas, así que probablemente faltan más.

# 5. Las opciones

- **Solo lo registrado.** No añade nada. Sirve de referencia.
- **A. Regla actual del 42.** Registradas, conflicto y conteos externos.
- **B. Regla del 67 en todo el proyecto.** Registradas con theta hasta 1997, y nada más.
- **C. Combinada.** Tres pasos para no contar dos veces:
    1. Se corrigen las registradas con theta hasta 1997.
    2. En cada año, sexo y edad se toma el mayor entre ese resultado y los homicidios del conflicto. No se suman. Las desapariciones sí se suman, porque la Policía no las cuenta como homicidios.
    3. Si el total nacional queda por debajo de la Policía o de Romero-Meisel, sube hasta el mayor de los dos. Tampoco se suman.

**Muertes violentas** (entre paréntesis, tasa por 100.000)

| Periodo | Solo lo registrado | A. Actual | B. Regla del 67 | C. Combinada | C frente a A |
|---|---|---|---|---|---|
| 1950-1961 | 55.800 (33,7) | 73.600 (44,5) | 60.200 (36,4) | 73.600 (44,5) | 0 % |
| 1962-1968 | 32.100 (25,2) | 48.300 (38,0) | 33.500 (26,3) | 48.300 (38,0) | 0 % |
| 1969-1977 | 54.000 (26,9) | 54.600 (27,2) | 55.900 (27,8) | 56.200 (28,0) | +3,0 % |
| 1978-1984 | 62.300 (33,3) | 66.300 (35,4) | 66.200 (35,4) | 67.600 (36,1) | +1,9 % |
| 1985-1997 | 316.400 (73,4) | 348.700 (80,9) | 334.800 (77,7) | 366.400 (85,1) | +5,1 % |
| 1998-2018 | 458.000 (50,1) | 570.800 (62,5) | 458.000 (50,1) | 570.800 (62,5) | 0 % |
| 2019-2023 | 79.600 (31,1) | 79.600 (31,1) | 79.600 (31,1) | 79.600 (31,1) | 0 % |

**Esperanza de vida al nacer**, promedio del periodo, en años (hombres / mujeres)

| Periodo | Solo lo registrado | A. Actual | B. Regla del 67 | C. Combinada |
|---|---|---|---|---|
| 1950-1961 | 51,23 / 54,50 | 50,85 / 54,45 | 51,14 / 54,49 | 50,85 / 54,45 |
| 1962-1968 | 56,74 / 60,07 | 56,20 / 60,00 | 56,69 / 60,06 | 56,20 / 60,00 |
| 1969-1977 | 60,78 / 65,19 | 60,77 / 65,19 | 60,74 / 65,18 | 60,73 / 65,18 |
| 1978-1984 | 63,91 / 69,75 | 63,81 / 69,74 | 63,81 / 69,74 | 63,78 / 69,73 |
| 1985-1997 | 64,90 / 72,74 | 64,60 / 72,69 | 64,73 / 72,72 | 64,43 / 72,67 |
| 1998-2018 | 70,95 / 77,91 | 70,45 / 77,75 | 70,95 / 77,91 | 70,45 / 77,75 |
| 2019-2023 | 73,24 / 79,35 | 73,24 / 79,35 | 73,24 / 79,35 | 73,24 / 79,35 |

En todas las opciones solo cambian las muertes violentas; las demás causas y la mortalidad de menores de cinco años siguen igual. Armero (1985) está en la esperanza de vida, pero no en las muertes violentas.

![Tasas y esperanza de vida según la opción](../figures/06_components/violent_underreg_options.png)

- **Con B** la esperanza de vida de los hombres sube hasta 1,3 años (2002), porque desaparecen las muertes del conflicto que faltan en el registro.
- **Con C** el mayor cambio es de −0,21 años en los hombres (1991 y 1996) y −0,02 en las mujeres.

## Por departamento, 1985-1997

Total estimado por cada muerte violenta registrada, en las unidades donde más cambia:

| Unidad | Completitud | A. Actual | B. Regla del 67 | C. Combinada |
|---|---|---|---|---|
| Magdalena + Cesar | 0,43 | 1,26 | 1,42 | 1,66 |
| Bolívar + Córdoba + Sucre | 0,44 | 1,32 | 1,39 | 1,69 |
| Territorios | 0,51 | 1,34 | 1,32 | 1,64 |
| Nariño | 0,54 | 1,11 | 1,30 | 1,40 |
| Cauca | 0,59 | 1,09 | 1,23 | 1,32 |
| Antioquia | 1,00 | 1,09 | 1,00 | 1,09 |

A es aquí registradas más conflicto, como en el script 50. El script 53 además usa la Policía por departamento y da 1,55 y 1,46 en las dos primeras filas. C está calculada sin ajustar la suma de las unidades al total nacional; al aplicarla habría que hacerlo.

## Qué pasa si theta es otra

| Opción C, 1985-1997 | Muertes frente a A | Esperanza de vida, hombres |
|---|---|---|
| Theta = 0,25 | +3,0 % | −0,10 |
| Theta = 0,41 | +5,1 % | −0,17 |
| Theta = 0,68 | +9,4 % | −0,32 |
| Theta = 1 | +15,7 % | −0,53 |

Sin Romero-Prieto y Meisel-Roca, C baja 18 % en 1950-1961 y 15 % en 1962-1968. **El nivel de La Violencia depende de esa fuente mucho más que de theta.** Sumar todo sin cuidado daría 6 % de más en 1950-1961 y 4 % en 1978-1984, frente a C.

# 6. Qué habría que rehacer

| Opción | Cambiar código | Volver a correr | Salidas que cambian |
|---|---|---|---|
| A | 67 (quitar la corrección y tomar el nivel del 42 y el 53) y 30 | 67 | Totales por unidad del 67; sección 6 del documento del modelo |
| B | 42, 47 (dejar solo Armero), 50, 53 y 30 | 42, 44, 45, 46, 47, 50, 53 y 62 | Serie nacional y departamental ajustada, serie 1923-2023 del 53, base ajustada del 62 y esperanza de vida |
| C | 42, 47, 50, 53, 67 y 30 | Los de B y el 67 | Las de B y los totales por unidad del 67 |

- **No hay que rehacer** los modelos 65, 66, 68 y 69: trabajan con homicidios registrados.
- **En B y C hay un orden circular:** el 67 lee las tasas no violentas del 42, y el 42 necesitaría el factor del 67. Se resuelve calculando primero lo no violento, luego el factor y al final las violentas.
- **De paso, un detalle del 67:** toma como no violentas las muertes que añade el 47. En 1985 eso incluye Armero e infla en 13,5 % las no violentas esperadas. La completitud nacional que usa no cambia (0,845 en ambos casos); no calculé el efecto por unidad.

# 7. Por qué la opción C

**Opción C, con theta = 0,41 y su intervalo de 0,25 a 0,68 como sensibilidad.**

1. **Es la única que respeta las dos evidencias.** A ignora que el subregistro depende del departamento; B ignora un conflicto que el registro no vio.
2. **Cambia poco lo ya publicado a nivel nacional** y corrige donde está el problema, en los departamentos con mal registro.
3. **Deja una sola regla** para las series nacional y departamentales.

**Límites:**

- Theta se mide con 1985-1997 y se aplica desde 1950, cuando no hay una prueba comparable.
- Se aplica el mismo factor nacional a todos los sexos y edades.
- Puede quedar algo de doble conteo si la Policía contó como homicidio a alguna persona que también figura como desaparecida.
- En 1950-1968 el resultado es el de los conteos externos, no el de theta. Conviene revisar el método de Romero-Prieto y Meisel-Roca antes de publicar ese tramo.
- En 1998-2018 el total es probablemente un mínimo.

**Cuándo habría convenido otra:** A, si se prefiere no tocar la serie nacional y aceptar que los departamentos con mal registro queden bajos; B, solo si el concepto deseado es homicidios sin desapariciones.

# 8. Cómo se calcula la opción C, paso a paso

Esta sección describe el cálculo nacional que ya hace el script 124. El cálculo por departamento está al final y es todavía un plan. El detalle de cada año está en `output/tables/violent_underreg_option_c_steps.csv`.

## 8.1 Las fuentes

| Dato | Qué es | Años | Script |
|---|---|---|---|
| $V$ | Violentas registradas, por año, sexo y edad | 1950-2023 | 40 |
| $H_d$ | Homicidios registrados de cada unidad, según el modelo departamental | 1950-1997 | 65 |
| $C_d$ | Completitud del registro de muertes no violentas de cada unidad | 1950-1997 | 67 |
| $\theta$ | Cuánto del subregistro general afecta a los homicidios (0,41) | Medida en 1985-1997 | 67 |
| $M$ | Homicidios del conflicto, estimados por sistemas múltiples | 1985-2018 | 27 |
| $S$ | Desapariciones forzadas, de la misma estimación | 1985-2018 | 27 |
| $P$ | Homicidios contados por la Policía, total nacional | 1962-2002 | 47 |
| $R$ | Muertes violentas de Romero-Prieto y Meisel-Roca, total nacional | 1950-1969 | 47 |

Las violentas registradas salen de distintas fuentes: el anuario del DANE en 1950-1952, la OMS en 1953-1977 (con cuadros del DANE en 1973 y 1978) y los microdatos del DANE desde 1979. 1970 usa una lista de causas más gruesa y 1971 está interpolado, porque no hay detalle de causas.

## 8.2 Los cuatro pasos

**Paso 1. Corregir lo registrado según la calidad del registro.** Primero se obtiene un factor nacional por año $t$. Cada unidad $d$ pesa según sus homicidios:

$$f_t = \frac{\sum_d H_{d,t}\, C_{d,t}^{-\theta}}{\sum_d H_{d,t}} \quad \text{hasta 1997}, \qquad f_t = 1 \quad \text{desde 1998}$$

Ese factor multiplica las registradas de cada sexo $s$ y edad $x$: $V_{s,x,t} \times f_t$. Por ejemplo, una unidad que registra la mitad de sus muertes ($C = 0{,}5$) recibe un factor de $0{,}5^{-0{,}41} = 1{,}33$, y no de 2, porque los homicidios se registran mejor que las demás muertes.

**Paso 2. Comparar con los homicidios del conflicto.** Se toma el mayor de los dos números, no la suma, porque los homicidios del conflicto también pueden estar registrados:

$$\max\left(V_{s,x,t}\, f_t,\; M_{s,x,t}\right)$$

**Paso 3. Sumar las desapariciones.** Se suman enteras, porque son personas distintas de las víctimas de homicidio y no se encontraron en el registro:

$$B_{s,x,t} = \max\left(V_{s,x,t}\, f_t,\; M_{s,x,t}\right) + S_{s,x,t}$$

**Paso 4. Comparar con los conteos nacionales externos.** Si la suma del año queda por debajo de la Policía o de Romero-Meisel, sube hasta el mayor de los dos:

$$T_t = \max\left(\sum_{s,x} B_{s,x,t},\; P_t,\; R_t\right)$$

Lo que falta para llegar a $T_t$ se reparte por sexo y edad como las violentas registradas de ese año.

## 8.3 Qué actúa en cada año

| Años | Theta | Conflicto y desapariciones | Lo que fija el total nacional |
|---|---|---|---|
| 1950-1967 y 1969 | Sí, pero queda por debajo | No hay datos | Romero-Prieto y Meisel-Roca |
| 1968 y 1979-1981 | Sí, pero queda por debajo | No hay datos | Policía |
| 1970-1978 y 1982-1984 | Sí | No hay datos | Registradas con theta |
| 1985-1997 | Sí | Sí | Registradas con theta, más desapariciones |
| 1998-2018 | No | Sí | Registradas, más conflicto y desapariciones |
| 2019-2023 | No | No hay datos | Registradas |

En los años de las dos primeras filas, theta no cambia el total nacional. Al aplicar la opción por departamento, sí influirá en el reparto.

## 8.4 Cómo se evita contar dos veces

| Riesgo | Qué se hace |
|---|---|
| Un homicidio del conflicto que sí se registró | Paso 2: el mayor, no la suma |
| Un homicidio del conflicto que theta ya recupera | Paso 2: la comparación se hace después de corregir con theta |
| Una muerte que cuentan la Policía o Romero-Meisel y que ya está en el total | Paso 4: el mayor, no la suma |
| Una persona desaparecida que también figura como homicidio del conflicto | La fuente separa las dos listas |
| Una persona desaparecida que la Policía contó como homicidio | **No se corrige.** Se supone que son pocas |

## 8.5 Ejemplos con cifras

**Total nacional en tres años**

| | 1958 | 1990 | 2002 |
|---|---|---|---|
| Violentas registradas | 6.966 | 24.674 | 34.080 |
| Factor de theta | 1,066 | 1,054 | 1 |
| Paso 1: añade theta | +457 | +1.341 | 0 |
| Paso 2: añade el conflicto | 0 | +45 | +4.378 |
| Paso 3: añade desapariciones | 0 | +2.363 | +8.753 |
| Suma antes del paso 4 | 7.423 | 28.423 | 47.211 |
| Policía | sin dato | 24.308 | 28.837 |
| Romero-Meisel | 9.417 | sin dato | sin dato |
| Paso 4: añade el conteo externo | +1.994 | 0 | 0 |
| **Total con la opción C** | **9.417** | **28.423** | **47.211** |
| Total con la regla anterior | 9.417 | 27.093 | 47.211 |

**Un grupo de edad: hombres de 30 a 34 años en 2002.** Hay 4.205 violentas registradas y el factor es 1. La estimación del conflicto da 4.878 homicidios, que es más, así que se toma 4.878. Se suman 1.063 desapariciones y quedan 5.941. Sumarlo todo daría 10.146 y contaría dos veces los homicidios del conflicto ya registrados.

## 8.6 Cómo entra en la mortalidad total

La opción C solo cambia las muertes violentas. Las demás partes siguen como en el script 42:

| Parte | Qué se hace |
|---|---|
| Menores de cinco años | Tasa total de UN IGME. Las violentas se descuentan de ella y no la aumentan, salvo lo que se añade en el paso 4 y Armero |
| Muertes naturales, 5-64 años | Registradas divididas por la completitud, y suavizadas hasta 2019 |
| Muertes naturales, 65 años y más | Nivel de las muertes corregidas, con el patrón de edad de Naciones Unidas |
| Accidentes, suicidios y otras externas | Registradas divididas por la completitud |
| Armero, 1985 | 22.654 muertes, aparte de las violentas |

La tasa de cada edad es la suma de las partes. Con esas tasas se calcula la tabla de vida, con la misma función del 42.

## 8.7 Por departamento: plan, sin aplicar

1. Corregir las registradas de cada departamento con **su propia** completitud: $V_d \times C_d^{-\theta}$, y no con el factor nacional.
2. Compararlas con los homicidios del conflicto del departamento (script 51) y sumar sus desapariciones.
3. Comparar con la Policía del departamento, donde existe, como ya hace el 53.
4. Ajustar la suma de los departamentos al total nacional de la opción C.

Falta decidir cómo pasar la completitud de las 15 unidades del 67 a los departamentos actuales. Lo más simple es dar a cada departamento la de su unidad.

## 8.8 Comprobaciones del script 124

El script se detiene si alguna falla:

- Con la regla anterior reproduce las muertes violentas de los scripts 42 y 47 y la esperanza de vida publicada.
- Reproduce el factor nacional y la theta del script 67.
- Las partes de la diferencia entre las dos series suman el total.
- Los cuatro pasos de cada año suman el total de la opción C.
