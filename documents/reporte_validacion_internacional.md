# Validación internacional: ¿cuánto sirve la razón de sexos de las defunciones para reconstruir las muertes violentas?

*25 de noviembre de 2026; reescrito el 15 de diciembre de 2026; ampliado el 28 de diciembre con la prueba fuera de muestra, los intervalos corregidos y los cambios anuales (secciones 6.9 a 6.11); actualizado el 29 de diciembre: las tablas principales son ahora fuera de muestra y traen intervalos para las diferencias (secciones 6.1 y 6.4); ampliado el 31 de diciembre con el origen del sesgo hacia atrás (sección 6.12); actualizado el 1 de enero de 2027: con todas las edades, las tablas principales usan la versión que estima con las edades 15–44, y los tres métodos se comparan también con esas edades (sección 6.13) · scripts `code/70` a `78`, `86`, `88`, `90`, `116`, `117`, `125`, `146` a `148`, `150` (`intl_*`) y `151` · ese mismo día se añadió la prueba con COVID en Colombia 2020–2021 (sección 6.14)*

## Cómo leer este documento

| Sección | Qué responde |
|---|---|
| Resumen | Las conclusiones en una página |
| 1. La pregunta | Para qué se usa el modelo y por qué hay que probarlo fuera de Colombia |
| 2. La idea común | La identidad contable que usan todos los métodos, con ejemplos numéricos |
| 3. Los tres métodos | Cómo funciona cada uno, qué supone y qué datos necesita |
| 4. Los datos | Los cinco países |
| 5. Las pruebas | Qué se oculta, cómo se mide el error, con un ejemplo paso a paso |
| 6. Resultados | Error de cada método en cada país, con la incertidumbre de las diferencias; intervalos y versiones |
| 7. Qué implica | Para Colombia y para España |
| 8. Qué falta | Para el método y para convertir el informe en artículo |
| Anexo | Dónde está cada cosa, y las tablas anteriores al 29 de diciembre |

## Resumen

- **La pregunta.** En Colombia antes de 1966 no se conocen bien las muertes violentas por departamento. El modelo las reconstruye a partir de la razón hombres/mujeres de todas las muertes, que sí se conoce. Para saber cuánto confiar en eso, se probó donde la respuesta es conocida: Brasil, México, Estados Unidos, Ecuador y Colombia 1979–2019. Se ocultan años, cada método los estima y se compara con lo registrado.
- **La mejor versión estima primero con las edades 15–44 y pasa después a todas las edades** (versión A, sección 3.1). Desde el 1 de enero es la principal para todas las edades. Necesita muertes por sexo y edad en los años que se estiman.
- **En Colombia el método funciona muy bien,** porque la violencia es el 12–14 % de las muertes: el error baja de 18 % sin pistas a 8 % en años intermedios, y de 36 % a 12 % hacia atrás. Las dos mejoras se distinguen del azar.
- **En los demás países la mejora es menor.** En años intermedios es de 1 a 4 puntos en Brasil, México y EE. UU., y ninguna en Ecuador. Hacia atrás solo es clara en Brasil (de 23 % a 15 %). Fuera de Colombia y Brasil, buena parte viene de saber cuántas muertes hay a los 15–44 años, más que de la razón entre hombres y mujeres (sección 6.12).
- **Hacia atrás hay que tener cuidado.** Con la razón de sexos de todas las edades, el error sube en Ecuador, y en Brasil pasa de 23 % a 33 %. La razón de sexos de las muertes no violentas cambia de manera distinta en cada estado, y el modelo no puede separar ese cambio del de la violencia. Estimar con 15–44 años corrige buena parte, pero en Ecuador no mejora lo que se logra sin pistas.
- **El modelo todavía sobrestima hacia atrás:** un 12 % en Colombia, un 15 % en Brasil y un 10 % en Ecuador; antes, 29 %, 26 % y 39 %. Darle una tendencia a la razón no violenta no sirve (sección 6.12).
- **Ante el año de mayor cambio de cada país,** la versión por 15–44 baja el error a menos de la mitad en Colombia 1991 (24 % → 10 %) y Brasil 2014 (21 % → 8 %), y casi a la mitad en EE. UU. 1991 (21 % → 11 %). En México 2011 baja de 23 % a 17 %. En el salto de Ecuador 2023 sigue siendo muy alto (42 %).
- **De los tres métodos, el modelo de estados ocultos es el mejor o empata en casi todo.** Si se conoce el total nacional, gana a la regresión en Brasil, México y EE. UU. en años intermedios, y en Brasil también hacia atrás con todas las edades. La regresión solo gana con claridad en Ecuador hacia atrás. **Si la regresión usa también las edades 15–44, su desventaja se reduce casi a la mitad en años intermedios (de 4,0 a 2,3 puntos en promedio) y hacia atrás las dos empatan** (sección 6.13).
- **El estimador directo, el que se usa en España, solo compite en Colombia,** y sobre totales de varios años: 7 % frente a 5 % en años intermedios, y 11 % frente a 8 % hacia atrás con tendencia. Ninguna de las dos diferencias se distingue del azar. Con las edades 15–44 y tendencia queda igual de cerca o más: 6 % y 4 %. Ese es el caso de España en la guerra: mucha violencia y totales de varios años.
- **Los intervalos del 90 % son confiables en años intermedios** (contienen el valor real el 89–96 % de las veces), **pero demasiado estrechos hacia atrás** (78–91 % en la versión por 15–44). Una corrección que crece con la distancia al último dato los lleva a 85–96 % en países que no se usaron para calibrarla (sección 6.10).
- **Estas cifras son del todo fuera de muestra:** nada de los años ocultos entra en el cálculo. El orden general de los métodos es el mismo que en la versión anterior de este informe, pero varias ventajas que publicaba no se distinguen del azar. Ante el salto de Ecuador en 2021–24, ningún método es fiable.
- **Una epidemia que mata más hombres se confunde con violencia si se usan todas las edades.** En Colombia 2020–2021, con el COVID, el directo estima más del doble de las muertes violentas registradas y el modelo un 40 % de más. Con 15–44 años sobra un 11 %, y con 15–29, un 3 %, el error de un año corriente (sección 6.14).
- **Los cambios de un año a otro se siguen bien en Colombia:** el modelo acierta la dirección el 83–91 % de las veces. En Brasil, México y EE. UU. la acierta el 81–86 % en años intermedios. Hacia atrás, fuera de Colombia, conviene interpretar solo el nivel (sección 6.11).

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

**Un ejemplo.** En el bloque oculto de 1985–97, la razón de sexos de Antioquia sube con fuerza hacia 1991. Sin ella, el modelo solo ve 1984 y 1998, y traza una línea suave entre los dos: en 1991 estima 5.490 muertes violentas. Con ella, interpreta la subida como violencia y estima 12.184. Se registraron 12.237.

**Cómo se estima.** Por máxima verosimilitud con un filtro de Kalman extendido y su suavizador, unidad por unidad. El filtro recorre los años hacia adelante combinando, en cada año, lo que esperaba con lo que observa, cada cosa ponderada por su incertidumbre. El suavizador vuelve hacia atrás para que cada año aproveche también la información de los años siguientes. Los tres parámetros de ruido son comunes a todas las unidades de un país.

**Variantes en los años ocultos:**

| Variante | Qué ve el modelo en los años ocultos | Cuándo existe esa información |
|---|---|---|
| **N**, sin pistas | Nada: interpola entre los años vecinos | Es la referencia |
| **S**, razón de sexos | La razón de sexos de todas las muertes de cada unidad | Siempre que haya muertes por sexo |
| **ST**, razón de sexos + total nacional | Lo mismo, y después ajusta las unidades para que sumen el total nacional de violentas de ese año | Cuando se conoce el total nacional, como en Colombia en 1966–77 (OMS) |
| **A**, por 15–44 (principal para todas las edades) | Las muertes de 15–44 años por sexo | Cuando hay muertes por sexo y edad |
| **AT**, por 15–44 + total nacional | Lo mismo, ajustado al total nacional de violentas de todas las edades | Cuando además se conoce ese total |

**Cómo se calcula A (script 147).** Se corre S solo con las muertes de 15–44 años, donde la violencia pesa de tres a diez veces más. El resultado se multiplica por la razón entre violentas de todas las edades y violentas de 15–44 de cada unidad, tomada de los cinco años conocidos más cercanos a cada lado. En las unidades con pocas muertes, esa razón se acerca a la nacional. En cuatro estados pequeños de EE. UU. no hay datos de 15–44 y se usa S. A los 15–44 años, A y S son lo mismo.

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
| **Bloque común** (scripts 88 y 125) | 2011–18 en todos los países | La misma prueba en todos |
| **Año más dinámico** (scripts 90 y 150) | 11 años centrados en el año de mayor cambio de cada país | La prueba más dura para la interpolación |

En cada bloque se ocultan las violentas de todas las unidades a la vez, y cada bloque se prueba por separado: los demás años siguen visibles.

### 5.2 Cómo se mide el error, paso a paso

En cada celda (unidad × año oculto):

> error = | estimado − observado | / observado

y luego se toma la **mediana** de las celdas. Un error de 8 % quiere decir que en la mitad de las celdas el error fue menor que 8 %.

**Ejemplo: de dónde sale el 18 % de Colombia "sin pistas"** (primera celda de errores de la tabla 1). Todo fuera de muestra (script 125).

1. **Se oculta un bloque.** En el bloque 1985–97 se borran las muertes violentas de los 15 departamentos: 15 × 13 = 195 celdas.
2. **Cada método las estima.** "Sin pistas" solo sabe lo que pasó hasta 1984 y desde 1998.
3. **Se mide el error de cada celda.** Así quedan las de Antioquia:

| Año | Observado | Sin pistas | Error | Con razón de sexos | Error |
|---|---|---|---|---|---|
| 1985 | 3.457 | 3.002 | 13 % | 3.682 | 6 % |
| 1988 | 6.936 | 3.843 | 45 % | 6.972 | 1 % |
| 1991 | 12.237 | 5.490 | 55 % | 12.184 | 0 % |
| 1994 | 9.435 | 6.124 | 35 % | 10.137 | 7 % |
| 1997 | 8.390 | 7.181 | 14 % | 8.703 | 4 % |

   Sin pistas, el modelo no puede saber que en medio del bloque hubo un pico, y se queda corto a la mitad del camino. Con la razón de sexos lo ve.
4. **Se toma la mediana de las celdas del bloque.** Con los 15 departamentos, la mediana de las 195 celdas de 1985–97 es 20 %. Va de 8 % en Magdalena + Cesar a 35 % en Antioquia.
5. **Se promedian los bloques, ponderados por celdas.** El bloque 1998–2010 da 16 %. El promedio de 20 % y 16 % es **18 %**.

Todas las celdas de las tablas se calculan igual, cambiando el país, las edades, la prueba y el método.

### 5.3 Otras medidas

- **Cobertura:** la proporción de celdas cuyo valor real cae dentro del intervalo del 90 %. Lo ideal es 0,90. Menos quiere decir que el modelo cree saber más de lo que sabe.
- **Error sobre el total del bloque:** se suman las violentas de todos los años ocultos de cada unidad antes de medir el error. Así se usa el estimador directo en España, y así el ruido de un año se compensa con el de otro.

### 5.4 La incertidumbre de las diferencias

Que un método tenga menos error que otro puede deberse a qué estados hay en el país. Para saberlo, en las tablas 1 a 3 se remuestrean 2.000 veces los estados de cada país, con todos sus años, y se vuelve a calcular la diferencia de error. Si el intervalo del 95 % incluye el cero, **la diferencia no se distingue del azar**.

Límites de esos intervalos:
- Dejan fijos los ajustes, los bloques y los países. No dicen qué pasaría en otra época ni en otro país. Esto pesa más hacia atrás, donde hay un solo bloque por país.
- Son muchas comparaciones y no hay corrección por ello. Una diferencia cuyo intervalo roza el cero no debe destacarse.

### 5.5 Tres cautelas

- **Las secciones 6.1 a 6.6 son del todo fuera de muestra** (scripts 125, 147 y 150): las muertes violentas de los años ocultos se borran antes de calcular nada. En la 6.7 (primera parte) y la 6.8 los parámetros vienen del ajuste con todos los datos, y la razón de sexos nacional no violenta (ρ_t) usa la proporción violenta nacional de los años ocultos. La sección 6.9 mide cuánto cambia eso.
- **Conocer el total nacional es una ventaja real,** no una filtración: por eso los métodos que lo usan se comparan solo entre sí.
- **El error mide el nivel, no los cambios** de un año a otro. Esos están en la sección 6.11.

## 6. Resultados

### 6.1 Los tres métodos en las mismas celdas (script 125)

**Qué sabe cada método de los años ocultos:**

| Columna | Método | Sabe del año oculto |
|---|---|---|
| N | Estados ocultos, sin la razón de sexos: la referencia | nada |
| S | 1. Estados ocultos | las muertes de hombres y de mujeres |
| D | 3. Directo | lo mismo |
| DN | 3. Directo con tendencia | lo mismo |
| ST | 1. Estados ocultos con total | lo mismo y el total nacional de violentas |
| B1 | 2. Regresión | igual que ST |
| DT | 3. Directo con total | igual que ST |
| DNT | 3. Directo con tendencia y total | igual que ST |
| A | 1. Estados ocultos, por 15–44 | las muertes de hombres y de mujeres de 15–44 años |
| AT | 1. Estados ocultos, por 15–44, con total | lo mismo y el total nacional de violentas |

**Tabla 1. Error por unidad y año (%).** Error mediano; más bajo es mejor. En negrita, el menor de cada grupo: sin total (S, A, D, DN) y con total (ST, AT, B1, DT, DNT). A solo se aplica a todas las edades.

| Prueba | País | Edades | Violentas, % | Sin pistas (N) | S | **A** | D | DN | ST | **AT** | B1 | DT | DNT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| intermedios | Colombia | todas | 14,2 | 18 | 9 | **8** | 12 | 11 | 7 | **7** | 7 | 10 | 11 |
| intermedios | Brasil | todas | 5,5 | 10 | 9 | **7** | 25 | 21 | 8 | **7** | 17 | 20 | 20 |
| intermedios | Brasil | 15–44 | 25,4 | 8 | **7** | — | 16 | 14 | **6** | — | 11 | 13 | 13 |
| intermedios | México | todas | 3,9 | 17 | 16 | **13** | 49 | 43 | 13 | **11** | 19 | 54 | 40 |
| intermedios | México | 15–44 | 17,9 | 16 | **14** | — | 33 | 31 | **12** | — | 16 | 32 | 32 |
| intermedios | Ecuador | todas | 4,5 | 21 | 22 | **21** | 80 | 78 | 21 | 18 | **16** | 62 | 74 |
| intermedios | Ecuador | 15–44 | 17,9 | 20 | **21** | — | 58 | 60 | 18 | — | **15** | 49 | 55 |
| intermedios | EE. UU. | todas | 0,9 | 9 | 9 | **8** | 99 | 98 | 8 | **7** | 11 | 98 | 97 |
| intermedios | EE. UU. | 15–44 | 9,3 | 9 | **9** | — | 88 | 78 | **7** | — | 11 | 71 | 73 |
| hacia atrás | Colombia | todas | 11,9 | 36 | 21 | **12** | 22 | 19 | 18 | **11** | 14 | 19 | 18 |
| hacia atrás | Brasil | todas | 4,4 | 23 | 33 | **15** | 61 | 43 | 24 | **16** | 26 | 32 | 38 |
| hacia atrás | Brasil | 15–44 | 18,9 | 17 | **13** | — | 55 | 30 | **13** | — | 16 | 58 | 29 |
| hacia atrás | México | todas | 3,7 | 24 | 25 | **20** | 59 | 49 | 25 | **21** | 25 | 39 | 42 |
| hacia atrás | México | 15–44 | 15,3 | 21 | **22** | — | 44 | 56 | **19** | — | 21 | 48 | 43 |
| hacia atrás | Ecuador | todas | 3,9 | 29 | 39 | **36** | 95 | 96 | 39 | 34 | **21** | 95 | 95 |
| hacia atrás | Ecuador | 15–44 | 15,3 | 29 | **33** | — | 93 | 76 | 30 | — | **24** | 89 | 67 |
| hacia atrás | EE. UU. | todas | 1,0 | 18 | 18 | **17** | 1.249 | 122 | **13** | 13 | 16 | 40 | 100 |
| hacia atrás | EE. UU. | 15–44 | 9,3 | 15 | **18** | — | 99 | 99 | **15** | — | 15 | 96 | 92 |
| hacia adelante | Ecuador | todas | 6,2 | 57 | 56 | **47** | 91 | 97 | 63 | **41** | 44 | 92 | 87 |
| hacia adelante | Ecuador | 15–44 | 30,4 | 49 | **50** | — | 55 | 91 | 40 | — | 34 | **34** | 85 |

*La versión anterior, con parámetros de todos los años, está en el anexo (tabla A1).*

**Tabla 2. Diferencias de error por unidad y año, en puntos (intervalo del 95 %).** Negativa: gana el primer método. En negrita, las que se distinguen del azar. **P es la versión principal del modelo de estados ocultos:** A con todas las edades y S en 15–44. PT es la misma con el total nacional (AT y ST).

| Prueba | País | Edades | A − S | P − N | D − P | DN − P | B1 − PT | DNT − PT |
|---|---|---|---|---|---|---|---|---|
| intermedios | Colombia | todas | −0,9 (−2,7 a 0,5) | **−10,5** (−13,7 a −7,2) | **3,9** (2,4 a 6,6) | **3,3** (0,9 a 7,6) | 0,4 (−0,7 a 2,2) | **3,6** (0,8 a 7,4) |
| intermedios | Brasil | todas | **−2,0** (−2,8 a −1,1) | **−2,7** (−3,9 a −1,7) | **17,7** (13,1 a 23,3) | **14,1** (11,1 a 19,5) | **9,9** (7,4 a 13,5) | **13,6** (10,4 a 18,8) |
| intermedios | Brasil | 15–44 | — | **−1,4** (−2,3 a −0,5) | **9,0** (6,6 a 12,2) | **7,0** (4,7 a 10,3) | **5,3** (3,6 a 7,7) | **6,9** (4,9 a 9,9) |
| intermedios | México | todas | **−2,6** (−6,4 a −0,2) | **−3,6** (−7,2 a −1,0) | **35,6** (27,8 a 46,0) | **29,6** (20,8 a 39,8) | **7,4** (4,9 a 10,0) | **28,2** (19,9 a 39,4) |
| intermedios | México | 15–44 | — | **−2,3** (−4,7 a −0,2) | **18,9** (13,5 a 27,7) | **17,3** (13,0 a 26,0) | **3,9** (1,8 a 6,7) | **19,2** (13,8 a 27,6) |
| intermedios | Ecuador | todas | −1,1 (−6,8 a 4,3) | −0,0 (−4,4 a 3,4) | **58,3** (38,0 a 70,7) | **56,5** (35,8 a 69,9) | −2,4 (−5,7 a 2,4) | **55,2** (32,8 a 73,2) |
| intermedios | Ecuador | 15–44 | — | 0,4 (−2,0 a 2,2) | **37,1** (24,0 a 53,7) | **38,9** (21,3 a 55,1) | −2,2 (−5,8 a 0,8) | **37,3** (18,7 a 57,1) |
| intermedios | EE. UU. | todas | **−0,9** (−1,6 a −0,2) | **−1,2** (−1,8 a −0,3) | **91,2** (89,7 a 92,3) | **89,9** (85,8 a 91,2) | **4,7** (3,5 a 6,2) | **89,9** (75,0 a 91,2) |
| intermedios | EE. UU. | 15–44 | — | −0,1 (−0,5 a 0,2) | **79,5** (70,6 a 86,3) | **69,0** (57,8 a 78,1) | **3,7** (2,3 a 5,3) | **65,5** (55,7 a 74,1) |
| intermedios | Promedio de países | todas | **−1,5** (−3,0 a −0,3) | **−3,6** (−4,9 a −2,5) | **41,3** (36,8 a 44,9) | **38,7** (34,1 a 42,4) | **4,0** (3,0 a 5,4) | **38,1** (32,2 a 42,7) |
| intermedios | Promedio de países | 15–44 | — | **−0,8** (−1,8 a −0,2) | **36,1** (31,6 a 41,4) | **33,0** (28,1 a 38,3) | **2,7** (1,6 a 3,9) | **32,2** (26,8 a 38,4) |
| hacia atrás | Colombia | todas | **−9,6** (−18,9 a −5,8) | **−23,9** (−37,1 a −16,7) | **9,9** (4,6 a 21,5) | **7,3** (2,3 a 13,8) | 2,9 (−1,2 a 9,7) | **6,7** (3,9 a 11,0) |
| hacia atrás | Brasil | todas | **−18,2** (−32,6 a −7,5) | **−8,7** (−15,7 a −2,7) | **45,7** (31,7 a 59,2) | **28,5** (17,9 a 41,3) | **10,1** (4,5 a 17,0) | **22,1** (14,3 a 34,7) |
| hacia atrás | Brasil | 15–44 | — | **−3,9** (−9,1 a −0,3) | **41,5** (31,3 a 52,5) | **17,1** (8,6 a 28,3) | 3,4 (−0,3 a 7,8) | **16,2** (8,8 a 27,2) |
| hacia atrás | México | todas | −5,4 (−14,0 a 2,6) | −4,1 (−9,5 a 2,8) | **39,1** (26,1 a 62,1) | **29,7** (16,9 a 47,8) | 4,0 (−4,2 a 14,0) | **20,7** (10,5 a 35,8) |
| hacia atrás | México | 15–44 | — | 1,7 (−3,4 a 7,4) | **22,2** (12,9 a 34,0) | **33,7** (19,1 a 46,6) | 2,2 (−2,7 a 7,7) | **24,0** (13,1 a 34,0) |
| hacia atrás | Ecuador | todas | −2,9 (−14,7 a 6,7) | 6,7 (−1,6 a 15,3) | **59,3** (51,5 a 64,5) | **59,7** (48,6 a 65,1) | **−13,2** (−18,7 a −5,7) | **60,5** (46,5 a 67,5) |
| hacia atrás | Ecuador | 15–44 | — | 4,3 (−4,6 a 13,1) | **59,5** (52,6 a 64,5) | **42,6** (30,7 a 55,7) | **−5,7** (−10,3 a −1,6) | **37,2** (23,9 a 56,3) |
| hacia atrás | EE. UU. | todas | −1,0 (−3,3 a 2,9) | −1,2 (−3,5 a 2,6) | **1.232,0** (1.028,0 a 1.490,0) | **105,8** (81,7 a 180,3) | 2,7 (−2,5 a 6,1) | **86,2** (78,9 a 88,5) |
| hacia atrás | EE. UU. | 15–44 | — | **2,6** (0,5 a 5,7) | **80,9** (77,3 a 83,5) | **81,2** (76,2 a 83,9) | 0,2 (−4,8 a 4,0) | **76,5** (58,2 a 84,7) |
| hacia atrás | Promedio de países | todas | **−7,4** (−11,9 a −4,0) | **−6,2** (−10,0 a −3,0) | **277,3** (236,6 a 329,5) | **46,2** (38,9 a 61,3) | 1,3 (−1,1 a 4,6) | **39,3** (34,8 a 43,3) |
| hacia atrás | Promedio de países | 15–44 | — | 1,2 (−1,9 a 4,1) | **51,0** (46,9 a 55,4) | **43,6** (38,1 a 48,7) | 0,0 (−2,3 a 2,1) | **38,5** (31,8 a 44,6) |
| hacia adelante | Ecuador | todas | **−9,0** (−15,9 a −5,7) | **−9,6** (−14,1 a −3,4) | **43,2** (2,3 a 59,6) | **49,6** (36,9 a 62,2) | 2,9 (−20,5 a 17,9) | **45,8** (11,4 a 58,8) |
| hacia adelante | Ecuador | 15–44 | — | 1,0 (−1,3 a 4,1) | 5,7 (−22,3 a 49,5) | 41,2 (−4,7 a 51,4) | −5,8 (−23,1 a 7,7) | **45,4** (3,3 a 57,9) |

![Todas las edades: qué método se equivoca menos](../figures/09_international/intl_ages_15_44_differences.png)

*Las diferencias con S en todas las edades están en `output/tables/intl_three_methods_oos_differences.csv`.*

**Cómo se lee:**
1. **A mejora a S con todas las edades.** El error es menor en las once pruebas, y se distingue del azar en seis: Brasil (las dos), México y EE. UU. en años intermedios, Colombia hacia atrás y el salto de Ecuador. En promedio baja 1,5 puntos en años intermedios y 7,4 hacia atrás.
2. **Frente a no tener pistas (P − N),** la mejora en Colombia es de 10,5 puntos en años intermedios y 23,9 hacia atrás. Con todas las edades también es clara en Brasil, y en México y EE. UU. en años intermedios. En 15–44, solo en Brasil y en México en años intermedios.
3. **Hacia atrás no siempre ayuda.** En 15–44 empeora el resultado en EE. UU., y en Ecuador el error es mayor que sin pistas, aunque la diferencia no se distingue del azar.
4. **Sin el total nacional, el modelo de estados ocultos gana al directo en todas las pruebas,** salvo en el salto de Ecuador a los 15–44 años, donde no se distinguen. Con S, en Colombia hacia atrás empataban.
5. **Con el total nacional, gana a la regresión** en Brasil, México y EE. UU. en años intermedios, y en Brasil hacia atrás con todas las edades. En Colombia no se distinguen. La regresión solo gana con claridad en Ecuador hacia atrás. Pero ahí la razón de sexos no es lo que ayuda: en 15–44, la misma regresión sin ella se equivoca menos (20 % frente a 24 %).
6. **Ante el salto de Ecuador en 2021–24 ningún método es fiable:** los errores van de 34 % a 97 %. Con todas las edades, A baja de 56 % a 47 %, y con el total nacional de 63 % a 41 %, todavía demasiado.
7. **El estimador directo solo se acerca en Colombia.** En los demás países, en años intermedios y hacia atrás, su error va de 13 % a 1.249 %. Donde la violencia pesa menos del 5 %, hasta la mitad de sus estimaciones son negativas y se dejan en el mínimo.

**Una cautela.** A usa un dato que los otros métodos no usan en esta tabla: la edad de los muertos. La sección 6.13 compara los tres métodos con ese dato.

**Tabla 3. Error sobre el total del bloque por unidad (%)**

| Prueba | País | Edades | Violentas, % | Sin pistas (N) | S | **A** | D | DN | ST | **AT** | B1 | DT | DNT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| intermedios | Colombia | todas | 14,2 | 20 | 7 | **5** | 7 | 7 | 5 | 5 | **4** | 5 | 7 |
| intermedios | Brasil | todas | 5,5 | 10 | 8 | **5** | 20 | 16 | 6 | **5** | 13 | 16 | 15 |
| intermedios | Brasil | 15–44 | 25,4 | 8 | **5** | — | 12 | 9 | **4** | — | 10 | 8 | 8 |
| intermedios | México | todas | 3,9 | 14 | 14 | **11** | 28 | 29 | 9 | **8** | 14 | 30 | 28 |
| intermedios | México | 15–44 | 17,9 | 11 | **10** | — | 19 | 19 | **9** | — | 13 | 18 | 20 |
| intermedios | Ecuador | todas | 4,5 | 15 | **15** | 16 | 53 | 44 | **10** | 12 | 10 | 29 | 30 |
| intermedios | Ecuador | 15–44 | 17,9 | 13 | **14** | — | 41 | 39 | 14 | — | **10** | 35 | 41 |
| intermedios | EE. UU. | todas | 0,9 | 6 | 6 | **5** | 50 | 51 | **5** | 5 | 8 | 63 | 43 |
| intermedios | EE. UU. | 15–44 | 9,3 | 6 | **6** | — | 44 | 34 | **5** | — | 10 | 33 | 36 |
| hacia atrás | Colombia | todas | 11,9 | 36 | 24 | **8** | 16 | 11 | 11 | **7** | 9 | 9 | 7 |
| hacia atrás | Brasil | todas | 4,4 | 21 | 27 | **10** | 41 | 27 | 23 | **10** | 20 | 29 | 24 |
| hacia atrás | Brasil | 15–44 | 18,9 | 14 | **7** | — | 39 | 26 | **8** | — | 10 | 40 | 25 |
| hacia atrás | México | todas | 3,7 | 23 | 22 | **15** | 42 | 22 | 24 | **18** | 30 | 18 | 26 |
| hacia atrás | México | 15–44 | 15,3 | 19 | **20** | — | 24 | 35 | 20 | — | **16** | 27 | 24 |
| hacia atrás | Ecuador | todas | 3,9 | 12 | 33 | **26** | 66 | 76 | 30 | 23 | **18** | 67 | 65 |
| hacia atrás | Ecuador | 15–44 | 15,3 | 23 | **28** | — | 64 | 53 | 26 | — | **17** | 64 | 44 |
| hacia atrás | EE. UU. | todas | 1,0 | 10 | 11 | **10** | 1.207 | 191 | 12 | **10** | 14 | 36 | 80 |
| hacia atrás | EE. UU. | 15–44 | 9,3 | 10 | **14** | — | 55 | 81 | 13 | — | **12** | 62 | 70 |
| hacia adelante | Ecuador | todas | 6,2 | 50 | 51 | 45 | **33** | 63 | 73 | 50 | 58 | 31 | **26** |
| hacia adelante | Ecuador | 15–44 | 30,4 | 50 | 50 | — | **38** | 67 | 37 | — | 24 | **13** | 20 |

*La versión anterior está en el anexo (tabla A2). Los intervalos de las diferencias, en `output/tables/intl_three_methods_oos_differences.csv` y, para A, en `intl_ages_15_44_differences.csv`.*

**Cómo se lee:**
1. **Los errores bajan en la mayoría de los casos,** porque los errores de años distintos se compensan. En Colombia hacia atrás, A baja de 12 % a 8 %. S, en cambio, sube de 21 % a 24 %, porque sobrestima todos los años.
2. **En Colombia el estimador directo sigue cerca del modelo de estados ocultos.** En años intermedios da 7 % frente a 5 % de A. Hacia atrás, el directo con tendencia da 11 % frente a 8 %. Ninguna diferencia se distingue del azar (3,9 puntos hacia atrás, de −7,9 a 12,1). Frente a S, el directo con tendencia ganaba hacia atrás. Es la condición en que se usa en España: violencia por encima del 10 % de las muertes y totales de varios años.
3. **En los demás países el directo queda por detrás en años intermedios:** entre 9 % y 53 % de error en Brasil, México y Ecuador, y entre 34 % y 51 % en EE. UU., frente a 5–16 % del modelo principal.

### 6.2 El error según el peso de la violencia (script 150)

![Error según el peso de la violencia](../figures/09_international/intl_error_by_violent_share_oos.png)

*Cada línea es un estado o departamento. Círculo hueco: sin pistas. Lleno: con el modelo. A la derecha, donde la violencia pesa más, los puntos llenos quedan por debajo de los huecos.*

Con todas las edades, 142 unidades según el peso de la violencia en los años ocultos:

| Violentas, % de las muertes | Unidades | Sin pistas (N) | S | **A** | Unidades donde A mejora a N |
|---|---|---|---|---|---|
| Menos de 2 | 55 | 12 | 11 | 12 | 67 % |
| 2 a 5 | 40 | 17 | 21 | 16 | 60 % |
| 5 a 10 | 37 | 17 | 15 | 12 | 84 % |
| Más de 10 | 10 | 21 | 8 | **6** | 90 % |

*Mediana del error de las unidades (%).*

Es la sección 2.2 vista en los datos: **el modelo sirve de verdad donde la violencia pasa del 5 % de las muertes.** Por debajo, ayuda poco. En las muertes de 15–44 años el umbral es más alto: la razón de sexos mejora 3 de cada 4 unidades cuando la violencia pasa del 20 %, y solo 1 de cada 3 por debajo.

### 6.3 Error por bloque (script 150)

Todas las edades. Error mediano por unidad y año (%), fuera de muestra:

| País | Bloque | Violentas, % | Sin pistas (N) | S | **A** | Con total (ST) | Con total (AT) |
|---|---|---|---|---|---|---|---|
| Colombia | 1985–97 | 15 | 20 | 11 | **10** | 9 | 9 |
|  | 1998–10 | 13 | 16 | 6 | **5** | 5 | 5 |
|  | 1979–93, hacia atrás | 12 | 36 | 21 | **12** | 18 | 11 |
| Brasil | 1985–92 | 5 | 11 | 10 | **10** | 9 | 10 |
|  | 1995–02 | 6 | 9 | 9 | **8** | 10 | 9 |
|  | 2003–10 | 6 | 7 | 6 | **4** | 5 | 4 |
|  | 2011–18 | 6 | 12 | 11 | **6** | 6 | 5 |
|  | 1979–93, hacia atrás | 4 | 23 | 33 | **15** | 24 | 16 |
| México | 1996–03 | 3 | 10 | 10 | **10** | 11 | 10 |
|  | 2004–11 | 4 | 21 | 21 | **17** | 14 | 13 |
|  | 2012–18 | 5 | 20 | 17 | **12** | 14 | 11 |
|  | 1990–04, hacia atrás | 4 | 24 | 25 | **20** | 25 | 21 |
| EE. UU. | 1984–91 | 1 | 10 | 10 | **8** | 8 | 7 |
|  | 1992–99 | 1 | 9 | 8 | **7** | 7 | 7 |
|  | 2006–13 | 1 | 8 | 8 | **8** | 7 | 7 |
|  | 1968–82, hacia atrás | 1 | 18 | 18 | **17** | 13 | 13 |
| Ecuador | 1995–02 | 5 | 20 | 22 | **21** | 16 | 18 |
|  | 2005–12 | 5 | 22 | 23 | **21** | 25 | 18 |
|  | 1990–04, hacia atrás | 4 | 29 | 39 | **36** | 39 | 34 |
|  | 2021–24, hacia adelante | 6 | 57 | 56 | **47** | 63 | 41 |

**Lo que muestra:**
1. **El modelo ayuda más donde la violencia pesa más y cambia más,** como en Colombia, Brasil 2011–18 o México 2012–18.
2. **En México 2004–11, la guerra contra el narco, hace falta el total nacional.** Sin él, A baja el error de 21 % a 17 %; con él, a 13 %.
3. **En cuatro bloques A no mejora a no tener pistas:** México 1996–2003, EE. UU. 2006–13, y Ecuador 1995–2002 y hacia atrás. En los tres primeros, años tranquilos, interpolar ya funciona.
4. **En Ecuador 2021–24 el error baja, pero sigue siendo alto:** de 57 % a 47 %, y 41 % con el total.

Los bloques de las muertes de 15–44 años están en `output/tables/intl_oos_scores_blocks.csv`.

*La versión anterior de esta tabla usaba parámetros de todos los datos y daba, por ejemplo, 48 % con S y 33 % con ST en Ecuador 2021–24. Fuera de muestra son 56 % y 63 %.*

### 6.4 El mismo bloque en todos los países, 2011–2018 (script 125)

Para comparar los países en igualdad de condiciones, se ocultan los mismos años en todos. Error mediano por unidad y año (%), fuera de muestra:

| País | Edades | Violentas, % | Sin pistas (N) | S | **A** | D | DN | ST | **AT** | B1 | DT | DNT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Colombia | todas | 7,4 | 9 | 7 | **5** | 14 | 13 | 5 | **4** | 14 | 12 | 11 |
| Brasil | todas | 5,6 | 12 | 11 | **6** | 14 | 13 | 6 | **5** | 15 | 17 | 12 |
| Brasil | 15–44 | 29,5 | 10 | **8** | — | 9 | 10 | **5** | — | 12 | 7 | 8 |
| México | todas | 4,7 | 18 | 16 | **12** | 47 | 28 | 14 | **12** | 19 | 56 | 28 |
| México | 15–44 | 23,0 | 19 | **13** | — | 25 | 22 | **12** | — | 16 | 22 | 20 |
| Ecuador | todas | 2,9 | 31 | 27 | **22** | 95 | 91 | **23** | 23 | 29 | 92 | 80 |
| Ecuador | 15–44 | 12,8 | 28 | **25** | — | 67 | 65 | **21** | — | 25 | 82 | 66 |
| EE. UU. | todas | 0,7 | 9 | 9 | **8** | 99 | 98 | 8 | **8** | 14 | 99 | 97 |
| EE. UU. | 15–44 | 8,2 | 9 | **9** | — | 91 | 72 | **8** | — | 13 | 96 | 70 |

Diferencias, en puntos (intervalo del 95 %):

| País | Edades | A − S | P − N | D − P | DN − P | B1 − PT | DNT − PT |
|---|---|---|---|---|---|---|---|
| Colombia | todas | −1,9 (−4,5 a 0,6) | **−3,6** (−6,7 a −1,3) | **8,2** (4,0 a 11,5) | **7,2** (2,8 a 12,0) | **9,3** (5,7 a 15,5) | **6,6** (4,5 a 11,3) |
| Brasil | todas | **−4,6** (−6,6 a −2,5) | **−5,7** (−9,7 a −3,1) | **8,2** (5,3 a 12,0) | **6,9** (3,5 a 10,9) | **10,1** (5,0 a 18,2) | **7,1** (4,7 a 9,6) |
| Brasil | 15–44 | — | **−2,2** (−4,9 a −0,2) | 1,1 (−1,7 a 4,2) | 1,6 (−0,0 a 3,9) | **7,0** (3,1 a 12,1) | **2,3** (0,8 a 4,1) |
| México | todas | −3,1 (−8,0 a 1,6) | **−5,6** (−13,1 a −0,9) | **34,9** (19,8 a 52,8) | **15,6** (6,8 a 25,0) | **7,0** (0,8 a 13,7) | **16,7** (9,5 a 25,1) |
| México | 15–44 | — | **−5,9** (−9,9 a −1,6) | **11,7** (7,1 a 19,6) | **9,4** (5,8 a 17,2) | 3,3 (−0,4 a 8,0) | **8,0** (4,5 a 15,1) |
| Ecuador | todas | −5,4 (−11,5 a 1,5) | **−9,4** (−15,1 a −1,5) | **73,5** (63,9 a 79,2) | **69,6** (50,7 a 73,8) | 5,9 (−0,1 a 13,4) | **57,3** (39,6 a 71,7) |
| Ecuador | 15–44 | — | −2,6 (−10,1 a 2,7) | **41,5** (28,6 a 58,6) | **40,2** (23,7 a 62,6) | 4,1 (−1,6 a 11,7) | **45,3** (30,7 a 62,5) |
| EE. UU. | todas | −0,9 (−2,4 a 0,1) | −0,9 (−2,3 a 0,3) | **91,1** (89,4 a 92,9) | **90,0** (86,7 a 91,5) | **6,1** (3,6 a 8,7) | **89,3** (76,8 a 91,4) |
| EE. UU. | 15–44 | — | 0,1 (−0,3 a 0,7) | **82,1** (62,3 a 88,9) | **63,5** (50,9 a 83,7) | **5,1** (2,8 a 6,8) | **62,1** (47,3 a 81,5) |
| Promedio de países | todas | **−3,2** (−4,8 a −1,4) | **−5,0** (−7,1 a −3,1) | **43,2** (39,5 a 47,1) | **37,9** (33,6 a 40,2) | **7,7** (5,6 a 10,7) | **35,4** (30,6 a 38,9) |
| Promedio de países | 15–44 | — | **−2,6** (−4,8 a −0,8) | **34,1** (27,7 a 39,4) | **28,7** (22,8 a 37,0) | **4,9** (2,8 a 7,4) | **29,4** (23,9 a 36,0) |

![Observado y estimado en 2015](../figures/09_international/intl_holdout_2015_15_44.png)

*Cada punto es un estado o departamento en 2015, un año en medio del bloque, con todas las edades y fuera de muestra (script 150). En ese año A tiene un error de 10 % en Colombia, 9 % en Brasil, 15 % en México, 26 % en Ecuador y 8 % en EE. UU.; con S eran 10 %, 12 %, 28 %, 16 % y 7 %. Un solo año es más ruidoso que el bloque entero: en Ecuador A es mejor que S en el conjunto (22 % frente a 27 %).*

**Lo que muestra:**
1. **Con todas las edades, A reduce el error frente a no tener pistas en todos los países menos EE. UU.,** entre 4 y 9 puntos. En 15–44 la mejora solo es clara en Brasil y México.
2. **En promedio de los países** la mejora es de 5,0 puntos con todas las edades y 2,6 en 15–44. Con S era de 1,8 en todas las edades.
3. **Con el total nacional, gana a la regresión** en Colombia, Brasil y EE. UU., y en México con todas las edades. En Ecuador no se distinguen.
4. **El estimador directo solo se acerca en Brasil 15–44,** donde la violencia es el 30 % de las muertes.

### 6.5 El año de mayor cambio de cada país (scripts 147 y 150)

Un año tranquilo favorece a la interpolación. Por eso se ocultó también un bloque de 11 años centrado en el año de mayor cambio de cada país, para que quede lo más lejos posible de los años conocidos (en Ecuador son 7 años, sin datos después). Todas las edades. Error mediano por unidad en ese año (%), fuera de muestra:

| País | Año | Qué pasó | Violentas, % | N | S | **A** | D | DN | ST | **AT** | B1 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Colombia | 1991 | Pico de la guerra del narcotráfico | 18 | 24 | 11 | 10 | 9 | **8** | 9 | 10 | **7** |
| México | 2011 | Pico de la guerra contra el narco (×2,7 desde 2007) | 6 | 23 | 24 | **17** | 39 | 44 | 21 | **15** | 40 |
| Brasil | 2014 | Subida hasta el máximo de 2017 | 6 | 21 | 14 | **8** | 27 | 17 | **6** | **6** | 14 |
| EE. UU. | 1991 | Pico de comienzos de los noventa | 1 | 21 | 21 | **11** | 98 | 99 | 12 | **7** | 17 |
| Ecuador | 2023 | Violencia ×5 desde 2020 (prueba hacia adelante) | 9 | 52 | 59 | 42 | **37** | 97 | 39 | **22** | 80 |

*ST, AT y B1 reciben el total nacional del año; las demás, no. En negrita, la mejor de cada grupo.*

![El año más dinámico de cada país](../figures/09_international/intl_dynamic_years_oos.png)

![El bloque oculto año por año](../figures/09_international/intl_dynamic_years_over_time_oos.png)

![La unidad más violenta de cada país](../figures/09_international/intl_dynamic_years_top_unit_oos.png)

**Lo que muestra:**
1. **En el año de mayor cambio, estimar con las edades 15–44 vale más.** Baja el error a menos de la mitad en Colombia y Brasil, a cerca de la mitad en EE. UU., y de 23 % a 17 % en México.
2. **El total nacional sale casi exacto en Colombia y México sin haberlo visto** (+1 % y −2 %), y se queda corto en Brasil (−5 %) y EE. UU. (−13 %).
3. **El salto de Ecuador no se alcanza.** A estima la mitad de las muertes violentas del país. El estimador directo da un error mediano algo menor en 2023 (37 %), pero por casualidad: en todo el bloque su error es del 96 %, y en 2020 estima diez veces las violentas registradas, porque el COVID mató más hombres (sección 6.14).
4. **En Colombia 1991, con violencia del 18 %, los métodos de la tabla que usan la razón de sexos quedan entre 7 % y 11 %.** Con 15 departamentos, esas diferencias no bastan para ordenarlos.
5. **La regresión simple falla en México y Ecuador** (40 % y 80 %), aunque conoce el total nacional: el salto fue mayor que todo lo que vio en los años conocidos.

Para saber cuánto cambia esto frente a la versión anterior, ver la sección 6.9.

**Mapas** de las muertes violentas registradas y estimadas en estos años, con la misma versión, en `figures/09_international/maps/` (script 89, archivos terminados en `_oos`).

### 6.6 Observado y estimado por unidad (script 150)

Años intermedios y Ecuador 2021–24, todas las edades, fuera de muestra, con la versión por 15–44 años. En años intermedios, la banda contiene el valor registrado el 90–94 % de las veces; en Ecuador 2021–24, solo el 52 %.

![Colombia](../figures/09_international/colombia_predictive_check_oos.png)

![Brasil](../figures/09_international/brazil_predictive_check_oos.png)

![México](../figures/09_international/mexico_predictive_check_oos.png)

![Ecuador](../figures/09_international/ecuador_predictive_check_oos.png)

![Estados Unidos](../figures/09_international/us_predictive_check_oos.png)

![Brasil, los cuatro estados más violentos](../figures/09_international/brazil_top4_observed_predicted_oos.png)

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

**Qué usaba de más la validación anterior (tablas A1 y A2 del anexo).** En los años ocultos no se veían las muertes violentas de cada unidad, pero cuatro cantidades del modelo sí las habían visto:
1. las tres velocidades y ruidos, estimados con todos los años;
2. π, la proporción de hombres entre las víctimas (salvo en Colombia, donde es un supuesto fijo);
3. el punto de partida de cada unidad;
4. ρ_t, la razón nacional no violenta, calculada con el total nacional de violentas del año oculto.

**Qué se hizo.** Se borraron las muertes violentas de los años ocultos antes de cualquier cálculo y se volvió a estimar todo en cada bloque. En S, ρ_t de los años ocultos también se estima, con el mismo modelo aplicado a la serie nacional, y su incertidumbre entra en el intervalo. ST conoce el total nacional por definición, así que solo cambian sus parámetros.

**Tabla 4. Error y cobertura, antes y después.** *N, S y ST*: las variantes de la sección 3.1. *Antes*: la versión anterior. El error es aquí la mediana de todas las celdas de la prueba, y no el promedio de las medianas de los bloques; por eso puede diferir en 1 punto del de las tablas 1 y A1. *Fuera*: todo reestimado sin el bloque. *Corregida*: los mismos intervalos con la corrección de la sección 6.10, calibrada sin usar el país de la fila.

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
2. **Hacia atrás el error sube un poco:** de 18 % a 21 % en Colombia, de 29 % a 33 % en Ecuador 15–44, y como mucho 2 puntos en los demás casos. En Colombia la razón de sexos sigue reduciendo mucho el error (36 → 21). En los demás países hacia atrás solo ayuda en Brasil 15–44 (tabla 2).
3. **La mejora en Ecuador hacia adelante desaparece.** Pasaba de 58 % a 48 % con la razón de sexos; fuera de muestra da 56 %, casi igual que sin pistas (57 %). Con el total nacional (ST) empeora aún más, de 33 % a 63 %. Los parámetros estimados con todos los años ya "sabían" que la violencia podía dar ese salto; los de 1990–2020 no.
4. **La cobertura hacia atrás sigue siendo baja,** entre 0,66 y 0,92. En México y EE. UU. 15–44 mejora algo, porque ahora el intervalo incluye la incertidumbre de ρ_t.

**El año de mayor cambio (sección 6.5), fuera de muestra.** Todas las edades, error mediano (%):

| País | Año | Sin pistas (N) | S, antes | S, fuera | ST, fuera | A, fuera | AT, fuera |
|---|---|---|---|---|---|---|---|
| Colombia | 1991 | 24 | 11 | 11 | 9 | 10 | 10 |
| Brasil | 2014 | 21 | 13 | 14 | 6 | 8 | 6 |
| México | 2011 | 23 | 19 | 24 | 21 | 17 | 15 |
| Ecuador | 2023 | 52 | 38 | 59 | 39 | 42 | 22 |
| EE. UU. | 1991 | 21 | 21 | 21 | 12 | 11 | 7 |

Con S, la razón de sexos sigue bajando el error a menos de la mitad en Colombia y en un tercio en Brasil, y **en México y Ecuador deja de ayudar.** La versión por 15–44 (A) es mejor o igual que S en los cinco países: en México baja de 23 % sin pistas a 17 %, y en EE. UU. de 21 % a 11 %. En Ecuador baja a 42 % y se queda en la mitad del total nacional: para alcanzar un salto sin precedente, el modelo tiene que haber visto antes saltos parecidos, o conocer el total nacional.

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

**Tabla 5. Cobertura según la distancia al primer año conocido.** Promedio de los países, cada uno corregido con los otros cuatro:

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

**Los intervalos de la versión por 15–44 (script 147).** Su incertidumbre suma dos partes: la del modelo a los 15–44 años, y la de la razón entre todas las edades y 15–44, que se mide en los años conocidos viendo cuánto cambia al alejarse. Después se aplica la misma clase de corrección, con las mismas seis formas y la misma regla de dejar un país fuera.

*Cobertura del intervalo del 90 % de A, todas las edades:*

| Prueba | País | Intervalo del modelo | Corregido, calibrado en otros países | Corregido, calibrado en otros estados del país |
|---|---|---|---|---|
| intermedios | Colombia | 0,92 | — | — |
| intermedios | Brasil | 0,93 | — | — |
| intermedios | México | 0,90 | — | — |
| intermedios | Ecuador | 0,94 | — | — |
| intermedios | EE. UU. | 0,94 | — | — |
| hacia atrás | Colombia | 0,78 | 0,96 | 0,89 |
| hacia atrás | Brasil | 0,80 | 0,85 | 0,82 |
| hacia atrás | México | 0,91 | 0,93 | 0,93 |
| hacia atrás | Ecuador | 0,83 | 0,85 | 0,91 |
| hacia atrás | EE. UU. | 0,80 | 0,86 | 0,86 |
| hacia adelante | Ecuador | 0,52 | 0,52 | 0,57 |


*En años intermedios no se corrige, como en S.*

- **Hacia atrás, la cobertura pasa de 0,78–0,91 a 0,85–0,96.** Queda a 5 puntos de 0,90 en promedio, igual que S.
- **El intervalo es más estrecho.** En Colombia, para una estimación de 1.000 muertes va de 620 a 1.610, frente a 550–1.830 con S.
- **A cualquier distancia ronda el 90 %:** entre 0,89 y 0,93, de 1 a más de 20 años.
- **La forma de la corrección es menos segura que en S.** Con todos los países gana una que crece en proporción a la distancia (*b* = 0,020), casi empatada con la de la tabla anterior, y la elegida cambia según el país que se deje fuera.
- **No arregla el salto de Ecuador** (0,52).

![Colombia hacia atrás, estimando con 15–44](../figures/09_international/intl_ages_15_44_colombia.png)

**Para el modelo de Colombia.** El script 65 usa la escala logit y una ρ_t calculada con el total nacional, así que le corresponde *b* = 0,104. En esas condiciones, la cobertura de Colombia hacia atrás pasa de 0,72 a 0,92 con la corrección calibrada en los otros cuatro países. La función es `intl_widen()`, en `code/70`. Desde el 29 de diciembre está aplicada en el script 65, en todos los años sin conteo de la unidad completa y no solo antes de la serie (script 123).

### 6.11 Los cambios de un año a otro (scripts 116 y 147)

Todo lo anterior mide el nivel. Aquí se compara el cambio de la proporción violenta entre dos años ocultos seguidos, observado y estimado, fuera de muestra.

**Tabla 6. Cambios de un año a otro.** P es la versión principal: A con todas las edades y S en 15–44.

| Prueba | País | Edades | Correl. P | Correl. ST | Direc. P | Direc. ST | Tamaño P | Error "sin cambio" | Error P | Cobert. P |
|---|---|---|---|---|---|---|---|---|---|---|
| intermedios | Colombia | todas | 0,83 | 0,70 | 91 | 87 | 0,76 | 10 | 5 | 0,95 |
| intermedios | Brasil | todas | 0,57 | 0,40 | 86 | 77 | 0,50 | 8 | 5 | 0,93 |
| intermedios | Brasil | 15–44 | 0,33 | 0,40 | 76 | 78 | 0,37 | 7 | 5 | 0,94 |
| intermedios | México | todas | 0,64 | 0,62 | 82 | 86 | 0,59 | 13 | 11 | 0,92 |
| intermedios | México | 15–44 | 0,49 | 0,60 | 81 | 87 | 0,46 | 12 | 11 | 0,92 |
| intermedios | Ecuador | todas | 0,09 | 0,27 | 74 | 80 | 0,41 | 20 | 18 | 0,90 |
| intermedios | Ecuador | 15–44 | 0,08 | 0,17 | 60 | 79 | 0,15 | 20 | 20 | 0,93 |
| intermedios | EE. UU. | todas | 0,32 | 0,26 | 81 | 82 | 0,32 | 9 | 8 | 0,95 |
| intermedios | EE. UU. | 15–44 | 0,17 | 0,27 | 68 | 83 | 0,15 | 8 | 8 | 0,95 |
| hacia atrás | Colombia | todas | 0,63 | 0,59 | 83 | 87 | 0,56 | 12 | 7 | 0,85 |
| hacia atrás | Brasil | todas | 0,35 | 0,19 | 72 | 72 | 0,38 | 11 | 10 | 0,80 |
| hacia atrás | Brasil | 15–44 | 0,11 | 0,15 | 62 | 65 | 0,25 | 9 | 9 | 0,84 |
| hacia atrás | México | todas | 0,33 | 0,27 | 77 | 73 | 0,49 | 10 | 9 | 0,97 |
| hacia atrás | México | 15–44 | 0,17 | 0,30 | 70 | 78 | 0,36 | 9 | 10 | 0,97 |
| hacia atrás | Ecuador | todas | 0,14 | 0,20 | 58 | 79 | 0,35 | 21 | 22 | 0,91 |
| hacia atrás | Ecuador | 15–44 | −0,01 | 0,08 | 52 | 62 | 0,17 | 21 | 22 | 0,93 |
| hacia atrás | EE. UU. | todas | 0,26 | 0,31 | 67 | 82 | 0,27 | 9 | 9 | 0,90 |
| hacia atrás | EE. UU. | 15–44 | 0,04 | 0,25 | 53 | 80 | 0,11 | 9 | 10 | 0,91 |

- *Correlación* entre el cambio observado y el estimado. Sin la razón de sexos (N) es de 0,34 o menos en años intermedios y casi cero hacia atrás.
- *Dirección:* % de cambios con el signo correcto. Solo cuenta los cambios mayores que el azar de los conteos. Acertar por azar sería 50 %.
- *Tamaño relativo:* variabilidad de los cambios estimados dividida por la de los observados. Menos de 1 quiere decir que el modelo los suaviza.
- *Error:* el de P y el de suponer que nada cambia; mediana, en puntos porcentuales de cambio anual.

**Lo que muestra:**
1. **En Colombia el modelo sigue los cambios.** Acierta la dirección el 91 % de las veces en años intermedios y el 83 % hacia atrás, con correlaciones de 0,83 y 0,63. Aun así los suaviza: su tamaño es el 76 % y el 56 % del real.
2. **En México y Brasil los sigue a medias** en años intermedios: con todas las edades la correlación es de 0,64 y 0,57 (con S era de 0,48 y 0,33).
3. **Hacia atrás, fuera de Colombia, los cambios anuales estimados informan poco:** la correlación no pasa de 0,35 y el error es casi el mismo que suponer que nada cambia. Ahí conviene interpretar solo el nivel de varios años.
4. **El total nacional también ayuda:** con ST la dirección se acierta entre el 62 % y el 87 % de las veces hacia atrás y en años intermedios.
5. **Los intervalos de los cambios ya están cerca de lo correcto** (0,80–0,97 hacia atrás, sin corrección). Lo que falla hacia atrás es una deriva lenta del nivel, no el ruido de cada año. Por eso la corrección crece con la distancia y se aplica solo al nivel.

El azar de los conteos baja las correlaciones, sobre todo en Ecuador, donde la mitad de las celdas tiene menos de 40 muertes violentas.

### 6.12 De dónde viene el sesgo hacia atrás, y qué lo reduce (script 146)

**La pregunta.** Hacia atrás el modelo sobrestima (sección 6.10). La explicación que daba este informe era que la razón de sexos no violenta cambia despacio en todo el país, y la mejora propuesta era darle una tendencia. Se puso a prueba, siempre fuera de muestra.

**El origen no es la razón nacional.** Si el modelo conoce la razón de sexos no violenta del país en los años ocultos (SN, script 116), el sesgo casi no cambia: en escala logarítmica, 0,25 y 0,25 en Colombia, 0,23 y 0,24 en Brasil, 0,33 y 0,31 en Ecuador. En cambio, si conociera la de **cada unidad**, el error bajaría a 8,9 % en Colombia, 12 % en Brasil y 9,1 % en México. El problema es lo que se aparta cada estado del país. Otra parte es que la violencia era menor en el pasado: sin ninguna pista, el modelo ya sobrestima en Colombia, Brasil y Ecuador, porque prolonga hacia atrás el nivel del primer año conocido.

**Versiones probadas**, para las muertes violentas de todas las edades:

| Versión | Qué hace |
|---|---|
| T, con tendencia | La razón no violenta de cada unidad tiene una velocidad que persiste de un año a otro |
| SL, nivel nacional | S ajustada al total nacional que el propio modelo estima, sin usar nada de los años ocultos |
| **A, por 15–44** | S con las muertes de 15–44 años, multiplicada por la razón entre violentas de todas las edades y de 15–44, tomada de los cinco años conocidos más cercanos |
| AN, por 15–44 sin razón de sexos | Como A, pero sin mirar la razón de sexos: separa cuánto aporta el solo cambio de edades |

**Tabla 7. Error mediano por unidad y año (%), todas las edades**

| Prueba | País | Sin pistas (N) | S | T | SL | **A** | AN |
|---|---|---|---|---|---|---|---|
| hacia atrás | Colombia | 36 | 21 | 26 | 18 | **12** | 24 |
| hacia atrás | Brasil | 23 | 33 | 32 | 25 | **15** | 19 |
| hacia atrás | México | 24 | 25 | 25 | 26 | 20 | **19** |
| hacia atrás | Ecuador | 29 | 39 | 39 | 38 | 36 | **29** |
| hacia atrás | EE. UU. | 18 | 17 | 17 | 17 | 16 | **14** |
| intermedios | Colombia | 18 | 9 | 9 | 8 | **8** | 12 |
| intermedios | Brasil | 10 | 9 | 9 | 9 | **7** | 8 |
| intermedios | México | 17 | 16 | 16 | 17 | **13** | 15 |
| intermedios | Ecuador | 21 | 22 | 23 | 21 | 21 | **18** |
| intermedios | EE. UU. | 8 | 8 | 8 | 8 | **7** | 8 |
| hacia adelante | Ecuador | 57 | 56 | 56 | 60 | 47 | **45** |

*Todas las versiones en las mismas celdas. En EE. UU. quedan fuera cuatro estados pequeños sin datos de 15–44, y por eso N y S difieren hasta 1 punto de la tabla 1.*

![Error hacia atrás según la versión](../figures/09_international/intl_backcast_bias.png)

**Diferencias hacia atrás, en puntos (intervalo del 95 %).** En negrita, las que se distinguen del azar:

| País | T − S | SL − S | A − S | A − AN |
|---|---|---|---|---|
| Colombia | **4,2** (0,3 a 12,4) | **−3,7** (−11,3 a −0,3) | **−9,6** (−18,6 a −6,0) | **−12,8** (−24,7 a −6,7) |
| Brasil | −1,0 (−2,4 a 2,4) | −7,7 (−15,6 a 0,7) | **−18,2** (−33,5 a −7,0) | **−4,2** (−8,5 a −0,1) |
| México | −0,2 (−0,8 a 0,9) | 0,5 (−4,0 a 3,8) | −5,4 (−13,7 a 2,0) | 0,7 (−3,2 a 6,3) |
| Ecuador | −0,1 (−1,9 a 1,4) | −0,7 (−7,3 a 5,6) | −2,9 (−14,8 a 6,3) | 7,5 (−0,7 a 14,9) |
| EE. UU. | −0,0 (−0,4 a 0,8) | −0,8 (−1,6 a 0,3) | −1,2 (−3,5 a 2,8) | **1,7** (0,3 a 4,8) |
| Promedio | 0,6 (−0,1 a 2,6) | **−2,5** (−5,0 a −0,2) | **−7,5** (−11,9 a −4,2) | −1,4 (−4,6 a 1,1) |

**Cómo se lee:**
1. **La tendencia no sirve.** No baja el error en ningún país y lo sube en Colombia. En EE. UU. describe mejor los años conocidos, pero tampoco predice mejor los ocultos.
2. **Estimar con 15–44 baja el error en las once pruebas de la tabla.** Con otros cortes hacia atrás, de 10 a 35 años, el promedio también baja: 9,9 puntos (5,4 a 14,9).
3. **También baja la sobrestimación** (media geométrica): de 29 % a 12 % en Colombia, de 26 % a 15 % en Brasil y de 39 % a 10 % en Ecuador. No en todas partes: México pasa de 0 a −7 %, y EE. UU. de −6 % a +13 %.
4. **La razón de sexos solo aporta donde la violencia pesa.** En Colombia y Brasil, A gana a AN. En los otros tres países hacia atrás, casi toda la mejora viene de saber cuántas muertes hay a los 15–44 años, no de la razón entre hombres y mujeres.

**Límites.** A necesita muertes por sexo y edad en los años que se estiman. Se eligió entre varias versiones con los mismos países en que se evalúa, así que su ventaja puede ser algo menor en otro país. Sus intervalos están en la sección 6.10, y desde el 1 de enero es la versión principal de las tablas 1 a 3 y 6 para todas las edades.

**Para Colombia no hay que cambiar nada.** El modelo principal (script 65) ya usa la razón de sexos de 15–44 donde hay edad. Esta prueba respalda esa decisión.

### 6.13 Los tres métodos con las edades 15–44 (script 148)

**La pregunta.** En la tabla 1 solo el modelo de estados ocultos usa la edad. ¿Cuánto de su ventaja viene del modelo y cuánto de ese dato? Para saberlo, la regresión y el directo se hicieron también con las muertes de 15–44 años, y se pasaron a todas las edades con la misma razón que A. Mismas celdas, todo fuera de muestra.

- **DA y DNA:** los directos D y DN con 15–44.
- **B1A:** la regresión con 15–44. El total nacional que conoce sigue siendo el de todas las edades; el de 15–44 se deduce con la razón nacional de los años conocidos.
- **ANT:** AT sin mirar la razón de sexos. Solo usa las muertes de 15–44 y el total nacional.

**Tabla 8. Error por unidad y año (%), todas las edades**

| Prueba | País | D | DA | DN | DNA | **A** | B1 | B1A | **AT** | ANT |
|---|---|---|---|---|---|---|---|---|---|---|
| intermedios | Colombia | 12 | 10 | 11 | 9 | 8 | 7 | 6 | 7 | 9 |
| intermedios | Brasil | 25 | 17 | 21 | 15 | 7 | 17 | 12 | 7 | 8 |
| intermedios | México | 49 | 33 | 43 | 32 | 13 | 19 | 16 | 11 | 12 |
| intermedios | Ecuador | 80 | 60 | 78 | 63 | 21 | 16 | 17 | 18 | 16 |
| intermedios | EE. UU. | 99 | 93 | 98 | 83 | 8 | 11 | 11 | 7 | 7 |
| hacia atrás | Colombia | 22 | 31 | 19 | 11 | 12 | 14 | 11 | 11 | 13 |
| hacia atrás | Brasil | 61 | 56 | 43 | 33 | 15 | 26 | 18 | 16 | 16 |
| hacia atrás | México | 59 | 45 | 49 | 56 | 20 | 25 | 22 | 21 | 13 |
| hacia atrás | Ecuador | 95 | 92 | 96 | 78 | 36 | 21 | 26 | 34 | 23 |
| hacia atrás | EE. UU. | 1.249 | 99 | 122 | 99 | 17 | 16 | 15 | 13 | 11 |
| hacia adelante | Ecuador | 91 | 73 | 97 | 93 | 47 | 44 | 33 | 41 | 52 |

**Tabla 9. Diferencias, en puntos (intervalo del 95 %).** En negrita, las que se distinguen del azar.

| Prueba | País | DNA − DN | DNA − A | B1A − B1 | B1A − AT | AT − ANT |
|---|---|---|---|---|---|---|
| intermedios | Colombia | −2,3 (−4,5 a 0,2) | **1,0** (0,3 a 3,1) | **−1,4** (−2,7 a −0,6) | −1,0 (−2,3 a 0,4) | −1,6 (−4,0 a 0,8) |
| intermedios | Brasil | **−6,2** (−9,5 a −3,8) | **8,0** (5,9 a 11,3) | **−5,1** (−8,2 a −2,2) | **4,8** (3,2 a 7,2) | −0,8 (−1,8 a 0,0) |
| intermedios | México | **−11,1** (−16,9 a −4,1) | **18,5** (14,4 a 28,0) | −2,7 (−4,8 a 0,0) | **4,7** (2,3 a 7,7) | −0,5 (−2,3 a 1,3) |
| intermedios | Ecuador | **−15,1** (−27,2 a −2,7) | **41,4** (26,6 a 56,2) | 1,3 (−1,6 a 4,1) | −1,1 (−5,1 a 3,9) | 2,2 (−2,3 a 5,8) |
| intermedios | EE. UU. | **−14,3** (−24,2 a −4,9) | **75,7** (62,9 a 84,9) | −0,8 (−2,3 a 1,0) | **3,9** (2,8 a 5,7) | −0,1 (−0,4 a 0,2) |
| intermedios | Promedio de países | **−9,8** (−13,0 a −6,1) | **28,9** (25,4 a 33,0) | **−1,7** (−2,8 a −0,8) | **2,3** (1,3 a 3,7) | −0,2 (−1,3 a 0,8) |
| hacia atrás | Colombia | **−7,7** (−14,0 a −3,1) | −0,4 (−4,8 a 4,4) | **−3,5** (−9,3 a −0,1) | −0,5 (−2,9 a 2,4) | −1,3 (−5,4 a 1,7) |
| hacia atrás | Brasil | −10,2 (−21,2 a 0,3) | **18,3** (9,9 a 28,5) | **−7,6** (−15,8 a −0,8) | 2,5 (−1,0 a 6,4) | 0,3 (−6,1 a 3,5) |
| hacia atrás | México | 6,4 (−6,8 a 16,9) | **36,1** (23,4 a 48,0) | −3,3 (−9,9 a 0,0) | 0,6 (−7,5 a 6,8) | **8,3** (3,7 a 15,2) |
| hacia atrás | Ecuador | **−18,1** (−30,7 a −4,9) | **41,6** (28,6 a 55,0) | **5,4** (1,4 a 8,7) | **−7,8** (−12,8 a −1,8) | **11,4** (4,9 a 16,1) |
| hacia atrás | EE. UU. | **−23,5** (−100,1 a −0,4) | **82,2** (77,7 a 84,5) | −0,6 (−3,8 a 2,9) | 2,1 (−2,3 a 5,4) | **2,3** (0,5 a 5,8) |
| hacia atrás | Promedio de países | **−10,6** (−27,0 a −3,0) | **35,6** (31,1 a 39,5) | **−1,9** (−4,6 a −0,1) | −0,6 (−2,8 a 1,6) | **4,2** (1,7 a 6,0) |
| hacia adelante | Ecuador | **−4,4** (−32,4 a −1,5) | **45,2** (9,7 a 58,0) | −11,7 (−21,8 a 0,4) | −8,8 (−30,5 a 10,2) | −10,7 (−17,7 a 1,1) |

![Qué gana cada método al usar las edades 15–44](../figures/09_international/intl_methods_15_44.png)

**Cómo se lee:**
1. **Parte de la ventaja sobre la regresión venía de la edad.** En años intermedios la diferencia media baja de 4,0 a 2,3 puntos. AT sigue ganando en Brasil, México y EE. UU. Hacia atrás desaparece: en promedio empatan, y la regresión solo gana con claridad en Ecuador.
2. **El directo también mejora, pero fuera de Colombia sigue lejos.** En años intermedios baja unos 10 puntos en promedio y aún queda 29 puntos por encima de A.
3. **En Colombia, el directo con tendencia es casi tan bueno como el modelo.** Da 9 % frente a 8 % en años intermedios y 11 % frente a 12 % hacia atrás. En totales de varios años, 6 % frente a 5 % y 4 % frente a 8 %. De las cuatro diferencias solo se distingue del azar la primera.
4. **Sin tendencia, la edad no ayuda al directo hacia atrás en Colombia:** el error sube de 22 % a 31 %, aunque la diferencia no se distingue del azar. La razón de sexos de las muertes no violentas a los 15–44 años cambió, y suponerla fija falla.
5. **Con la edad y el total nacional, la razón de sexos casi no añade nada.** AT y ANT empatan en años intermedios en todos los países. Hacia atrás, mirarla empeora el resultado en México, Ecuador y EE. UU. Sin el total nacional sí aporta en Colombia y Brasil (sección 6.12).

**Qué método usar, según los datos:**

| Qué se conoce en los años por estimar | Método |
|---|---|
| Muertes por sexo y edad, mucha violencia (como Colombia) | A. El directo con tendencia da casi lo mismo |
| Muertes por sexo y edad, violencia media (como Brasil) | A |
| Lo mismo, y el total nacional de violentas | AT o la regresión, las dos con 15–44 |
| Poca violencia (menos del 5 % de las muertes) | El directo no sirve; los demás se equivocan entre un 11 % y un 36 % hacia atrás |

La tabla resume estas pruebas, en los mismos cinco países. No es una regla probada en otros.

### 6.14 Violencia y una epidemia a la vez: Colombia 2020–2021 (script 151)

**La pregunta.** El COVID mató más hombres que mujeres. En Colombia, la razón de sexos de las muertes no violentas subió de 1,12 en 2019 a 1,24 en 2020, casi sin cambio en la violencia. Un método que lee violencia en esa razón puede confundir las dos cosas. ¿Cuánto se equivoca, y qué lo evita?

**La prueba.** Se ocultan las muertes violentas de 2020 y 2021 en los 15 departamentos y se estiman fuera de muestra, en dos situaciones: con 2022 y 2023 conocidos, y sin nada conocido después de 2019. Para comparar, se hace lo mismo con siete pares de años corrientes entre 2004 y 2017. Hay una versión nueva, **Y**: igual que A, pero con las muertes de 15–29 años. En esas edades el COVID fue el 4–6 % de las muertes; a los 15–44, el 9–17 %, y en todas las edades, el 17–25 %.

**Tabla 10. Error en Colombia 2020–2021 y en años corrientes (%)**

| Método | 2020–21, con años posteriores | Años corrientes | Total del país | 2020–21, sin nada después | Años corrientes | Total del país |
|---|---|---|---|---|---|---|
| Sin pistas (N) | 27 | 6 | +27 | 29 | 11 | +32 |
| Directo, todas las edades (D) | 102 | 13 | +119 | 95 | 12 | +121 |
| Modelo, todas las edades (S) | 33 | 5 | +40 | 39 | 8 | +49 |
| Modelo, 15–44 años (A) | 10 | 3 | +11 | 12 | 4 | +13 |
| **Modelo, 15–29 años (Y)** | **5** | 4 | **+3** | **4** | 5 | **+1** |
| *Con el total nacional:* S (ST) | 11 | 5 | | 11 | 6 | |
| A (AT) | 5 | 3 | | 6 | 5 | |
| Y (YT) | 3 | 4 | | 4 | 5 | |
| Regresión (B1) | 16 | 11 | | 17 | 12 | |

*Error: mediana por departamento y año. Años corrientes: mediana de los siete pares. Total del país: diferencia entre lo estimado y lo registrado en 2020–21, sumados los dos años.*

![Error en el total del país, 2020–2021 y años corrientes](../figures/09_international/covid_colombia_errors.png)

**Lo que muestra:**
1. **Con todas las edades, el COVID se confunde con violencia.** El directo estima más del doble de las muertes violentas registradas, y el modelo un 40–49 % de más. Usar la razón de sexos es ahí peor que no usarla.
2. **Estimar con 15–44 años quita la mayor parte del error, pero no todo.** Sobran un 5–7 % de muertes violentas en 2020 y un 16–19 % en 2021, cuando el COVID mató más gente joven. El intervalo del 90 % contiene el valor registrado el 80 % de las veces.
3. **Con 15–29 años el error vuelve al de un año corriente,** y el intervalo contiene el valor registrado en todos los casos. La mejora frente a A se distingue del azar: −5,7 puntos (−9,1 a −2,2) con años posteriores y −7,6 (−13,1 a −3,9) sin ellos. En años corrientes cuesta 1 punto o menos.
4. **La causa es el COVID.** Si se quitan las muertes codificadas como COVID, el error baja de 33 % a 6 % en S y de 10 % a 2 % en A.
5. **Sin pistas también falla,** por otra razón: aplica la proporción violenta de los años vecinos a un total de muertes inflado por la epidemia.

**En México y Ecuador pasa lo mismo.** En 2020–21, con años posteriores conocidos, el error es:

| País | N | D | S | **A** | AT |
|---|---|---|---|---|---|
| México | 36 | 174 | 41 | **11** | 15 |
| Ecuador | 76 | 573 | 83 | **40** | 26 |

No se probó Y en ellos, porque sus tablas no separan las edades 15–29.

**Límites.** La versión Y se eligió sabiendo a qué edades mata el COVID. Sirve si la epidemia afecta poco a los jóvenes. **No serviría con la gripe de 1918 ni con la tuberculosis,** que mataban a adultos jóvenes. Solo se probó con dos años ocultos, no en huecos largos ni hacia atrás. En una epidemia hay que mirar primero qué edades golpea, y estimar con las que menos.

## 7. Qué implica

### Para el modelo de Colombia

1. **El uso histórico de Colombia está en la zona donde el método funciona:** la violencia pesa 12–15 % de las muertes, y en la prueba hacia atrás el error baja de 36 % a 12 % si hay muertes por edad, y a 21 % si solo las hay por sexo.
2. **Antes de 1966 la violencia pesa menos, el 2–3 % de las muertes.** Ahí el método se parece a México o Brasil con todas las edades: la razón de sexos aporta poco, y el modelo depende de los anuarios. Coincide con la validación por departamento en Colombia: en 1946–65 el error es casi igual con y sin la razón de sexos.
3. **Los intervalos de la reconstrucción eran demasiado estrechos,** y desde el 29 de diciembre están ampliados con `intl_widen()` (sección 6.10). En los bloques ocultos del modelo de Colombia la corrección también hace falta entre años conocidos, al contrario que en los países: en 1979–84 la cobertura pasa de 80 % a 93 %. En 1946–53 sigue en 73 %.
4. **El total nacional ayuda,** como la OMS en 1966–77. En Colombia, sin edad, el error baja de 9 % a 7 % en años intermedios y de 21 % a 18 % hacia atrás, aunque esta segunda mejora no se distingue del azar. Estimando con 15–44 el total ya casi no cambia el error (de 12 % a 11 % hacia atrás). Donde existe, conviene usarlo.
5. **Hacia atrás el modelo sobrestima** cuando no conoce el total nacional: un 29 % en Colombia en 1979–93 con todas las edades, y un 12 % si se estima con 15–44 (sección 6.12). Conviene decirlo junto a cualquier cifra de años sin ese total.
6. **En años de epidemia, la razón de sexos de todas las edades no es una pista fiable de violencia.** Hay que estimar con las edades que la epidemia golpea menos (sección 6.14).

### Para España

En 1936–39 las muertes violentas estimadas son el 10,5 % de las muertes del país (20–27 % en las provincias del frente, 9 % en la mediana), y el estimador se usa sobre totales de cuatro años en provincias con unas 7.400 muertes al año. Son condiciones parecidas a las de Colombia, donde el estimador directo no se distingue del modelo de estados ocultos en totales de varios años (tabla 3) y en el año más dinámico casi tan bueno como el mejor (sección 6.5). En Colombia, el directo hecho con las edades 15–44 solo es bueno si se deja cambiar la razón de sexos no violenta: supuesta fija durante 15 años, el error llega al 31 % por año y al 25 % en el total del bloque (sección 6.13). Ese supuesto se revisó en España (script 149): el cálculo por edad más simple baja un 11 % en 1940–42, pero las cifras finales casi no cambian, porque la mayor parte de la violencia está registrada y el resto se mide con una referencia de después de la guerra. Las provincias con poca violencia son las menos confiables; para ellas se usó también el modelo de estados ocultos, que en España da 192.900 muertes violentas en 1936–39 frente a 193.500 del directo. Los detalles están en el [informe de España](reporte_prueba_ciega_estimador_espana.html).

## 8. Qué falta

### Para el método

1. **Probar si la razón de sexos hace falta cuando se conocen la edad y el total nacional.** En estos cinco países casi no añade nada, y hacia atrás puede empeorar el resultado (sección 6.13).
2. **Los saltos sin precedente** (Ecuador 2021–24) siguen sin resolverse: ni la estimación ni el intervalo los alcanzan.

Hecho: la versión logit de Colombia (25 de noviembre), y la calibración de los intervalos, la prueba fuera de muestra, el cierre de la filtración de ρ_t y la evaluación de los cambios (28 de diciembre); los tres métodos y el bloque común fuera de muestra, con la incertidumbre de las diferencias, y los intervalos corregidos en el modelo de Colombia (29 de diciembre); y las tablas principales con la versión por 15–44 y sus intervalos, y los tres métodos con esas edades (1 de enero).

### Para convertir este informe en artículo

1. **Comparar con los métodos publicados más cercanos** en los mismos bloques, y hacer una búsqueda bibliográfica sistemática.
2. ~~Rehacer fuera de muestra las secciones 6.2, 6.3 y 6.5 y sus figuras~~: hecho el 1 de enero (script 150), con la versión por 15–44. Solo la versión logit (sección 6.8) conserva los parámetros de todos los datos.
3. **Decidir el alcance:** la calibración se apoya en cinco países. Un sexto con buenas estadísticas permitiría una prueba realmente nueva.
4. ~~Probar un año con violencia y COVID a la vez (Colombia 2020–21)~~: hecho el 1 de enero (script 151, sección 6.14).
5. **Redacción:** reducir a 4 o 5 figuras y tablas, describir las fuentes y publicar datos y código en un paquete reproducible.

## Anexo: dónde está cada cosa

| Qué | Dónde |
|---|---|
| Núcleo del modelo y la regresión simple | `code/70_intl_model_functions.R` |
| Paneles por país | `code/71` (Brasil), `73` (México), `74` + `76` (EE. UU.), `77` (Ecuador) |
| Validación por bloques | `code/72_intl_validation.R` → `output/tables/intl_validation_scores.csv`, `_scores_units.csv`, `_predictions.csv`, `_parameters.csv` |
| Brasil, cuatro estados | `code/75_intl_brazil_top4_figure.R` |
| Versión logit | `code/78_intl_compositional_test.R` → `output/tables/intl_compositional_scores.csv` |
| **Los tres métodos y el bloque común, fuera de muestra** | `code/125_intl_three_methods_out_of_sample.R` → `output/tables/intl_three_methods_oos_scores.csv`, `_differences.csv`, `_vs_published.csv`, `_predictions.csv`; `intl_holdout_2015_oos_scores.csv` |
| Los tres métodos, versión anterior | `code/86_intl_three_methods.R` → `output/tables/intl_three_methods_scores.csv`, `_scores_unit_totals.csv` |
| Bloque común 2011–18, versión anterior | `code/88_intl_holdout_2015.R` → `output/tables/intl_holdout_2015_scores.csv` |
| Prueba fuera de muestra, cambios anuales y año más dinámico | `code/116_intl_out_of_sample.R` → `output/tables/intl_out_of_sample_scores.csv`, `_changes.csv`, `_dynamic_years.csv`, `_parameters.csv`, `_predictions.csv` |
| Intervalos corregidos | `code/117_intl_interval_calibration.R` → `output/tables/intl_interval_calibration_coverage.csv`, `_distance.csv`, `_forms.csv`, `_parameters.csv`; función `intl_widen()` en `code/70` |
| **Origen del sesgo hacia atrás y versión por 15–44** | `code/146_intl_backcast_bias.R` → `output/tables/intl_backcast_bias_scores.csv`, `_differences.csv`, `_trend.csv`, `_predictions.csv` |
| **Versión por 15–44 en las tablas principales** | `code/147_intl_from_ages_15_44.R` → `output/tables/intl_ages_15_44_scores.csv`, `_differences.csv`, `_coverage.csv`, `_distance.csv`, `_parameters.csv`, `_changes.csv`, `_dynamic_years.csv`, `_predictions.csv` |
| **Los tres métodos con 15–44** | `code/148_intl_methods_ages_15_44.R` → `output/tables/intl_methods_15_44_scores.csv`, `_differences.csv`, `_predictions.csv` |
| **Por unidad, por bloque, año de mayor cambio y figuras, fuera de muestra** | `code/150_intl_report_sections_15_44.R` → `output/tables/intl_oos_scores_units.csv`, `intl_oos_scores_blocks.csv`, `intl_dynamic_years_oos_scores.csv`, `_predictions.csv` |
| **Violencia y COVID a la vez** | `code/151_colombia_covid.R` → `output/tables/covid_colombia_scores.csv`, `_differences.csv`, `_sex_ratio.csv`, `_predictions.csv` |
| Mapas | `code/89_intl_maps.R` → `figures/09_international/maps/` |
| Año más dinámico, versión anterior | `code/90_intl_dynamic_years.R` → `output/tables/intl_dynamic_years_scores.csv` |
| Figuras | `figures/09_international/` |

## Anexo: las tablas anteriores al 29 de diciembre

Usaban los parámetros y ρ_t calculados con todos los años, también los ocultos (scripts 72, 86 y 88). Se conservan para comparar. Las cifras que más cambian son las de Ecuador hacia adelante: con el total nacional, el error de ST pasa de 33 % a 63 % con todas las edades y de 23 % a 40 % en 15–44. Además, el directo con tendencia (DN) usaba el total nacional aunque figuraba entre los métodos que no lo usan.

**Tabla A1. Error por unidad y año (%), versión anterior**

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

**Tabla A2. Error sobre el total del bloque por unidad (%), versión anterior**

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

![Los tres métodos en los mismos años ocultos, versión anterior](../figures/09_international/intl_three_methods.png)

**Tabla A3. Bloque común 2011–2018, error por unidad y año (%), versión anterior**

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
