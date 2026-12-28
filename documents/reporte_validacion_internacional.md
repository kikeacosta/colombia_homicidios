# Validación internacional: ¿cuánto sirve la razón de sexos de las defunciones para reconstruir las muertes violentas?

*25 de noviembre de 2026; reescrito el 15 de diciembre de 2026; ampliado el 28 de diciembre con la prueba fuera de muestra, los intervalos corregidos y los cambios anuales (secciones 6.9 a 6.11) · scripts `code/70` a `78`, `86`, `88`, `90`, `116` y `117` (`intl_*`)*

## Cómo leer este documento

| Sección | Qué responde |
|---|---|
| Resumen | Las conclusiones en una página |
| 1. La pregunta | Para qué se usa el modelo y por qué hay que probarlo fuera de Colombia |
| 2. La idea común | La identidad contable que usan todos los métodos, con ejemplos numéricos |
| 3. Los tres métodos | Cómo funciona cada uno, qué supone y qué datos necesita |
| 4. Los datos | Los cinco países |
| 5. Las pruebas | Qué se oculta, cómo se mide el error, con un ejemplo paso a paso |
| 6. Resultados | Error de cada método en cada país, intervalos y versiones. **La prueba más estricta está en 6.9** |
| 7. Qué implica | Para Colombia y para España |
| 8. Qué falta | Para el método y para convertir el informe en artículo |
| Anexo | Dónde está cada cosa |

## Resumen

- **La pregunta.** En Colombia antes de 1966 no se conocen bien las muertes violentas por departamento. El modelo las reconstruye a partir de la razón hombres/mujeres de todas las muertes, que sí se conoce. Para saber cuánto confiar en eso, se probó donde la respuesta es conocida: Brasil, México, Estados Unidos, Ecuador y Colombia 1979–2019. Se ocultan años, cada método los estima y se compara con lo registrado.
- **La razón de sexos ayuda mucho cuando la violencia pesa mucho en el total de muertes.** En Colombia (12–14 % de las muertes) el error se reduce a la mitad: de 18 % a 8 % en años intermedios, y de 35 % a 18 % hacia atrás. En las edades 15–44 de Brasil y México (18–25 % de las muertes) el error baja un 20–25 %.
- **Ayuda poco o nada donde la violencia pesa poco:** EE. UU. (1 % de las muertes) y México, Brasil y Ecuador con todas las edades (4–5 %). Ahí la señal de la violencia es más chica que el ruido de la razón de sexos.
- **Hacia atrás, con 15 años sin datos, puede empeorar.** La razón de sexos de las muertes no violentas cambia lentamente por otras causas, como el envejecimiento, y el modelo lo confunde con violencia.
- **Ante el año de mayor cambio de cada país** (Colombia 1991, México 2011, Brasil 2014, EE. UU. 1991, Ecuador 2023), la razón de sexos baja el error a la mitad en Colombia (24 % → 11 %) y en un tercio en Brasil (21 % → 14 %), sin usar nada de los años ocultos. En México y en el salto de Ecuador la mejora que se veía antes desaparece al hacer la prueba del todo fuera de muestra.
- **De los tres métodos, el modelo de estados ocultos es el mejor o empata en casi todo.** El estimador directo, el que se usa en España, solo es competitivo donde la violencia pesa más de ~10 % de las muertes, y sobre totales de varios años. Ese es el caso de España en la guerra.
- **Los intervalos del 90 % son confiables en años intermedios** (contienen el valor real el 90–96 % de las veces), **pero demasiado estrechos hacia atrás** (64–88 %). Una corrección que crece con la distancia al último dato los lleva a 78–99 % en países que no se usaron para calibrarla, y a cerca del 90 % a cualquier distancia (sección 6.10).
- **La prueba totalmente fuera de muestra cambia poco las conclusiones** (sección 6.9). En Colombia hacia atrás el error sube de 18 % a 21 %, frente a 36 % sin la razón de sexos. En años intermedios casi no cambia.
- **Los cambios de un año a otro solo se siguen bien en Colombia:** el modelo acierta la dirección el 80–84 % de las veces. En los demás países, hacia atrás, solo se puede interpretar el nivel (sección 6.11).

## 1. La pregunta

**Para qué se usa el modelo.** El modelo de homicidios de Colombia reconstruye las muertes violentas de cada departamento en años en que la fuente es mala o no existe. Lo que sí existe casi siempre es el número de muertes de hombres y de mujeres. El modelo usa la razón entre las dos como pista de la violencia.

**Por qué probarlo fuera de Colombia.** En Colombia antes de 1966 no hay con qué comparar. Pero hay países con estadísticas vitales buenas, con la causa de cada muerte, durante 35–50 años. Ahí se puede fingir que no se conocen las muertes violentas de ciertos años, estimarlas y comparar con la verdad. Eso dice:
- cuánto mejora la estimación al usar la razón de sexos;
- en qué condiciones funciona y en cuáles no;
- si los intervalos de confianza dicen la verdad sobre su incertidumbre.

## 2. La idea común

### 2.1 La identidad contable

Las muertes violentas son casi todas de hombres: entre el 78 % (EE. UU.) y el 92 % (15–44 en Brasil). Las demás muertes se reparten entre hombres y mujeres de forma estable. Por eso, si sube la violencia, sube la razón hombres/mujeres de todas las muertes.

La relación es exacta. Llamemos:
- *v* a la proporción de muertes violentas en el total;
- *π* a la proporción de hombres entre las víctimas violentas;
- *r* a la razón hombres/mujeres de las muertes no violentas.

De cada 100 muertes, (1 − *v*)·100 son no violentas, y de ellas una fracción *r*/(1 + *r*) son hombres. Las otras *v*·100 son violentas, y de ellas una fracción *π* son hombres. Sumando:

> **hombres / mujeres = [ (1 − v) · r/(1 + r) + v · π ] / [ (1 − v) · 1/(1 + r) + v · (1 − π) ]**

Si se conocen *r* y *π*, de la razón observada se despeja *v*. El problema es que *r* no se observa en los años sin causas, y cada método lo resuelve de una manera distinta (sección 3).

### 2.2 Un ejemplo: por qué funciona en Colombia y no en EE. UU.

Con *r* = 1,15 y *π* = 0,90, la razón de todas las muertes según el peso de la violencia es:

| Muertes violentas, % del total (*v*) | Razón hombres/mujeres de todas las muertes |
|---|---|
| 1 % (como EE. UU.) | 1,167 |
| 2 % | 1,184 |
| 6 % | 1,256 |
| 12 % (como Colombia) | 1,374 |

- **En Colombia,** pasar de 6 % a 12 % de muertes violentas sube la razón de 1,26 a 1,37, un 9 %. Es una señal grande.
- **En EE. UU.,** duplicar la violencia, de 1 % a 2 %, sube la razón de 1,167 a 1,184, un 1,5 %. Eso es del mismo tamaño que lo que la razón se mueve de un año a otro por otras causas.

**La misma comparación con los parámetros estimados en cada país.** El modelo de estados ocultos (sección 3.1) estima cuánto cambia de un año a otro la violencia y cuánto la razón de sexos no violenta:

| | Colombia | EE. UU. |
|---|---|---|
| Cambio típico de la violencia en un año | 14 % | 8 % |
| … que mueve la razón de todas las muertes en | **2,7 %** | **0,08 %** |
| Cambio típico de la razón no violenta en un año | 0,9 % | 0,7 % |
| La señal de la violencia es | 3 veces mayor que el ruido | 9 veces menor que el ruido |

Esta tabla resume casi todo el informe: el método sirve donde la violencia mueve la razón de sexos más que las otras causas.

## 3. Los tres métodos

### 3.1 Método 1: modelo de estados ocultos (scripts 65 y 70)

Es el núcleo del modelo de Colombia (script 65), sin lo específico de las fuentes colombianas (anuarios con errores, Policía, la restricción de la OMS).

**Qué sigue.** Para cada unidad (departamento, estado o provincia) y cada año, dos cantidades que no se observan directamente:

| Estado | Qué es | Cómo cambia |
|---|---|---|
| η | La proporción de muertes violentas, en escala logarítmica | Rápido: desviación anual de 7–31 % según el país |
| u | Cuánto se aparta la razón de sexos no violenta de la unidad de la nacional | Despacio: desviación anual de 0,7–3 % |

Las dos siguen **caminatas aleatorias**: el valor de este año es el del año pasado más un cambio al azar. Eso quiere decir que el modelo espera que mañana se parezca a hoy, y que los cambios grandes sean raros.

**Qué observa.**
1. **Las muertes violentas registradas,** cuando se conocen. Miden η directamente, con un error que depende del número de muertes (más muertes, menos error).
2. **La razón de sexos de todas las muertes.** Por la identidad de la sección 2.1 depende de η, de u y de la razón nacional no violenta de ese año (ρ_t), con el π medido en cada país.

**Cómo usa la razón de sexos en los años ocultos.** Ahí solo queda la segunda observación. Si la razón de sexos de una unidad sube, el modelo tiene que decidir si fue la violencia (η) o la mortalidad no violenta (u). Lo decide con las velocidades que aprendió en los años conocidos: como u cambia despacio y η rápido, **un salto de la razón de sexos se atribuye sobre todo a la violencia, y una deriva lenta a la mortalidad no violenta**.

**Un ejemplo.** En el bloque oculto de 1985–97, la razón de sexos de Antioquia sube con fuerza hacia 1991. Sin ella, el modelo solo ve 1984 y 1998, y traza una línea suave entre los dos: en 1991 estima 5.478 muertes violentas. Con ella, interpreta la subida como violencia y estima 12.158. Se registraron 12.237.

**Cómo se estima.** Por máxima verosimilitud con un filtro de Kalman extendido y su suavizador, unidad por unidad. El filtro recorre los años hacia adelante combinando, en cada año, lo que esperaba con lo que observa, cada cosa ponderada por su incertidumbre. El suavizador vuelve hacia atrás para que cada año aproveche también la información de los años siguientes. Los tres parámetros de ruido son comunes a todas las unidades de un país.

**Tres variantes en los años ocultos:**

| Variante | Qué ve el modelo en los años ocultos | Cuándo existe esa información |
|---|---|---|
| **N**, sin pistas | Nada: interpola entre los años vecinos | Es la referencia |
| **S**, razón de sexos | La razón de sexos de todas las muertes de cada unidad | Siempre que haya muertes por sexo |
| **ST**, razón de sexos + total nacional | Lo mismo, y después ajusta las unidades para que sumen el total nacional de violentas de ese año | Cuando se conoce el total nacional, como en Colombia en 1966–77 (OMS) |

**Versión logit (script 78).** En vez del logaritmo de la proporción violenta, usa el logaritmo de violentas sobre no violentas. Así la proporción queda siempre entre 0 y 1, lo que importa cuando es alta, como en 15–44. Desde el 25 de noviembre es la versión de Colombia.

### 3.2 Método 2: regresión simple (script 69)

Una regresión binomial negativa con efectos por unidad:

> violentas ~ proporción violenta nacional + log razón de sexos (con pendiente propia de cada unidad) + log(muertes totales)

En palabras: las muertes violentas de una unidad son proporcionales a sus muertes totales, suben con la violencia nacional del año, y suben con la razón de sexos según una pendiente que se aprende para cada unidad en los años conocidos. Se reestima sin cada bloque oculto y se ajusta al total nacional.

**Diferencia con el método 1.** Usa la razón de sexos como un predictor más, sin la identidad contable y sin dinámica. Como necesita el total nacional de violentas de cada año, se compara con ST y no con S. Tiene una versión sin la razón de sexos (B0) que sirve de referencia.

### 3.3 Método 3: estimador directo, el de España (script 80)

Usa la misma identidad, despejada sin dinámica y año por año. Fija *r* en un valor de referencia y *π* en un valor conocido, y despeja las violentas:

> **violentas = (hombres − r · mujeres) / (π − r · (1 − π))**

**Ejemplo (España, Badajoz 1936):** con 7.345 hombres, 5.863 mujeres, *r* = 1,110 y *π* = 0,95, da (7.345 − 6.510) / 0,894 = 933 muertes violentas.

En los bloques ocultos de esta validación, *r* sale de los 5 años conocidos más cercanos a cada lado del bloque, interpolada a través de un bloque intermedio y fija hacia atrás o hacia adelante. Tres variantes:
- **D:** solo la razón propia de la unidad. Es el estimador de España tal cual.
- **DN:** la desviación de la unidad respecto de la razón nacional, sumada a la razón nacional de cada año. Usa la misma información nacional que el método 1.
- **DT:** D ajustado al total nacional de cada año. Se compara con ST y B1.

**Su punto débil.** Toma cada año por separado y no filtra el ruido. Si en un año mueren por azar algunas mujeres de más, da violencia negativa.

### 3.4 Qué datos necesita cada método

| Método | En los años que estima | En otros años, para aprender |
|---|---|---|
| 1. Estados ocultos | Muertes por sexo de cada unidad (el total nacional es opcional: ST) | Muertes violentas **por unidad** en algunos años |
| 2. Regresión simple | Muertes por sexo y totales de cada unidad, y el **total nacional** de violentas | Muertes violentas **por unidad** en otros años |
| 3. Estimador directo | Muertes por sexo de cada unidad | **Ninguna muerte violenta:** un periodo base y π |

Por eso el estimador directo es el único aplicable donde no hay ningún dato de muertes violentas por unidad, aunque en las pruebas sea el menos preciso. En España se pudo correr también el modelo de estados ocultos porque las causas violentas registradas por provincia hicieron de dato ([informe de España](reporte_prueba_ciega_estimador_espana.html), sección 5.4).

## 4. Los datos

| País | Unidades | Años | Fuente | Violentas, % de las muertes (todas / 15–44) | Hombres entre las víctimas, π (todas / 15–44) |
|---|---|---|---|---|---|
| Colombia | 15 departamentos estables | 1979–2019 | EEVV (DANE) | 12 / — | 0,90 (fijo, como en 65) |
| Brasil | 26 estados | 1979–2020 | SIM | 5 / 24 | 0,89 / 0,92 |
| México | 32 estados | 1990–2024 | INEGI | 4 / 19 | 0,88 / 0,90 |
| Estados Unidos | 48 (44 en 15–44) | 1968–2019 | NCHS hasta 2004; CDC WONDER desde 2005 | 1 / 9 | 0,78 / 0,81 |
| Ecuador | 21 provincias | 1990–2024 | INEC | 4 / 18 | 0,88 / 0,91 |

- **Muertes violentas:** homicidio, intervención legal e intención no determinada, como en Colombia. En EE. UU., sin intención no determinada.
- **CDC WONDER** suprime los conteos menores de 10. EE. UU. usa totales estatales de violentas sin sexo y la proporción nacional de hombres, sin derivar ningún conteo suprimido.
- **Edades 15–44:** solo donde hay microdatos. Colombia entra solo con todas las edades, como en su uso histórico.
- **Las unidades son estables:** las creadas después del inicio de la serie quedan dentro de su unidad de origen.

## 5. Las pruebas

### 5.1 Qué se oculta

| Prueba | Qué se oculta | Qué imita |
|---|---|---|
| **Años intermedios** | Bloques de 7–8 años (13 en Colombia), con datos antes y después; por ejemplo, Brasil 1985–92, 1995–2002, 2003–10 y 2011–18 | Huecos en una serie |
| **Hacia atrás** | Los primeros 15 años, con datos solo después | La reconstrucción del pasado, como en la Colombia histórica |
| **Hacia adelante** | Ecuador 2021–24, cuando la violencia se duplicó, con datos solo antes | Un salto de violencia sin años posteriores |
| **Bloque común** (script 88) | 2011–18 en todos los países | La misma prueba en todos |
| **Año más dinámico** (script 90) | 11 años centrados en el año de mayor cambio de cada país | La prueba más dura para la interpolación |

En cada bloque se ocultan las violentas de todas las unidades a la vez, y cada bloque se prueba por separado: los demás años siguen visibles.

### 5.2 Cómo se mide el error, paso a paso

En cada celda (unidad × año oculto):

> error = | estimado − observado | / observado

y luego se toma la **mediana** de las celdas. Un error de 8 % quiere decir que en la mitad de las celdas el error fue menor que 8 %.

**Ejemplo: de dónde sale el 18 % de Colombia "sin pistas"** (primera celda de la tabla 1).

1. **Se oculta un bloque.** En el bloque 1985–97 se borran las muertes violentas de los 15 departamentos: 15 × 13 = 195 celdas.
2. **Cada método las estima.** "Sin pistas" solo sabe lo que pasó hasta 1984 y desde 1998.
3. **Se mide el error de cada celda.** Así quedan las de Antioquia:

| Año | Observado | Sin pistas | Error | Con razón de sexos | Error |
|---|---|---|---|---|---|
| 1985 | 3.457 | 2.997 | 13 % | 3.774 | 9 % |
| 1988 | 6.936 | 3.836 | 45 % | 7.026 | 1 % |
| 1991 | 12.237 | 5.478 | 55 % | 12.158 | 1 % |
| 1994 | 9.435 | 6.109 | 35 % | 10.035 | 6 % |
| 1997 | 8.390 | 7.162 | 15 % | 8.744 | 4 % |

   Sin pistas, el modelo no puede saber que en medio del bloque hubo un pico, y se queda corto a la mitad del camino. Con la razón de sexos lo ve.
4. **Se toma la mediana de las celdas del bloque.** Con los 15 departamentos, la mediana de las 195 celdas de 1985–97 es 20 %. Va de 8 % en Magdalena + Cesar a 35 % en Antioquia.
5. **Se promedian los bloques, ponderados por celdas.** El bloque 1998–2010 da 16 %. El promedio de 20 % y 16 % es **18 %**.

Todas las celdas de las tablas se calculan igual, cambiando el país, las edades, la prueba y el método.

### 5.3 Otras medidas

- **Cobertura:** la proporción de celdas cuyo valor real cae dentro del intervalo del 90 %. Lo ideal es 0,90. Menos quiere decir que el modelo cree saber más de lo que sabe.
- **Error sobre el total del bloque:** se suman las violentas de todos los años ocultos de cada unidad antes de medir el error. Así se usa el estimador directo en España, y así el ruido de un año se compensa con el de otro.

### 5.4 Tres cautelas

- **En las tablas 1 y 2 y en las secciones 6.2 a 6.8, los parámetros vienen del ajuste con todos los datos,** como en el modelo de Colombia. La sección 6.9 los reestima sin cada bloque.
- **Hay una pequeña filtración:** ρ_t, la razón de sexos nacional no violenta, se calcula con la proporción violenta nacional, que en los años ocultos sí se conoce. La sección 6.9 también la cierra.
- **El error mide el nivel, no los cambios** de un año a otro. Esos están en la sección 6.11.

## 6. Resultados

### 6.1 Los tres métodos en las mismas celdas (scripts 72 y 86)

**En cada celda,** el error mediano (%). Más bajo es mejor. **En negrita,** el mejor método de la fila, sin contar "Sin pistas". Las cuatro primeras columnas de métodos usan la misma información; las tres últimas además conocen el total nacional.

**Tabla 1. Error por unidad y año (%)**

| País | Edades | Prueba | Violentas, % | Sin pistas | 1. Estados ocultos (S) | 3. Directo (D) | 3. Directo + tendencia (DN) | 1. Con total (ST) | 2. Regresión (B1) | 3. Directo con total (DT) |
|---|---|---|---|---|---|---|---|---|---|---|
| Colombia | todas | intermedios | 14,3 | 18 | **8** | 12 | 11 | **7** | **7** | 10 |
| Colombia | todas | hacia atrás | 11,9 | 35 | **18** | 25 | **18** | 16 | **14** | 27 |
| Brasil | todas | intermedios | 5,5 | 10 | **9** | 20 | 19 | **8** | 17 | 19 |
| Brasil | todas | hacia atrás | 4,4 | 23 | **32** | 60 | 52 | **26** | **26** | 52 |
| Brasil | 15–44 | intermedios | 25,2 | 8 | **6** | 14 | 13 | **6** | 11 | 13 |
| Brasil | 15–44 | hacia atrás | 18,9 | 17 | **13** | 53 | 29 | **14** | 16 | 58 |
| México | todas | intermedios | 3,8 | 17 | **15** | 41 | 41 | **12** | 19 | 41 |
| México | todas | hacia atrás | 3,7 | 25 | **25** | 71 | 50 | **24** | 25 | 35 |
| México | 15–44 | intermedios | 17,6 | 16 | **13** | 39 | 35 | **12** | 16 | 35 |
| México | 15–44 | hacia atrás | 15,3 | 22 | **21** | 47 | 46 | **19** | 21 | 45 |
| Ecuador | todas | intermedios | 4,5 | 21 | **21** | 86 | 82 | 20 | **16** | 71 |
| Ecuador | todas | hacia atrás | 3,9 | 30 | **37** | 96 | 96 | 37 | **21** | 97 |
| Ecuador | todas | hacia adelante | 6,2 | 58 | **48** | 97 | 97 | **33** | 44 | 93 |
| Ecuador | 15–44 | intermedios | 17,9 | 21 | **19** | 65 | 61 | 18 | **15** | 58 |
| Ecuador | 15–44 | hacia atrás | 15,3 | 29 | **29** | 92 | 89 | 27 | **24** | 93 |
| Ecuador | 15–44 | hacia adelante | 30,4 | 50 | **38** | 66 | 71 | **23** | 34 | 60 |
| EE. UU. | todas | intermedios | 0,9 | 9 | **9** | 98 | 98 | **8** | 11 | 96 |
| EE. UU. | todas | hacia atrás | 1,0 | 18 | **17** | 971 | 100 | **13** | 16 | 41 |
| EE. UU. | 15–44 | intermedios | 9,3 | 9 | **8** | 83 | 76 | **7** | 11 | 63 |
| EE. UU. | 15–44 | hacia atrás | 9,3 | 15 | **19** | 98 | 97 | 17 | **15** | 97 |

*La negrita marca el mejor de cada grupo: sin el total nacional (S, D, DN) y con él (ST, B1, DT).*

**Cómo se lee:**
1. **Compare "Sin pistas" con la columna S** para ver cuánto aporta la razón de sexos. En Colombia, mucho (18 → 8, 35 → 18). En EE. UU. con todas las edades, nada (9 → 9).
2. **Sin el total nacional, el modelo de estados ocultos es el mejor en todas las filas** salvo Colombia hacia atrás, donde empata con DN. Pero en tres pruebas hacia atrás (Brasil y Ecuador con todas las edades, EE. UU. en 15–44) es peor que no usar la razón de sexos: ahí la razón cambió por otras causas.
3. **Con el total nacional, ST y la regresión simple se reparten las filas.** La regresión gana en Ecuador (salvo hacia adelante) y en Colombia hacia atrás. Saber el total nacional ayuda mucho ante un salto: en Ecuador hacia adelante, de 48 % a 33 %.
4. **El estimador directo solo es competitivo en Colombia.** En los demás casos va de 13 % a 971 %. Donde la violencia pesa menos de ~5 %, entre el 10 % y el 44 % de sus estimaciones son negativas.
5. **El peso de la violencia es lo que más explica el error de todos los métodos.** Con menos de ~5 % de muertes violentas y sin el total nacional, ningún método le gana con claridad a la interpolación.

**Tabla 2. Error sobre el total del bloque por unidad (%)**

| País | Edades | Prueba | Sin pistas | 1. Estados ocultos (S) | 3. Directo (D) | 3. Directo + tendencia (DN) | 1. Con total (ST) | 2. Regresión (B1) | 3. Directo con total (DT) |
|---|---|---|---|---|---|---|---|---|---|
| Colombia | todas | intermedios | 20 | 7 | **6** | 8 | 6 | **4** | 7 |
| Colombia | todas | hacia atrás | 36 | 15 | 15 | **10** | 12 | **9** | 13 |
| Brasil | todas | intermedios | 10 | **7** | 14 | 13 | **6** | 13 | 12 |
| Brasil | todas | hacia atrás | 20 | **32** | 37 | 41 | 23 | **20** | 35 |
| Brasil | 15–44 | intermedios | 8 | **5** | 10 | 8 | **4** | 10 | 8 |
| Brasil | 15–44 | hacia atrás | 13 | **6** | 36 | 16 | **9** | 10 | 36 |
| México | todas | intermedios | 14 | **11** | 25 | 24 | **9** | 14 | 25 |
| México | todas | hacia atrás | 26 | **22** | 56 | 33 | **23** | 30 | 29 |
| México | 15–44 | intermedios | 11 | **9** | 23 | 20 | **8** | 13 | 19 |
| México | 15–44 | hacia atrás | 22 | **23** | 40 | 40 | 22 | **16** | 42 |
| Ecuador | todas | intermedios | 15 | **14** | 53 | 51 | **10** | **10** | 50 |
| Ecuador | todas | hacia atrás | 15 | **38** | 80 | 74 | 24 | **18** | 88 |
| Ecuador | todas | hacia adelante | 52 | **43** | 95 | 49 | **22** | 58 | 89 |
| Ecuador | 15–44 | intermedios | 13 | **14** | 48 | 49 | 13 | **10** | 39 |
| Ecuador | 15–44 | hacia atrás | 21 | **27** | 88 | 86 | 22 | **17** | 94 |
| Ecuador | 15–44 | hacia adelante | 51 | 38 | 73 | **31** | **17** | 24 | 37 |
| EE. UU. | todas | intermedios | 6 | **6** | 54 | 57 | **5** | 8 | 55 |
| EE. UU. | todas | hacia atrás | 10 | **11** | 937 | 92 | **12** | 14 | 32 |
| EE. UU. | 15–44 | intermedios | 6 | **6** | 48 | 39 | **5** | 10 | 36 |
| EE. UU. | 15–44 | hacia atrás | 10 | **16** | 57 | 82 | 13 | **12** | 71 |

**Cómo se lee:**
1. **Los errores bajan en todos los métodos,** porque los errores de años distintos se compensan.
2. **En Colombia el estimador directo alcanza al modelo de estados ocultos:** 6 % frente a 7 % en años intermedios, y 10 % (con tendencia) frente a 15 % hacia atrás. Es la condición en que se usa en España: violencia por encima del 10 % de las muertes y totales de varios años.
3. **En los demás países queda muy por detrás:** 8–95 % en Brasil, México y Ecuador, y 32–937 % en EE. UU.

![Los tres métodos en los mismos años ocultos](../figures/09_international/intl_three_methods.png)

### 6.2 El error según el peso de la violencia

![Error según el peso de la violencia](../figures/09_international/intl_error_by_violent_share.png)

*Cada punto es una unidad. Círculo hueco: sin la razón de sexos. Lleno: con ella. A la derecha, donde la violencia pesa más, los puntos llenos quedan por debajo de los huecos.*

Es la sección 2.2 vista en los datos: la razón de sexos reduce el error donde la violencia pesa más.

### 6.3 Error por bloque

| País y edades | Bloque | Violentas, % | Sin pistas (N) | Razón de sexos (S) | Con total (ST) |
|---|---|---|---|---|---|
| Colombia, todas | 1985–97 | 15 | 20 | 10 | 9 |
| | 1998–2010 | 14 | 16 | 6 | 6 |
| | 1979–93, hacia atrás | 12 | 35 | 18 | 16 |
| Brasil, todas | 1985–92 | 5 | 11 | 11 | 10 |
| | 2011–18 | 6 | 12 | 8 | 6 |
| | 1979–93, hacia atrás | 4 | 23 | 32 | 26 |
| Brasil, 15–44 | 2011–18 | 30 | 10 | 7 | 5 |
| | 1979–93, hacia atrás | 19 | 17 | 13 | 14 |
| México, todas | 2004–11, guerra contra el narco | 4 | 22 | 19 | 14 |
| México, 15–44 | 2004–11 | 17 | 22 | 16 | 14 |
| | 2012–18 | 23 | 18 | 12 | 12 |
| EE. UU., todas | 1968–82, hacia atrás | 1 | 18 | 17 | 13 |
| Ecuador, todas | 2021–24, hacia adelante | 6 | 58 | 48 | 33 |

Dentro de cada país la razón de sexos ayuda más en los bloques donde la violencia pesa más y cambia más, como Brasil 2011–18 o México 2004–11.

### 6.4 El mismo bloque en todos los países, 2011–2018 (script 88)

Para comparar los países en igualdad de condiciones, se ocultan los mismos años en todos. Error mediano por unidad y año (%):

| País | Edades | Violentas, % | Sin pistas (N) | Razón de sexos (S) | Con total (ST) | Regresión (B1) | Directo (D) |
|---|---|---|---|---|---|---|---|
| Colombia | todas | 7 | 9 | 6 | 5 | 14 | 14 |
| Brasil | todas | 6 | 12 | 8 | 6 | 15 | 14 |
| Brasil | 15–44 | 30 | 10 | 7 | 5 | 12 | 9 |
| México | todas | 5 | 18 | 15 | 15 | 19 | 47 |
| México | 15–44 | 23 | 19 | 13 | 13 | 16 | 25 |
| Ecuador | todas | 3 | 31 | 31 | 23 | 29 | 96 |
| Ecuador | 15–44 | 13 | 28 | 25 | 21 | 25 | 71 |
| EE. UU. | todas | 0,7 | 9 | 9 | 8 | 14 | 99 |
| EE. UU. | 15–44 | 8 | 9 | 9 | 8 | 13 | 85 |

![Observado y estimado en 2015](../figures/09_international/intl_holdout_2015.png)

*La figura muestra, por estado, lo observado y lo estimado en 2015, un año en medio del bloque.*

**Lo que muestra:** el mismo orden que las tablas 1 y 2. La razón de sexos ayuda en Colombia, Brasil y México 15–44, y no en EE. UU. ni en Ecuador con todas las edades. El estimador directo solo se acerca en Brasil 15–44, donde la violencia es el 30 % de las muertes.

### 6.5 El año de mayor cambio de cada país (script 90)

Un año tranquilo favorece a la interpolación. Por eso se ocultó también un bloque de 11 años centrado en el año de mayor cambio de cada país, para que quede lo más lejos posible de los años conocidos. Todas las edades. Error mediano por unidad en ese año (%):

| País | Año | Qué pasó | Violentas, % | Sin pistas (N) | Razón de sexos (S) | Regresión (B1) | Directo (D) |
|---|---|---|---|---|---|---|---|
| Colombia | 1991 | Pico de la guerra del narcotráfico | 18 | 24 | 11 | **7** | 9 |
| México | 2011 | Pico de la guerra contra el narco (×2,7 desde 2007) | 6 | 23 | **19** | 40 | 39 |
| Brasil | 2014 | Subida hasta el máximo de 2017 | 6 | 21 | **13** | 14 | 27 |
| EE. UU. | 1991 | Pico de comienzos de los noventa | 1 | 21 | 21 | **17** | 98 |
| Ecuador | 2023 | Violencia ×5 desde 2020 (prueba hacia adelante) | 9 | 54 | 38 | 80 | **36** |

![El año más dinámico de cada país](../figures/09_international/intl_dynamic_years.png)

![El bloque oculto año por año](../figures/09_international/intl_dynamic_years_over_time.png)

![La unidad más violenta de cada país](../figures/09_international/intl_dynamic_years_top_unit.png)

**Lo que muestra:**
1. **En el año de mayor cambio, la razón de sexos vale más.** Baja el error a la mitad en Colombia (24 → 11) y casi a la mitad en Brasil (21 → 13). En el salto de Ecuador baja de 54 a 38, **pero esa mejora, y la de México, no se mantienen fuera de muestra** (sección 6.9).
2. **En Colombia 1991, con violencia del 18 %, el estimador directo es casi tan bueno como la regresión** (9 % frente a 7 %), y mejor que el modelo de estados ocultos.
3. **En EE. UU., con 1 % de muertes violentas, la razón de sexos no aporta** (21 → 21), como en las demás pruebas.
4. **La regresión simple falla en México y Ecuador** (40 % y 80 %), donde el salto fue mayor que todo lo que vio en los años conocidos.

**Mapas** de las muertes violentas registradas y estimadas en estos años, en `figures/09_international/maps/` (script 89).

### 6.6 Observado y estimado por unidad

![Colombia](../figures/09_international/colombia_predictive_check.png)

![Brasil](../figures/09_international/brazil_predictive_check.png)

![México](../figures/09_international/mexico_predictive_check.png)

![Ecuador](../figures/09_international/ecuador_predictive_check.png)

![Estados Unidos](../figures/09_international/us_predictive_check.png)

![Brasil, los cuatro estados más violentos](../figures/09_international/brazil_top4_observed_predicted.png)

### 6.7 Los intervalos

Cobertura de los intervalos del 90 % con la razón de sexos (S). Lo ideal es 0,90.

| | Años intermedios | Hacia atrás | Hacia adelante |
|---|---|---|---|
| Colombia | 0,91 | **0,65** | |
| Brasil, todas / 15–44 | 0,94 / 0,94 | **0,64** / 0,81 | |
| México, todas / 15–44 | 0,90 / 0,91 | 0,85 / 0,84 | |
| EE. UU., todas / 15–44 | 0,93 / 0,92 | 0,88 / **0,71** | |
| Ecuador, todas / 15–44 | 0,96 / 0,96 | 0,81 / 0,82 | **0,65** / **0,68** |

- **En años intermedios los intervalos están bien calibrados.**
- **Hacia atrás y hacia adelante son demasiado estrechos.** Donde la razón de sexos se movió por otras causas, o donde hubo un salto, el modelo confía demasiado en ella. En Colombia hacia atrás, un intervalo "del 90 %" contiene el valor real solo el 65 % de las veces. La corrección está en la sección 6.10.

### 6.8 Versión logit (script 78)

Error mediano y cobertura con la razón de sexos (S):

| | log | logit | logit + π libre |
|---|---|---|---|
| México 15–44, hacia atrás | 21 % · 0,84 | **19 %** · **0,91** | 19 % · 0,90 |
| Ecuador 15–44, hacia atrás | 29 % · 0,82 | **27 %** · **0,88** | 28 % · 0,90 |
| EE. UU. 15–44, hacia atrás | 19 % · 0,71 | 18 % · **0,77** | 18 % · 0,76 |
| Colombia, hacia atrás | 18 % · 0,65 | 18 % · 0,68 | — |
| Resto de casos | igual | igual | igual |

- **logit:** el mismo error y mejor cobertura hacia atrás, sobre todo en 15–44, donde la proporción violenta es alta.
- **π libre** (la proporción de hombres entre las víctimas como un tercer estado por unidad) **no añade nada:** es estable dentro de cada país, y fijarla basta.

### 6.9 La prueba totalmente fuera de muestra (script 116)

**Qué usaba de más la validación de las tablas 1 y 2.** En los años ocultos no se veían las muertes violentas de cada unidad, pero cuatro cantidades del modelo sí las habían visto:
1. las tres velocidades y ruidos, estimados con todos los años;
2. π, la proporción de hombres entre las víctimas (salvo en Colombia, donde es un supuesto fijo);
3. el punto de partida de cada unidad;
4. ρ_t, la razón nacional no violenta, calculada con el total nacional de violentas del año oculto.

**Qué se hizo.** Se borraron las muertes violentas de los años ocultos antes de cualquier cálculo y se volvió a estimar todo en cada bloque. En S, ρ_t de los años ocultos también se estima, con el mismo modelo aplicado a la serie nacional, y su incertidumbre entra en el intervalo. ST conoce el total nacional por definición, así que solo cambian sus parámetros.

**Tabla 3. Error y cobertura, antes y después.** *N, S y ST*: las variantes de la sección 3.1. *Antes*: la versión de la tabla 1. *Fuera*: todo reestimado sin el bloque. *Corregida*: los mismos intervalos con la corrección de la sección 6.10, calibrada sin usar el país de la fila.

*Error mediano (%):*

| Prueba | País | Edades | N, sin pistas | S, antes | S, fuera | ST, antes | ST, fuera |
|---|---|---|---|---|---|---|---|
| hacia atrás | Colombia | todas | 36 | 18 | 21 | 16 | 18 |
| hacia atrás | Brasil | todas | 23 | 32 | 33 | 26 | 24 |
| hacia atrás | Brasil | 15–44 | 17 | 13 | 13 | 14 | 13 |
| hacia atrás | México | todas | 24 | 25 | 25 | 24 | 25 |
| hacia atrás | México | 15–44 | 21 | 21 | 22 | 19 | 19 |
| hacia atrás | Ecuador | todas | 29 | 37 | 39 | 37 | 39 |
| hacia atrás | Ecuador | 15–44 | 29 | 29 | 33 | 27 | 30 |
| hacia atrás | EE. UU. | todas | 18 | 17 | 18 | 13 | 13 |
| hacia atrás | EE. UU. | 15–44 | 15 | 19 | 18 | 17 | 15 |
| hacia adelante | Ecuador | todas | 57 | 48 | 56 | 33 | 63 |
| hacia adelante | Ecuador | 15–44 | 49 | 38 | 50 | 23 | 40 |
| intermedios | Colombia | todas | 17 | 8 | 8 | 7 | 7 |
| intermedios | Brasil | todas | 10 | 8 | 9 | 7 | 7 |
| intermedios | Brasil | 15–44 | 8 | 6 | 6 | 6 | 6 |
| intermedios | México | todas | 16 | 14 | 15 | 13 | 13 |
| intermedios | México | 15–44 | 15 | 13 | 13 | 12 | 12 |
| intermedios | Ecuador | todas | 21 | 21 | 22 | 19 | 19 |
| intermedios | Ecuador | 15–44 | 21 | 20 | 21 | 18 | 18 |
| intermedios | EE. UU. | todas | 9 | 9 | 9 | 8 | 7 |
| intermedios | EE. UU. | 15–44 | 9 | 8 | 8 | 7 | 7 |

*Cobertura del intervalo del 90 % con la razón de sexos (S). Lo ideal es 0,90:*

| Prueba | País | Edades | Antes | Fuera | Corregida |
|---|---|---|---|---|---|
| hacia atrás | Colombia | todas | 0,65 | 0,66 | 0,94 |
| hacia atrás | Brasil | todas | 0,64 | 0,67 | 0,78 |
| hacia atrás | Brasil | 15–44 | 0,81 | 0,81 | 0,88 |
| hacia atrás | México | todas | 0,85 | 0,92 | 0,95 |
| hacia atrás | México | 15–44 | 0,84 | 0,90 | 0,94 |
| hacia atrás | Ecuador | todas | 0,81 | 0,82 | 0,85 |
| hacia atrás | Ecuador | 15–44 | 0,82 | 0,82 | 0,88 |
| hacia atrás | EE. UU. | todas | 0,88 | 0,86 | 0,99 |
| hacia atrás | EE. UU. | 15–44 | 0,71 | 0,77 | 0,93 |
| hacia adelante | Ecuador | todas | 0,65 | 0,49 | 0,54 |
| hacia adelante | Ecuador | 15–44 | 0,68 | 0,44 | 0,48 |
| intermedios | Colombia | todas | 0,91 | 0,92 | — |
| intermedios | Brasil | todas | 0,94 | 0,93 | — |
| intermedios | Brasil | 15–44 | 0,94 | 0,92 | — |
| intermedios | México | todas | 0,90 | 0,89 | — |
| intermedios | México | 15–44 | 0,91 | 0,89 | — |
| intermedios | Ecuador | todas | 0,96 | 0,96 | — |
| intermedios | Ecuador | 15–44 | 0,96 | 0,94 | — |
| intermedios | EE. UU. | todas | 0,93 | 0,92 | — |
| intermedios | EE. UU. | 15–44 | 0,92 | 0,92 | — |

*En la cobertura "fuera" y "corregida", el azar del conteo se calcula con las muertes estimadas y no con las registradas; la diferencia es de 0 a 3 puntos, y hasta 6 hacia adelante. Quedan fuera 48 celdas de Ecuador sin ninguna muerte violenta, como en la tabla 1.*

**Cómo se lee:**
1. **En años intermedios no cambia casi nada:** el error sube como mucho 2 puntos y la cobertura sigue entre 0,89 y 0,96.
2. **Hacia atrás el error sube un poco:** de 18 % a 21 % en Colombia, de 29 % a 33 % en Ecuador 15–44, y como mucho 2 puntos en los demás casos. En Colombia la razón de sexos sigue reduciendo mucho el error (36 → 21). En los demás países hacia atrás solo ayuda en Brasil 15–44.
3. **La mejora en Ecuador hacia adelante desaparece.** Pasaba de 58 % a 48 % con la razón de sexos; fuera de muestra da 56 %, casi igual que sin pistas (57 %). Con el total nacional (ST) empeora aún más, de 33 % a 63 %. Los parámetros estimados con todos los años ya "sabían" que la violencia podía dar ese salto; los de 1990–2020 no.
4. **La cobertura hacia atrás sigue siendo baja,** entre 0,66 y 0,92. En México y EE. UU. 15–44 mejora algo, porque ahora el intervalo incluye la incertidumbre de ρ_t.

**El año de mayor cambio (sección 6.5), fuera de muestra.** Todas las edades, error mediano (%):

| País | Año | Sin pistas (N) | S, antes | S, fuera | ST, fuera |
|---|---|---|---|---|---|
| Colombia | 1991 | 24 | 11 | 11 | 9 |
| Brasil | 2014 | 21 | 13 | 14 | 6 |
| México | 2011 | 23 | 19 | 24 | 21 |
| Ecuador | 2023 | 52 | 38 | 59 | 39 |
| EE. UU. | 1991 | 21 | 21 | 21 | 12 |

La razón de sexos sigue bajando el error a menos de la mitad en Colombia y en un tercio en Brasil. **En México y Ecuador deja de ayudar.** Para detectar un salto sin precedente, el modelo tiene que haber visto antes saltos parecidos, o conocer el total nacional.

### 6.10 Intervalos corregidos hacia atrás (script 117)

**La corrección.** Se suma a la varianza del modelo una parte que crece con los años de distancia *k* al dato más cercano:

> **desviación corregida = √( desviación del modelo² + b² · k )**

Es como añadir una segunda caminata aleatoria que empieza en el último año conocido. La estimación central no cambia. Tiene un solo número por calibrar, *b*:

| Escala | ρ_t estimada (nada se sabe del año) | ρ_t con el total nacional conocido |
|---|---|---|
| Logaritmo (este informe) | 0,104 | 0,120 |
| Logit (modelo de Colombia) | 0,093 | 0,104 |

**Cómo se calibró sin hacer trampa.**
- Se compararon seis formas (ninguna, factor fijo, y cuatro que crecen con la distancia) y se eligió la de mejor puntuación. La puntuación penaliza a la vez los intervalos que fallan y los innecesariamente anchos.
- **Un país fuera:** para evaluar cada país, tanto la forma como *b* salen solo de los otros cuatro. La forma elegida fue la misma en los diez casos de escala logarítmica, y *b* varió poco (de 0,093 a 0,130).
- **La mitad de los estados fuera:** *b* se calibra con media docena o más de estados de un país y se evalúa en el resto. Es una prueba más débil, porque las dos mitades comparten los años.
- Además del bloque de 15 años, se usaron otros cortes, que ocultan entre 10 y 35 años.

**Tabla 4. Cobertura según la distancia al primer año conocido.** Promedio de los países, cada uno corregido con los otros cuatro:

| Años de distancia | Países | Intervalo del modelo | Intervalo corregido |
|---|---|---|---|
| 1–5 | 5 | 0,83 | 0,91 |
| 6–10 | 5 | 0,79 | 0,90 |
| 11–15 | 5 | 0,77 | 0,91 |
| 16–20 | 5 | 0,73 | 0,89 |
| 21 o más | 3 | 0,67 | 0,91 |

![Cobertura antes y después de la corrección](../figures/09_international/intl_interval_calibration.png)

**Lo que muestra:**
1. **Hacia atrás, la cobertura en países no usados pasa de 0,66–0,92 a 0,78–0,99,** y su distancia media al 0,90 baja de 11 a 5 puntos. En Colombia pasa de 0,66 a 0,94. Con los estados fuera queda entre 0,87 y 0,96 en todos los casos.
2. **El precio es un intervalo más ancho.** En Colombia, en promedio de los 15 años, para una estimación de 1.000 muertes pasa de 730–1.370 a 550–1.830.
3. **No es exacta para cada país.** Brasil con todas las edades se queda en 0,78 y EE. UU. con todas las edades se pasa (0,99). Con cinco países no se puede afinar más.
4. **No arregla los saltos hacia adelante:** Ecuador 2021–24 queda en 0,48–0,54.
5. **Entre años conocidos no hace falta.** Ahí los intervalos ya eran correctos, y con la corrección cubrirían de más (0,90–1,00). La función no los toca salvo que se le pida.
6. **Ensanchar no corrige el sesgo.** Hacia atrás el modelo tiende a sobrestimar: un 29 % en Colombia, un 26 % en Brasil y un 39 % en Ecuador (media geométrica, todas las edades). Con el total nacional (ST) baja a 6 %, 8 % y 18 %.

![Colombia hacia atrás, con los dos intervalos](../figures/09_international/intl_interval_calibration_colombia.png)

**Para el modelo de Colombia.** El script 65 usa la escala logit y una ρ_t calculada con el total nacional, así que le corresponde *b* = 0,104. En esas condiciones, la cobertura de Colombia hacia atrás pasa de 0,72 a 0,92 con la corrección calibrada en los otros cuatro países. La función es `intl_widen()`, en `code/70`. **No está aplicada en ningún resultado publicado.**

### 6.11 Los cambios de un año a otro (script 116)

Todo lo anterior mide el nivel. Aquí se compara el cambio de la proporción violenta entre dos años ocultos seguidos, observado y estimado, fuera de muestra.

**Tabla 5. Cambios de un año a otro**

| Prueba | País | Edades | Correl. S | Correl. ST | Direc. S | Direc. ST | Tamaño S | Error "sin cambio" | Error S | Cobert. S |
|---|---|---|---|---|---|---|---|---|---|---|
| intermedios | Colombia | todas | 0,66 | 0,70 | 84 | 87 | 0,65 | 10 | 7 | 0,94 |
| intermedios | Brasil | todas | 0,33 | 0,40 | 75 | 77 | 0,36 | 8 | 7 | 0,94 |
| intermedios | Brasil | 15–44 | 0,33 | 0,40 | 76 | 78 | 0,37 | 7 | 5 | 0,94 |
| intermedios | México | todas | 0,48 | 0,62 | 74 | 86 | 0,41 | 13 | 12 | 0,91 |
| intermedios | México | 15–44 | 0,49 | 0,60 | 81 | 87 | 0,46 | 12 | 11 | 0,92 |
| intermedios | Ecuador | todas | 0,13 | 0,27 | 65 | 80 | 0,25 | 20 | 20 | 0,95 |
| intermedios | Ecuador | 15–44 | 0,08 | 0,17 | 60 | 79 | 0,15 | 20 | 20 | 0,93 |
| intermedios | EE. UU. | todas | 0,20 | 0,26 | 75 | 82 | 0,17 | 9 | 8 | 0,95 |
| intermedios | EE. UU. | 15–44 | 0,17 | 0,27 | 68 | 83 | 0,15 | 8 | 8 | 0,95 |
| hacia atrás | Colombia | todas | 0,49 | 0,59 | 80 | 87 | 0,53 | 12 | 10 | 0,85 |
| hacia atrás | Brasil | todas | 0,15 | 0,19 | 67 | 72 | 0,28 | 11 | 11 | 0,82 |
| hacia atrás | Brasil | 15–44 | 0,11 | 0,15 | 62 | 65 | 0,25 | 9 | 9 | 0,84 |
| hacia atrás | México | todas | 0,15 | 0,27 | 66 | 73 | 0,56 | 10 | 10 | 0,96 |
| hacia atrás | México | 15–44 | 0,17 | 0,30 | 70 | 78 | 0,36 | 9 | 10 | 0,97 |
| hacia atrás | Ecuador | todas | 0,10 | 0,20 | 61 | 79 | 0,29 | 21 | 23 | 0,94 |
| hacia atrás | Ecuador | 15–44 | −0,01 | 0,08 | 52 | 62 | 0,17 | 21 | 22 | 0,93 |
| hacia atrás | EE. UU. | todas | 0,05 | 0,31 | 56 | 82 | 0,02 | 9 | 9 | 0,89 |
| hacia atrás | EE. UU. | 15–44 | 0,04 | 0,25 | 53 | 80 | 0,11 | 9 | 10 | 0,91 |

- *Correlación* entre el cambio observado y el estimado. Sin la razón de sexos (N) es de 0,34 o menos en años intermedios y casi cero hacia atrás.
- *Dirección:* % de cambios con el signo correcto. Solo cuenta los cambios mayores que el azar de los conteos. Acertar por azar sería 50 %.
- *Tamaño relativo:* variabilidad de los cambios estimados dividida por la de los observados. Menos de 1 quiere decir que el modelo los suaviza.
- *Error:* el de S y el de suponer que nada cambia; mediana, en puntos porcentuales de cambio anual.

**Lo que muestra:**
1. **En Colombia el modelo sigue los cambios.** Acierta la dirección el 84 % de las veces en años intermedios y el 80 % hacia atrás, con correlaciones de 0,66 y 0,49. Aun así los suaviza: su tamaño es el 65 % y el 53 % del real.
2. **En México y Brasil los sigue a medias,** y solo en años intermedios (correlación de 0,33 a 0,49).
3. **Hacia atrás, fuera de Colombia, los cambios anuales estimados no son informativos:** la correlación no pasa de 0,17 y el error es prácticamente el mismo que suponer que nada cambia. Ahí solo se puede interpretar el nivel de varios años.
4. **El total nacional es lo que más ayuda:** con ST la dirección se acierta entre el 62 % y el 87 % de las veces.
5. **Los intervalos de los cambios ya están cerca de lo correcto** (0,82–0,97 hacia atrás, sin corrección). Lo que falla hacia atrás es una deriva lenta del nivel, no el ruido de cada año. Por eso la corrección crece con la distancia y se aplica solo al nivel.

El azar de los conteos baja las correlaciones, sobre todo en Ecuador, donde la mitad de las celdas tiene menos de 40 muertes violentas.

## 7. Qué implica

### Para el modelo de Colombia

1. **El uso histórico de Colombia está en la zona donde el método funciona:** la violencia pesa 12–15 % de las muertes, y en la prueba hacia atrás el error baja de 35 % a 18 % (de 36 % a 21 % del todo fuera de muestra).
2. **Antes de 1966 la violencia pesa menos, el 2–3 % de las muertes.** Ahí el método se parece a México o Brasil con todas las edades: la razón de sexos aporta poco, y el modelo depende de los anuarios. Coincide con la validación por departamento en Colombia: en 1946–65 el error es casi igual con y sin la razón de sexos.
3. **Los intervalos de la reconstrucción hacia atrás son demasiado estrechos** y hay que ampliarlos. La función `intl_widen()` lo hace (sección 6.10); falta aplicarla en el script 65. Afecta a los años sin ningún dato de homicidios antes de la serie (1915–22), no a los huecos entre años conocidos.
4. **El total nacional ayuda mucho,** como la OMS en 1966–77. Donde existe, conviene usarlo.
5. **Hacia atrás el modelo sobrestima** cuando no conoce el total nacional: un 29 % en Colombia en 1979–93. Conviene decirlo junto a cualquier cifra de años sin ese total.

### Para España

En 1936–39 las muertes violentas estimadas son el 10,5 % de las muertes del país (20–27 % en las provincias del frente, 9 % en la mediana), y el estimador se usa sobre totales de cuatro años en provincias con unas 7.400 muertes al año. Son condiciones parecidas a las de Colombia, donde el estimador directo es tan bueno como el modelo de estados ocultos (tabla 2) y en el año más dinámico casi tan bueno como el mejor (sección 6.5). Las provincias con poca violencia son las menos confiables; para ellas se usó también el modelo de estados ocultos, que en España da 192.900 muertes violentas en 1936–39 frente a 193.500 del directo. Los detalles están en el [informe de España](reporte_prueba_ciega_estimador_espana.html).

## 8. Qué falta

### Para el método

1. **Quitar el sesgo hacia atrás.** El modelo confunde con violencia el cambio lento de la razón de sexos no violenta, y sobrestima. Darle una tendencia, por ejemplo con la estructura por edad, es la mejora con más ganancia esperada. La corrección de los intervalos solo reconoce ese error, no lo quita.
2. **Aplicar los intervalos corregidos al modelo de Colombia** (script 65), con *b* = 0,104.
3. **Los saltos sin precedente** (Ecuador 2021–24) siguen sin resolverse: ni la estimación ni el intervalo los alcanzan.

Hecho: la versión logit de Colombia (25 de noviembre), y la calibración de los intervalos, la prueba fuera de muestra, el cierre de la filtración de ρ_t y la evaluación de los cambios (28 de diciembre).

### Para convertir este informe en artículo

1. **Poner como resultado principal la versión fuera de muestra** (tabla 3) y dejar la publicada en el anexo. Eso incluye rehacer en esa versión el bloque común 2011–18 (script 88) y la comparación de los tres métodos (script 86), que todavía usan parámetros de todos los datos.
2. **Comparar con los métodos publicados más cercanos** en los mismos bloques, y hacer una búsqueda bibliográfica sistemática.
3. **Dar la incertidumbre de las diferencias de error entre métodos,** remuestreando estados. Hoy solo la tiene la cobertura.
4. **Decidir el alcance:** la calibración se apoya en cinco países. Un sexto con buenas estadísticas permitiría una prueba realmente nueva.
5. **Probar un año con violencia y COVID a la vez** (Colombia 2020–21), que un revisor preguntará.
6. **Redacción:** reducir a 4 o 5 figuras y tablas, describir las fuentes y publicar datos y código en un paquete reproducible.

## Anexo: dónde está cada cosa

| Qué | Dónde |
|---|---|
| Núcleo del modelo y la regresión simple | `code/70_intl_model_functions.R` |
| Paneles por país | `code/71` (Brasil), `73` (México), `74` + `76` (EE. UU.), `77` (Ecuador) |
| Validación por bloques | `code/72_intl_validation.R` → `output/tables/intl_validation_scores.csv`, `_scores_units.csv`, `_predictions.csv`, `_parameters.csv` |
| Brasil, cuatro estados | `code/75_intl_brazil_top4_figure.R` |
| Versión logit | `code/78_intl_compositional_test.R` → `output/tables/intl_compositional_scores.csv` |
| Los tres métodos en los mismos bloques | `code/86_intl_three_methods.R` → `output/tables/intl_three_methods_scores.csv`, `_scores_unit_totals.csv` |
| Bloque común 2011–18 | `code/88_intl_holdout_2015.R` → `output/tables/intl_holdout_2015_scores.csv` |
| Prueba fuera de muestra, cambios anuales y año más dinámico | `code/116_intl_out_of_sample.R` → `output/tables/intl_out_of_sample_scores.csv`, `_changes.csv`, `_dynamic_years.csv`, `_parameters.csv`, `_predictions.csv` |
| Intervalos corregidos | `code/117_intl_interval_calibration.R` → `output/tables/intl_interval_calibration_coverage.csv`, `_distance.csv`, `_forms.csv`, `_parameters.csv`; función `intl_widen()` en `code/70` |
| Mapas | `code/89_intl_maps.R` → `figures/09_international/maps/` |
| Año más dinámico | `code/90_intl_dynamic_years.R` → `output/tables/intl_dynamic_years_scores.csv` |
| Figuras | `figures/09_international/` |
