---
title: "Un solo criterio para el subregistro de muertes violentas en Colombia"
subtitle: "Comparación de opciones, 1950-2023"
date: "31 de diciembre de 2026"
lang: es
---

*Script: `code/124_violent_underregistration_options.R`. Tablas: `output/tables/violent_underreg_options.csv`, `violent_underreg_evidence.csv` y `violent_underreg_option_c_steps.csv`. **Decisión del 29 de diciembre de 2026: opción C, la combinada.** Está aplicada en los scripts 30, 42, 47, 50, 53, 62 y 67, a través de `code/48_violent_rule.R`. El 30 de diciembre se quitaron los suicidios de la cifra de Romero-Prieto y Meisel-Roca (sección 8.8); todas las opciones de este documento se calculan ya sin ellos. **El 31 de diciembre theta pasó de 0,41 a 0,47**, al corregir la población con que se mide la completitud (sección 4). Cifras calculadas con el modelo 65 que está en `main` desde el 30 de diciembre (con los intervalos corregidos; las estimaciones centrales no cambiaron). Se moverán un poco si se vuelven a correr; el 124 lee las tablas y se puede repetir.*

# 1. En breve

- **La opción escogida es la C, la combinada.** Aplica la corrección del script 67 hasta 1997, conserva las muertes del conflicto y los conteos externos que ya usa el 42, y suma cada muerte una sola vez.
- **A nivel nacional cambia poco frente a la regla anterior:** nada en 1950-1968 ni desde 1998; +4 % de muertes violentas en 1969-1977, +3 % en 1978-1984 y +6 % en 1985-1997. La esperanza de vida de los hombres baja como mucho 0,25 años.
- **Aparte, se corrigió un doble conteo de suicidios.** Baja las muertes violentas publicadas 5 % en 1950-1961 y 11 % en 1962-1968, y sube la esperanza de vida de los hombres hasta 0,3 años (1965).
- **El cálculo completo está en la sección 8:** fuentes, fórmulas, años, ejemplos y resultados por departamento.
- **El resultado nacional es bastante firme desde 1970; el de los departamentos con mal registro, mucho menos** (sección 9).
- **Donde sí cambia es por departamento.** En el Caribe, los totales de 1985-1997 pasan de 1,3 a casi 1,8 veces lo registrado.
- **La diferencia de «3 % a 12 %» no es la que hay entre las dos series.** Es el tamaño de la corrección del 67 sobre sus propios registrados. Entre las series publicadas, la del 42 (con la regla anterior) va de 8 % por debajo a 35 % por encima en 1950-1997, y queda de 9 % a 39 % por encima en 1998-2018.
- **El 42 no deja las muertes violentas sin corregir.** Les añade el conflicto y, a través del script 47, los conteos de la Policía y de Romero-Prieto y Meisel-Roca. Lo que no tiene es una corrección ligada a la calidad del registro.

# 2. Qué suponía cada script

*Las secciones 2 a 7 comparan las reglas que había antes de aplicar la opción C.*

| | Script 42 (con el 47) | Script 67, escenario central |
|---|---|---|
| Punto de partida | Violentas registradas a nivel nacional | Violentas registradas que estima el modelo 65 en 15 unidades |
| Concepto desde 1979 | Homicidio, intención no determinada e intervención legal | El mismo |
| Concepto antes de 1979 | Homicidio en 1950-1967; desde 1968 también intención no determinada. 1970 y 1971 son aproximados | Homicidio de los anuarios hasta 1965; Policía y total nacional de la OMS después |
| Subregistro general | No lo corrige | Hasta 1997, divide por la completitud elevada a 0,47; desde 1998 no corrige |
| Conflicto, 1985-2018 | Suma los homicidios del conflicto que superan a los registrados, y las desapariciones | No los incluye |
| Conteos externos | Sube el total nacional hasta Romero-Prieto y Meisel-Roca (1950-1969, sin suicidios) o la Policía (1962-1984), si alguno es mayor | Ninguno en el escenario central |
| Población para las tasas | Naciones Unidas (WPP 2024) | Censos y DANE |

*Completitud* es la parte de las muertes que llega a registrarse. *Theta* (0,47) indica cuánto del subregistro general afecta a los homicidios: 0 es nada y 1 es igual que a cualquier otra muerte.

Hay una **tercera regla**: el script 30 aplica a las violentas, fuera de 1985-2018, el factor de todas las muertes.

# 3. De dónde sale la diferencia

Diferencia entre la serie del 42 y la del 67, en porcentaje de la del 67. Las columnas suman el total.

| Periodo | Total | Criterio (theta) | Homicidios del conflicto | Desapariciones | Policía | Romero-Meisel | Registradas de partida |
|---|---|---|---|---|---|---|---|
| 1950-1961 | +18,0 | −6,6 | 0 | 0 | 0 | +24,0 | +0,7 |
| 1962-1968 | +24,4 | −4,9 | 0 | 0 | +25,7 | +6,2 | −2,6 |
| 1969-1977 | −1,3 | −3,8 | 0 | 0 | +0,1 | 0 | +2,5 |
| 1978-1984 | −2,5 | −6,9 | 0 | 0 | +6,0 | 0 | −1,5 |
| 1985-1997 | +2,8 | −6,4 | +0,4 | +9,1 | 0 | 0 | −0,3 |
| 1998-2018 | +24,0 | 0 | +3,6 | +20,9 | 0 | 0 | −0,5 |

- **El criterio de subregistro** explica entre 4 y 7 puntos hasta 1997, siempre en contra del 42.
- **El concepto** pesa más desde 1985: son sobre todo las desapariciones, que el 67 no cuenta.
- **Las fuentes externas** pesan más antes de 1969.
- **Las cifras registradas de partida** casi coinciden: la diferencia es de 3 puntos o menos por periodo.
- En las tasas hay una diferencia adicional, porque las poblaciones no son las mismas (4 % en 1950).

# 4. Qué evidencia hay

## A favor de corregir según la calidad del registro (67)

- **La comparación con la Policía da theta = 0,47.** El script 67 publica un error de cerca de 0,1 por cada medida de completitud. Volviendo a sortear los 23 departamentos, el intervalo del 95 % es de **0,30 a 0,85**: excluye tanto el 0 como el 1.
- **No depende mucho del concepto.** Solo con homicidios, sin intención no determinada, sale 0,43 (0,25 a 0,81).
- **En otros periodos sale parecido** (0,36 en 1962-1965 y 0,46 en 1979-1984), con errores de 0,2. En 1962-1965 no se distingue de cero.
- **El cambio de certificado de 1998 lo respalda.** Entre 1995-1997 y 1998-2000, en los 6 departamentos con peor registro las violentas registradas suben 53 % y la Policía baja 3 %. En los otros 17 las registradas suben 4 % y la Policía baja 5 %. No parece un aumento de la violencia, sino muertes que antes no se registraban. Ese salto equivale a una theta de 0,70, mayor que 0,47.
- **Desde 1998** theta baja a 0,18 y no se distingue de cero (−0,08 a 0,38).

### Por qué theta pasó de 0,41 a 0,47

Theta compara, entre departamentos, la razón Policía/registro con la completitud. Dos de las tres medidas de completitud (balances de los scripts 10 y 18) usaban la población del DANE, que en 1985 tiene 400.000 personas de 80 años o más; Naciones Unidas (WPP 2024) da 158.000. Ese exceso hacía parecer el registro peor de lo que era. Desde el 31 de diciembre los scripts 10, 18 y 33 escalan la población a WPP por año, sexo y edad (script 138).

| Pendiente, 1985-1997 | Antes | Con tope de 1 (**usada**) | Sin tope |
|---|---|---|---|
| Balance de crecimiento (10) | 0,42 | 0,49 | 0,43 |
| Balance y generaciones extintas (18) | 0,38 | 0,48 | 0,43 |
| Adair-Lopez (33) | 0,42 | 0,43 | 0,43 |
| **Theta (promedio)** | **0,41** | **0,47** | **0,43** |

- **El tope.** Una de cada cuatro medidas pasa ahora de 1 (Caldas llega a 1,40), y una completitud mayor de 1 no es posible. Se mantiene el tope de 1, que ya era parte de la regla y también limita el índice al que se aplica theta. Decisión del usuario, 31 de diciembre.
- **Los datos no distinguen entre 0,43 y 0,47:** los intervalos se superponen casi por completo.
- **El efecto es pequeño:** las muertes violentas nacionales suben 0,6 % en 1969-1977, 0,7 % en 1978-1984 y 0,9 % en 1985-1997. La esperanza de vida de los hombres baja 0,04 años como máximo. Por departamento, entre 3 % y 4 % más en 1985-1997 donde el registro es malo.

## A favor de conservar lo que añade el 42

- **El conflicto falta de verdad en el registro.** El script 52 muestra que esas muertes no están bajo otra causa: como mucho lo estaría un 10 %. No entraron al registro.
- **Son muchas:** la estimación por sistemas múltiples añade unas 32.200 en 1985-1997 y 112.800 en 1998-2018, casi todas desapariciones. La regla del 67 las deja fuera.
- **Parecen muertes distintas de las que recupera theta.** En 1985-1997 lo que añade el conflicto casi no depende de la calidad del registro del departamento (pendiente de 0,13; de 0,00 a 0,39).
- **Antes de 1969 los conteos externos superan a lo que da theta.** La Policía está 27 % por encima de las registradas en 1962-1968, y theta solo añade 5,1 %.

## Lo que la evidencia no resuelve

- **Theta puede estar subestimada.** Si la Policía también cuenta peor donde el registro es malo, la pendiente sale demasiado baja.
- **Romero-Prieto y Meisel-Roca no es una prueba independiente de theta.** El artículo multiplica la mortalidad de sus tablas de vida por la proporción de muertes violentas del registro, es decir, supone que las violentas se omiten igual que las demás (theta = 1). Sin suicidios, su cifra supera a las registradas en 26 % en 1950-1961; con theta = 1, el factor nacional daría 18 %.
- **La Policía sí es independiente, pero no apunta siempre hacia arriba.** Frente a las registradas, está 5 % por debajo en 1962, 47 % por encima en 1967 y 9 % por debajo en 1969-1977. Un cambio tan rápido puede deberse en parte a cómo se clasificaban las muertes. Por eso no se cambia la theta de antes de 1985.
- **El déficit de homicidios del conflicto es un mínimo.** Solo cuenta cuando el conflicto supera a *todas* las violentas registradas del mismo sexo y edad. En 1998-2018 los homicidios del conflicto equivalen al 92 % de las registradas, así que probablemente faltan más.

# 5. Las opciones

- **Solo lo registrado.** No añade nada. Sirve de referencia.
- **A. Regla anterior del 42.** Registradas, conflicto y conteos externos.
- **B. Regla del 67 en todo el proyecto.** Registradas con theta hasta 1997, y nada más.
- **C. Combinada.** Tres pasos para no contar dos veces:
    1. Se corrigen las registradas con theta hasta 1997.
    2. En cada año, sexo y edad se toma el mayor entre ese resultado y los homicidios del conflicto. No se suman. Las desapariciones sí se suman, porque la Policía no las cuenta como homicidios.
    3. Si el total nacional queda por debajo de la Policía o de Romero-Meisel, sube hasta el mayor de los dos. Tampoco se suman.

**Muertes violentas** (entre paréntesis, tasa por 100.000)

| Periodo | Solo lo registrado | A. Anterior | B. Regla del 67 | C. Combinada | C frente a A |
|---|---|---|---|---|---|
| 1950-1961 | 55.800 (33,7) | 70.000 (42,3) | 59.700 (36,1) | 70.000 (42,3) | 0 % |
| 1962-1968 | 32.100 (25,2) | 43.100 (33,9) | 33.700 (26,5) | 43.100 (33,9) | 0 % |
| 1969-1977 | 54.000 (26,9) | 54.100 (26,9) | 56.200 (27,9) | 56.200 (27,9) | +3,9 % |
| 1978-1984 | 62.300 (33,3) | 66.300 (35,4) | 66.900 (35,7) | 68.000 (36,3) | +2,5 % |
| 1985-1997 | 316.400 (73,4) | 348.700 (80,9) | 338.100 (78,5) | 369.700 (85,8) | +6,0 % |
| 1998-2018 | 458.000 (50,1) | 570.800 (62,5) | 458.000 (50,1) | 570.800 (62,5) | 0 % |
| 2019-2023 | 79.600 (31,1) | 79.600 (31,1) | 79.600 (31,1) | 79.600 (31,1) | 0 % |

**Esperanza de vida al nacer**, promedio del periodo, en años (hombres / mujeres)

| Periodo | Solo lo registrado | A. Anterior | B. Regla del 67 | C. Combinada |
|---|---|---|---|---|
| 1950-1961 | 50,14 / 53,32 | 49,84 / 53,28 | 50,05 / 53,31 | 49,84 / 53,29 |
| 1962-1968 | 55,85 / 59,13 | 55,49 / 59,08 | 55,79 / 59,12 | 55,49 / 59,08 |
| 1969-1977 | 60,29 / 64,65 | 60,29 / 64,65 | 60,25 / 64,64 | 60,25 / 64,64 |
| 1978-1984 | 63,82 / 69,65 | 63,72 / 69,63 | 63,71 / 69,63 | 63,69 / 69,63 |
| 1985-1997 | 64,89 / 72,72 | 64,59 / 72,67 | 64,68 / 72,70 | 64,39 / 72,65 |
| 1998-2018 | 70,90 / 77,86 | 70,39 / 77,69 | 70,90 / 77,86 | 70,39 / 77,69 |
| 2019-2023 | 73,16 / 79,28 | 73,16 / 79,28 | 73,16 / 79,28 | 73,16 / 79,28 |

En todas las opciones solo cambian las muertes violentas; las demás causas y la mortalidad de menores de cinco años son iguales en todas. Desde el 31 de diciembre, la mortalidad de 1-4 años está corregida por subregistro y la de menores de 1 año es la de UN IGME sin rebajas; eso baja la esperanza de vida de todas las opciones por igual. Armero (1985) está en la esperanza de vida, pero no en las muertes violentas.

![Tasas y esperanza de vida según la opción](../figures/06_components/violent_underreg_options.png)

- **Con B** la esperanza de vida de los hombres sube hasta 1,3 años (2002), porque desaparecen las muertes del conflicto que faltan en el registro.
- **Con C** el mayor cambio es de −0,25 años en los hombres (1996) y −0,02 en las mujeres.

## Por departamento, 1985-1997

Total estimado por cada muerte violenta registrada, en las unidades donde más cambia:

| Unidad | Completitud | A. Anterior | B. Regla del 67 | C. Combinada |
|---|---|---|---|---|
| Magdalena + Cesar | 0,43 | 1,26 | 1,51 | 1,74 |
| Bolívar + Córdoba + Sucre | 0,44 | 1,32 | 1,46 | 1,76 |
| Territorios | 0,51 | 1,34 | 1,37 | 1,70 |
| Nariño | 0,54 | 1,11 | 1,35 | 1,46 |
| Cauca | 0,60 | 1,09 | 1,27 | 1,36 |
| Antioquia | 1,00 | 1,09 | 1,00 | 1,09 |

A es aquí registradas más conflicto, como hacía el script 50. El script 53 además usa la Policía por departamento: daba 1,55 y 1,46 en las dos primeras filas, y con la opción C da 1,82 y 1,74. C está calculada aquí sin ajustar la suma de las unidades al total nacional. Los scripts sí la ajustan (sección 8.7).

## Qué pasa si theta es otra

| Opción C, 1985-1997 | Muertes frente a A | Esperanza de vida, hombres |
|---|---|---|
| Theta = 0,30 | +3,6 % | −0,12 |
| Theta = 0,47 | +6,0 % | −0,20 |
| Theta = 0,85 | +12,6 % | −0,42 |
| Theta = 1 | +15,7 % | −0,53 |

Sin Romero-Prieto y Meisel-Roca, C baja 15 % en 1950-1961 y 4 % en 1962-1968. **Hasta 1963 el nivel depende de esa fuente mucho más que de theta.** Sumar todo sin cuidado daría 6 % de más en 1950-1961 y 4 % en 1978-1984, frente a C.

# 6. Qué había que rehacer

*La fila C está hecha. El 44, 45 y 46 también se repitieron.*

| Opción | Cambiar código | Volver a correr | Salidas que cambian |
|---|---|---|---|
| A | 67 (quitar la corrección y tomar el nivel del 42 y el 53) y 30 | 67 | Totales por unidad del 67; sección 6 del documento del modelo |
| B | 42, 47 (dejar solo Armero), 50, 53 y 30 | 42, 44, 45, 46, 47, 50, 53 y 62 | Serie nacional y departamental ajustada, serie 1923-2023 del 53, base ajustada del 62 y esperanza de vida |
| C | 42, 47, 50, 53, 67 y 30 | Los de B y el 67 | Las de B y los totales por unidad del 67 |

- **No hay que rehacer** los modelos 65, 66, 68 y 69: trabajan con homicidios registrados.
- **En B y C hay un orden circular:** el 67 lee las tasas no violentas del 42, y el 42 necesita el factor del 67. No es un problema: las tasas no violentas desde los 5 años son idénticas con las dos reglas. Al repetir el 65 hay que correr 67, 47, 42, 53, 50, 30, 62 y 124, y otra vez el 67. Si cambia theta, hay que repetir 67, 47 y 42 una segunda vez antes de seguir: por debajo de los 5 años las no violentas se obtienen restando las violentas, y eso mueve muy poco el índice.
- **De paso, se corrigió un detalle del 67:** tomaba como no violentas las muertes que añade el 47. En 1985 eso incluía Armero e inflaba en 13,5 % las no violentas esperadas. Ya no las incluye. El índice de completitud cambia 0,016 o menos, solo en 1983-1986, y el factor nacional 0,001 o menos.

# 7. Por qué la opción C

**Opción C, con theta = 0,47 y su intervalo de 0,30 a 0,85 como sensibilidad.**

1. **Es la única que respeta las dos evidencias.** A ignora que el subregistro depende del departamento; B ignora un conflicto que el registro no vio.
2. **Cambia poco lo ya publicado a nivel nacional** y corrige donde está el problema, en los departamentos con mal registro.
3. **Deja una sola regla** para las series nacional y departamentales.

**Límites:**

- Theta se mide con 1985-1997 y se aplica desde 1950, cuando no hay una prueba comparable.
- Se aplica el mismo factor nacional a todos los sexos y edades.
- Puede quedar algo de doble conteo si la Policía contó como homicidio a alguna persona que también figura como desaparecida.
- En 1950-1968 el resultado es el de los conteos externos, no el de theta = 0,47. En 1950-1963 equivale a suponer una theta de 1 o algo mayor (sección 4).
- En 1998-2018 el total es probablemente un mínimo.

**Cuándo habría convenido otra:** A, si se prefiere no tocar la serie nacional y aceptar que los departamentos con mal registro queden bajos; B, solo si el concepto deseado es homicidios sin desapariciones.

# 8. Cómo se calcula la opción C, paso a paso

La regla está escrita una sola vez, en `code/48_violent_rule.R`, y la usan los demás scripts. El 42 hace los pasos 1 a 3 y el 47 el paso 4. El detalle de cada año está en `output/tables/violent_underreg_option_c_steps.csv`.

## 8.1 Las fuentes

| Dato | Qué es | Años | Script |
|---|---|---|---|
| $V$ | Violentas registradas, por año, sexo y edad | 1950-2023 | 40 |
| $H_d$ | Homicidios registrados de cada unidad, según el modelo departamental | 1950-1997 | 65 |
| $C_d$ | Completitud del registro de muertes no violentas de cada unidad | 1950-1997 | 67 |
| $\theta$ | Cuánto del subregistro general afecta a los homicidios (0,47) | Medida en 1985-1997 | 67 |
| $M$ | Homicidios del conflicto, estimados por sistemas múltiples | 1985-2018 | 27 |
| $S$ | Desapariciones forzadas, de la misma estimación | 1985-2018 | 27 |
| $P$ | Homicidios contados por la Policía, total nacional | 1962-2002 | 47 |
| $R$ | Homicidios de Romero-Prieto y Meisel-Roca, total nacional, sin suicidios (8.8) | 1950-1969 | 48 |

Las violentas registradas salen de distintas fuentes: el anuario del DANE en 1950-1952, la OMS en 1953-1977 (con cuadros del DANE en 1973 y 1978) y los microdatos del DANE desde 1979. 1970 usa una lista de causas más gruesa y 1971 está interpolado, porque no hay detalle de causas.

## 8.2 Los cuatro pasos

**Paso 1. Corregir lo registrado según la calidad del registro.** Primero se obtiene un factor nacional por año $t$. Cada unidad $d$ pesa según sus homicidios:

$$f_t = \frac{\sum_d H_{d,t}\, C_{d,t}^{-\theta}}{\sum_d H_{d,t}} \quad \text{hasta 1997}, \qquad f_t = 1 \quad \text{desde 1998}$$

Ese factor multiplica las registradas de cada sexo $s$ y edad $x$: $V_{s,x,t} \times f_t$. Por ejemplo, una unidad que registra la mitad de sus muertes ($C = 0{,}5$) recibe un factor de $0{,}5^{-0{,}47} = 1{,}39$, y no de 2, porque los homicidios se registran mejor que las demás muertes.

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
| 1950-1963 | Sí, pero queda por debajo | No hay datos | Romero-Prieto y Meisel-Roca |
| 1964-1968 y 1979-1981 | Sí, pero queda por debajo | No hay datos | Policía |
| 1969-1978 y 1982-1984 | Sí | No hay datos | Registradas con theta |
| 1985-1997 | Sí | Sí | Registradas con theta, más desapariciones |
| 1998-2018 | No | Sí | Registradas, más conflicto y desapariciones |
| 2019-2023 | No | No hay datos | Registradas |

En los años de las dos primeras filas, theta no cambia el total nacional. Sí cambia el reparto entre departamentos.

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
| Factor de theta | 1,053 | 1,064 | 1 |
| Paso 1: añade theta | +373 | +1.586 | 0 |
| Paso 2: añade el conflicto | 0 | +44 | +4.378 |
| Paso 3: añade desapariciones | 0 | +2.363 | +8.753 |
| Suma antes del paso 4 | 7.339 | 28.666 | 47.211 |
| Policía | sin dato | 24.308 | 28.837 |
| Romero-Meisel, sin suicidios | 8.986 | sin dato | sin dato |
| Paso 4: añade el conteo externo | +1.647 | 0 | 0 |
| **Total con la opción C** | **8.986** | **28.666** | **47.211** |
| Total con la regla anterior, sin suicidios | 8.986 | 27.093 | 47.211 |

**Un grupo de edad: hombres de 30 a 34 años en 2002.** Hay 4.205 violentas registradas y el factor es 1. La estimación del conflicto da 4.878 homicidios, que es más, así que se toma 4.878. Se suman 1.063 desapariciones y quedan 5.941. Sumarlo todo daría 10.146 y contaría dos veces los homicidios del conflicto ya registrados.

## 8.6 Cómo entra en la mortalidad total

La opción C solo cambia las muertes violentas. Las demás partes siguen como en el script 42:

| Parte | Qué se hace |
|---|---|
| Menores de cinco años | Tasa total de UN IGME; a 1-4 años, las muertes registradas corregidas donde son más. Las violentas se descuentan de ella y no la aumentan, salvo lo que se añade en el paso 4 y Armero |
| Muertes naturales, 5-64 años | Registradas divididas por la completitud, y suavizadas hasta 2019 |
| Muertes naturales, 65 años y más | Nivel de las muertes corregidas, con el patrón de edad de Naciones Unidas |
| Accidentes, suicidios y otras externas | Registradas divididas por la completitud |
| Armero, 1985 | 22.654 muertes, aparte de las violentas |

La tasa de cada edad es la suma de las partes. Con esas tasas se calcula la tabla de vida, con la misma función del 42.

## 8.7 Por departamento

**La completitud.** Cada departamento usa la de su unidad del script 67. Son 15 unidades, con las fronteras antiguas:

| Unidad | Departamentos actuales |
|---|---|
| Bolívar + Córdoba + Sucre | Bolívar, Córdoba y Sucre |
| Magdalena + Cesar | Magdalena y Cesar |
| Caldas + Quindío + Risaralda | Caldas, Quindío y Risaralda |
| Cundinamarca + Bogotá | Cundinamarca y Bogotá |
| Territorios | Chocó, La Guajira, Meta, Caquetá, Arauca, Casanare, Putumayo, San Andrés y la Amazonía |
| Las otras diez | Un departamento cada una |

**Script 50: mortalidad departamental, 1985-2023**

1. Violentas registradas de cada sexo y edad, por el factor del departamento: $V_d \times C_d^{-\theta}$ hasta 1997.
2. El mayor entre ese resultado y las registradas más el exceso de homicidios del conflicto (script 51).
3. Se suman las desapariciones (script 51).
4. Lo que se añadió a las registradas se multiplica por un número por año, para que la suma de los departamentos añada lo mismo que el 42. Ese número va de 0,981 a 1,004, así que los dos cálculos casi coincidían por separado. Las registradas no se tocan.

**Script 53: totales por departamento, 1923-2023**

1. Los mismos pasos 1 a 3, sobre las violentas registradas o imputadas de cada año. Antes de 1950 no hay completitud por unidad y el factor es 1: esos años no cambian.
2. El mayor entre ese resultado y la Policía del departamento, donde hay dato.
3. Todo se ajusta al total nacional de la opción C.

El 50 y el 53 no dan la misma cifra por departamento, porque solo el 53 usa la Policía departamental. Ya era así antes.

**Script 67: totales por unidad, 1950-2019**

1. Homicidios registrados que estima el modelo 65, por el factor de la unidad hasta 1997.
2. Lo que los homicidios del conflicto superan a ese resultado, por departamento, sexo y edad (script 51), más las desapariciones.
3. Si la suma de las 15 unidades queda por debajo de la Policía o de Romero-Prieto y Meisel-Roca sin suicidios, todas suben en la misma proporción. Solo pasa en 1950-1984.

El resultado es la columna `hom_total_combined`, que desde ahora es la de referencia. Los cuatro escenarios anteriores (sin corrección, solo theta, como cualquier defunción y Policía) se conservan como comparación.

| Periodo | Registrados (65) | Total, opción C (67) | Serie nacional (42 y 47) | Razón |
|---|---|---|---|---|
| 1950-1961 | 55.341 | 69.970 | 69.970 | 1,000 |
| 1962-1968 | 32.961 | 43.094 | 43.094 | 1,000 |
| 1969-1977 | 52.660 | 54.891 | 56.171 | 0,977 |
| 1978-1984 | 63.309 | 68.554 | 68.020 | 1,008 |
| 1985-1997 | 317.379 | 370.990 | 369.723 | 1,003 |
| 1998-2019 | 475.585 | 588.362 | 586.069 | 1,004 |

La suma no es idéntica en todos los periodos porque el 67 parte de los registrados del modelo 65 y el 42 de los del script 40. Por año, la diferencia mayor es de 5 % (1969-1977). El 67 tampoco usa la Policía de cada departamento, y el 53 sí.

| Unidad | Total por cada registrado, 1950-1968 | 1969-1984 | 1985-1997 | 1998-2019 |
|---|---|---|---|---|
| Bolívar + Córdoba + Sucre | 1,88 | 1,47 | 1,78 | 1,36 |
| Magdalena + Cesar | 1,76 | 1,38 | 1,76 | 1,50 |
| Territorios | 1,76 | 1,23 | 1,71 | 1,52 |
| Nariño | 1,33 | 1,21 | 1,46 | 1,41 |
| Cauca | 1,37 | 1,08 | 1,36 | 1,22 |
| Las otras diez | 1,20 a 1,34 | 1,01 a 1,10 | 1,03 a 1,23 | 1,08 a 1,31 |

**Cuánto cambia el script 50 en 1985-1997**

Medido con theta = 0,41 y antes del 30 de diciembre, cuando se corrigieron la población y la completitud del script 50. Las muertes violentas no cambiaron con esa corrección; el efecto en la esperanza de vida es aproximado. Con theta = 0,47 los aumentos son algo mayores.

| Departamento | Muertes violentas | Esperanza de vida, hombres (promedio, años) |
|---|---|---|
| Magdalena | +33 % | −0,65 |
| Cesar | +32 % | −0,96 |
| Bolívar | +31 % | −0,36 |
| Sucre | +30 % | −0,34 |
| La Guajira | +29 % | −0,52 |
| Nariño | +27 % | −0,36 |
| Casanare | +26 % | −1,02 |
| Córdoba | +25 % | −0,38 |
| Caquetá | +24 % | −1,36 |
| Meta | +23 % | −1,12 |
| Putumayo | +23 % | −1,39 |
| Arauca | +22 % | −1,38 |
| Cauca | +21 % | −0,68 |
| Tolima | +10 % | −0,21 |
| Antioquia | −0,1 % | 0,00 |

San Andrés (+31 %), la Amazonía (+19 %) y Chocó (+17 %) también suben. En los demás el cambio es de 5 % o menos. Desde 1998 no cambia ninguno.

En el 53, en 1950-1968 se juntan dos cambios (cifras con theta = 0,41; con 0,47 el Caribe y los Territorios suben entre 3 % y 4 % más, y los de buen registro bajan menos de 1 %): theta mueve el reparto hacia los departamentos con mal registro, y quitar los suicidios baja el total. Los de buen registro bajan (Caldas, −11 %; Valle del Cauca, −10 %; Antioquia, −8 %) y algunos de mal registro suben (Bolívar, +25 %; Territorios, +23 %).

> **Corrección del 30 de diciembre.** El censo de 1951 tenía mal leídas varias filas de Valle del Cauca, y su registro parecía mucho peor de lo que era (completitud de 0,67 en 1950-1961; corregida, 0,95). Con el dato corregido, Valle baja de 20.490 a 18.791 muertes en 1950-1968 y las demás unidades suben entre 1 % y 3 %. Los totales nacionales no cambian, porque en esos años los fija un conteo externo.

## 8.8 Los suicidios de Romero-Prieto y Meisel-Roca

Las «muertes violentas» de su Cuadro 1 son homicidios **y suicidios** (sección 2.3 del artículo y nota del apéndice). Los suicidios ya están en las otras causas externas del 42, corregidos por completitud, así que se contaban dos veces. Desde el 30 de diciembre de 2026 se quitan, por año $t$ y sexo $s$:

$$R_t = \sum_s R^{\text{publicado}}_{s,t} \times \frac{V_{s,t}}{V_{s,t} + U_{s,t}}$$

$V$ son las violentas registradas y $U$ los suicidios registrados. La proporción del registro sirve porque el artículo supone la misma omisión para todas las causas. Los suicidios vienen del anuario del DANE (1950-1952; en 1950 se usa el reparto por sexo de 1951) y de la OMS desde 1953.

| Año | Publicado | Suicidios registrados | Sin suicidios | Policía | Total de la opción C |
|---|---|---|---|---|---|
| 1950 | 4.258 | 151 | 4.068 | sin dato | 4.068 |
| 1958 | 9.417 | 336 | 8.986 | sin dato | 8.986 |
| 1962 | 7.461 | 710 | 6.594 | 5.143 | 6.594 |
| 1965 | 7.097 | 1.108 | 5.687 | 5.728 | 5.728 |
| 1967 | 6.804 | 1.244 | 5.201 | 6.077 | 6.077 |

El total nacional baja 4,9 % en 1950-1961 (de 73.608 a 69.970) y 10,8 % en 1962-1968 (de 48.300 a 43.094). En 1964-1967 pasa a mandar la Policía, y en 1969 las registradas con theta. Desde 1970 no cambia nada.

## 8.9 La serie por causa (script 30)

El 30 escalaba las violentas de 1953-1984 y 2019-2023 con el factor de todas las muertes. Ahora usa la opción C, con los mismos conteos externos del 47. En 2019-2023 quedan iguales a las registradas (en 2022 pasan de 18.018 a 16.613). La columna de violentas registradas no cambió, y es la que leen los scripts 36, 37 y 39.

## 8.10 Comprobaciones

El 124 se detiene si alguna de estas falla:

- Los scripts 42 y 47 dan la opción C en cada año, sexo y edad, y la esperanza de vida publicada es la de esa opción.
- Reproduce el factor nacional y la theta del script 67.
- Al repetir 67, 47 y 42 hasta que coincidan, los totales del 67 dejan de moverse (menos de una millonésima de muerte): el orden circular no afecta al resultado.
- Las partes de la diferencia entre las dos series suman el total.
- Los cuatro pasos de cada año suman el total de la opción C.

Además, al comparar las salidas de antes y después:

- Las muertes naturales desde los 5 años, las otras externas y la completitud son idénticas en el 42 y el 50.
- Con los mismos conteos externos, el total nacional es idéntico al de la regla anterior en 1950-1968, 1979-1981 y desde 1998.
- Al quitar los suicidios solo cambia 1950-1969. Los de 1951 y 1952 por sexo suman el total impreso.
- Las violentas de los departamentos suman el nacional con una diferencia máxima de 0,7 % por año. Por año y sexo llega a 1,5 % (antes 0,7 %), porque lo añadido se ajusta por año y no por sexo.

# 9. Qué tan firme es el resultado

| Tramo | Firmeza | De qué depende |
|---|---|---|
| Nacional, 1950-1963 | Baja | De Romero-Prieto y Meisel-Roca, que suponen que las violentas se omiten como las demás muertes. Sin esa fuente, 1950-1961 baja 15 % |
| Nacional, 1964-1968 | Media-baja | De la Policía, que supera al registro entre 25 % y 52 %. Parte puede ser clasificación de causas y no omisión |
| Nacional, 1969-1984 | Media | Theta se midió después, aunque en 1979-1984 sale parecida. El conflicto no tiene estimación. 1970 y 1971 son aproximados |
| Nacional, 1985-1997 | Media-alta | De theta y, menos, de la estimación del conflicto, que aquí no se varió. Con theta entre 0,30 y 0,85, el total va de +3,6 % a +12,6 % frente a la regla anterior |
| Nacional, 1998-2018 | Media | No depende de theta, sino de la estimación del conflicto. Probablemente es un mínimo |
| Departamentos con buen registro | Alta | Theta casi no los mueve |
| Departamentos con mal registro, hasta 1997 | Baja | De theta y de suponer que toda la unidad registra igual |

**Prueba por unidad.** Total de la opción C por cada muerte violenta registrada, 1985-1997, al cambiar theta y al calcular la completitud de otras dos maneras:

| Unidad | Central | Theta 0,30 | Theta 0,85 | Completitud sin ajuste de nivel | Nivel del censo de 1973 |
|---|---|---|---|---|---|
| Bolívar + Córdoba + Sucre | 1,76 | 1,57 | 2,29 | 1,75 | 1,70 |
| Magdalena + Cesar | 1,74 | 1,53 | 2,34 | 1,70 | 1,66 |
| Territorios | 1,70 | 1,55 | 2,10 | 1,53 | 1,58 |
| Nariño | 1,46 | 1,31 | 1,84 | 1,37 | 1,43 |
| Cauca | 1,36 | 1,25 | 1,65 | 1,23 | 1,28 |
| Tolima | 1,23 | 1,18 | 1,35 | 1,18 | 1,20 |
| Las otras nueve | 1,03 a 1,19 | 1,03 a 1,18 | 1,03 a 1,24 | 1,05 a 1,20 | 1,03 a 1,21 |

- **La dirección es firme:** en las cinco primeras unidades faltan muchas violentas con cualquiera de las variantes.
- **El tamaño no lo es:** en el Caribe puede ser desde 1,5 hasta 2,3 veces lo registrado.
- **La theta cuenta más que la forma de medir la completitud**, salvo en Cauca y Territorios, donde importan las dos.
- **Lo que no se puede probar** es si los departamentos de una misma unidad registran igual. Afecta sobre todo a los Territorios, que reúnen lugares muy distintos, de Chocó a San Andrés.
