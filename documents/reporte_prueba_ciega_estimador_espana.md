# España 1936–1946: muertes violentas y no violentas estimadas con la razón de sexos, y prueba ciega del método

*25 de noviembre de 2026 · scripts `code/80` a `87`, `91`, `93`, `95`, `96` y `97` (`intl_*`)*

## Resumen

- Con solo las muertes registradas por provincia, sexo y año (INE, 1926–1946), el exceso de muertes de 1936–1942 suma **unas 590.000**. De ellas, **unas 290.000 son violentas** (exceso de muertes de hombres) y **unas 300.000 no violentas** (hambre, enfermedad, refugiados).
- Las cifras coinciden con la literatura: el exceso total con Salas, Díez Nicolás y Ortega y Silvestre, y la violencia registrada por provincia con Salas (correlación 0,93–0,94).
- Las causas de muerte registradas por el INE en 1936–42 confirman el supuesto clave: los hombres son el 93–97 % de las víctimas, frente a π = 0,95. En 1936–39 la estimación supera a la violencia registrada como tal en un 22 % y coincide con ella provincia por provincia (correlación 0,94). En 1940–42 solo entre un tercio y dos tercios del exceso de hombres figura como violento.
- Los bombardeos matan a hombres y mujeres por igual, y con π = 0,95 el método cuenta solo una quinta parte de cada víctima. Si se toman de las causas registradas las mujeres muertas violentamente, en vez de suponer π, el total nacional de 1936–39 casi no cambia (+1,7 %). Barcelona sube un 9 %, Oviedo un 15 % y Madrid un 5 %.
- El modelo de estados ocultos de Colombia, aplicado a España con las causas registradas como piso (1933–46), da casi lo mismo para 1936–39: 192.900 muertes violentas. Estima que el registro contiene el 82 % de la violencia en 1936–39, el 64 % en 1940 y cerca de la mitad en 1941–46, y elimina las estimaciones negativas de las provincias con poca violencia.
- Las causas de muerte por sexo de 1933–35 y 1939–43 muestran dónde se registró el exceso de hombres. En 1939–40, el 80–87 % está en causas violentas o mal definidas. En 1941, solo el 37 %: el resto está en el corazón, el aparato circulatorio y otras enfermedades del hambre. De 1940–42 salen ~56.000 hombres de más en causas violentas o mal definidas, lo que coincide con el extremo bajo de la prueba por edad (~60.000).
- La tabla nacional por causa, sexo y edad separa el hambre de la violencia oculta. En 1941 el exceso de hombres en enfermedades crece con la edad y las mujeres mayores también mueren de más en las mismas causas: es la forma del hambre, no la de las ejecuciones, que caen en hombres de 25–34. Comparando el exceso de hombres y de mujeres de 15–59, la violencia de 1940–42 queda en **~61.000** (rango 60.000–76.000): 52.000 registradas en causas violentas y ~9.000 ocultas en enfermedades. El hambre y otras causas suman ~44.000. En el suroeste (Cádiz, Sevilla, Málaga, Badajoz, Huelva, Córdoba) la violencia es solo el 44 % del exceso de hombres, frente al 69 % en el resto.
- En una prueba ciega en cinco países con causa de muerte conocida, el método acierta cuando la violencia sube de golpe a pocos años de la base. Falla cuando la mortalidad no violenta cambia su composición por sexo, como con el COVID o con el envejecimiento a lo largo de muchos años. Por eso 1936–39 es más confiable que 1940–42.
- Donde casi no hay violencia, las crisis de mortalidad no suben la razón de sexos: la bajan (script 95). En Galicia y Canarias el hambre de 1941 no la movió, y corregir por la crisis no baja la violencia estimada de 1940–42. El exceso de hombres de 1941 se concentra en el sur y el oeste (Huelva, Badajoz, Cádiz, Sevilla). Eso apunta a una causa regional, como la represión o el hambre de los jornaleros, y no a un efecto general del hambre.

## 1. España: datos y método

- **Datos:** defunciones registradas por provincia y sexo, 1926–1946. Las transcribí de los anuarios del INE con dos verificaciones: hombres + mujeres = total, y suma de provincias = total impreso. Son defunciones por año de registro.
- **Muertes esperadas:** el nivel de 1926–35 de cada provincia proyectado con la tendencia nacional (−1,16 % anual). El exceso es registradas − esperadas.
- **Muertes violentas (H):** con ρ, la razón de sexos de 1926–35 de cada provincia, y π = 0,95, la proporción de hombres entre las víctimas:
  - H = (hombres − ρ·mujeres) / (π − ρ(1−π))
  - Los hombres que mueren por encima de lo que "corresponde" según las mujeres se atribuyen a la violencia.
- **Exceso no violento:** lo que queda, exceso − H. H no depende de las muertes esperadas; la parte no violenta sí.

## 2. Estimaciones

| Período | Exceso total | Violentas (H), π = 0,95 | Rango de H | H con π = 0,90 | No violentas |
|---|---|---|---|---|---|
| 1936–39 | 360.000 | 193.000 | 147.000–238.000 | 219.000 | 166.000 (151.000*) |
| 1940–42 | 228.000 | 95.000 | 61.000–127.000 | 107.000 | 133.000 (116.000*) |
| 1943–46 | 6.000 | 40.000 | 3.000–76.000 | 45.000 | −35.000 |

*Con la tendencia propia de cada provincia en lugar de la nacional.

- El rango de esta tabla refleja solo cuánto varía la razón de sexos entre años de paz, y es demasiado amplio, porque suma las provincias como si sus errores fueran el mismo. La incertidumbre combinada está en el siguiente apartado.

**Incertidumbre combinada (script 84).** Simulé 2.000 veces el cálculo completo, combinando todas las fuentes de error que se pueden medir:
- el error de la razón de sexos de preguerra de cada provincia;
- su variación de un año a otro, con choques comunes a todas las provincias y choques propios de cada una;
- una posible deriva de esa razón, entre cero y la tendencia de preguerra (−0,1 % anual);
- π entre 0,92 y 0,98, el rango de las causas registradas;
- las muertes esperadas: tendencia nacional o propia de cada provincia, error de los coeficientes y ruido anual.

| Período | Violentas (H) | Exceso total | No violentas |
|---|---|---|---|
| 1936–39 | 196.000 (183.000–210.000) | 350.000 (325.000–375.000) | 154.000 (124.000–181.000) |
| 1940–42 | 98.000 (90.000–107.000) | 217.000 (191.000–242.000) | 119.000 (90.000–145.000) |
| 1943–46 | 45.000 (38.000–53.000) | −12.000 (−54.000 a +24.000) | −57.000 (−100.000 a −20.000) |

*Mediana e intervalo del 90 %.*

- **El error estadístico de H es chico:** ±7 % a nivel nacional y ±7–11 % en las provincias con más violencia (por ejemplo, Madrid 23.200, entre 21.500 y 25.000). El exceso total y la parte no violenta son más inciertos (±7–20 %), porque dependen de la tendencia esperada.
- **Lo que pesa más es lo que la simulación no puede incluir:** errores de estructura como el hambre que mata más hombres, la movilización o las muertes nunca registradas. La prueba ciega (sección 5) da su orden de magnitud, alrededor de ±25 %, y las causas registradas (sección 4) dan el piso de 1940–42.

![Incertidumbre por año](../figures/09_international/spain_uncertainty.png)
- **La línea base pasa la prueba:** estimada solo con años de paz, deja el exceso de 1943–46 prácticamente en cero sin forzarlo.

**Por provincia:**
- **1936–39:**
  - Mayormente violento: Oviedo, Zaragoza, Vizcaya, Málaga y Badajoz (70–92 % del exceso).
  - Mayormente no violento: Jaén, Almería, Murcia y Alicante (10–26 % violento). Coincide con la retaguardia republicana, los refugiados y la escasez.
- **1940–42:** el mayor exceso está en Badajoz, Sevilla, Madrid, Córdoba y Jaén. Es mayormente no violento, salvo en Madrid y Barcelona.

![División del exceso](../figures/09_international/spain_excess_split.png)

## 3. Comparación con otras estimaciones

| Medida | Otra estimación | Método de esa estimación | Nuestra cifra |
|---|---|---|---|
| Exceso total 1936–39 | Ortega y Silvestre (2005): ~346.000; Salas (1977): 343.500; Díez Nicolás (1985): 345.000 | Ortega y Silvestre: tendencia 1926–35 por provincia y sexo; Salas: muertes registradas frente a un nivel de preguerra; Díez Nicolás: citado por Ortega y Silvestre | 360.000 |
| Exceso total 1936–42 | Ortega y Silvestre: ~540.000; Salas: 567.000; Díez Nicolás: 559.000 | ídem | 588.000 |
| Violencia registrada por provincia, 1936–39 | Salas: muertes en operaciones militares + ejecuciones en zona nacional, 194.700 | causa de muerte registrada, con las inscripciones tardías reasignadas a la guerra | 193.500; correlación entre provincias 0,93 (0,94 sumando hasta 1946) |
| Violencia registrada total | Salas: 296.944 (incluye 72.344 ejecuciones en zona republicana, maquis y 25.500 extranjeros) | ídem | 288.500 (registradas hasta 1942); 328.700 (hasta 1946) |
| Represión documentada | Espinosa (2008), 20 provincias con estudio completo; Espinosa y Ledesma (2012): 130.199 franquista + 49.272 republicana | víctimas con nombre, desde archivos | correlación entre provincias 0,81 (H es más amplia: incluye el frente) |
| No violentas 1936–42 | Implícito en Salas: 567.000 − ~271.000 violentas de españoles ≈ 296.000 | resta | 299.000 |
| Hambre 1939–42 | Del Arco Blanco: ~200.000 | citado en entrevista; método no revisado | 133.000 en 1940–42, más parte de 58.000 en 1939 |
| Exceso de hombres y mujeres por año | Ortega y Silvestre, pasado por nuestra fórmula | — | coincide año a año (mismos datos del INE, no es una prueba independiente) |

En las provincias donde quedamos por encima de Salas (Albacete, Cáceres, Cuenca, Lugo, Jaén), probablemente pesan las ejecuciones de la zona republicana, cuya tabla provincial de Salas no se consiguió, y el año de registro.

![Comparación con Salas y Ortega y Silvestre](../figures/09_international/spain_literature_comparison.png)

## 4. Contraste con las causas de muerte registradas, 1936–1942

Transcribí del INE, por provincia y sexo, las causas violentas registradas en cada año, con la verificación de que las provincias suman el total impreso de cada columna (120 columnas, todas cuadran):

- **1936–40, lista detallada:** homicidio (por arma de fuego, por arma blanca y otros), heridas de guerra, ejecución de civiles por los ejércitos beligerantes y ejecución judicial. También muerte violenta de naturaleza desconocida, muerte repentina y causas mal definidas.
- **1941–42, lista abreviada:** homicidios, y "otras muertes violentas o accidentales", un rubro que mezcla la violencia con los accidentes comunes.

| Año | H (exceso de hombres) | Violencia registrada | Homicidio | Guerra | Ejecuciones | Hombres entre las víctimas (π) |
|---|---|---|---|---|---|---|
| 1936 | 45.600 | 39.600 | 14.500 | 12.600 | 12.500 | 0,93 |
| 1937 | 53.600 | 44.400 | 5.300 | 30.200 | 9.000 | 0,94 |
| 1938 | 45.900 | 38.300 | 4.000 | 28.300 | 6.100 | 0,94 |
| 1939 | 48.400 | 36.300 | 15.300 | 10.300 | 10.800 | 0,97 |
| 1940 | 34.600 | 23.200 | 6.700 | 7.700 | 8.800 | 0,97 |
| 1941 | 46.600 | 2.700 homicidio + hasta 21.900 "otras violentas o accidentales" | | | | 0,94 |
| 1942 | 13.800 | 2.100 homicidio + hasta 14.300 "otras violentas o accidentales" | | | | 0,95 |

![Causas registradas y exceso de hombres](../figures/09_international/spain_causes_check.png)

**Lo que muestra:**

1. **π = 0,95 queda validado.** Entre las muertes violentas registradas, los hombres son el 93–97 %. Usar el π registrado de cada año en vez de 0,95 cambia H entre −5 % y +5 %.
2. **1936–39 es sólido:**
   - Se registraron como violentas 158.700 muertes: 81.300 de guerra, 39.000 homicidios y 38.400 ejecuciones. H da 193.500, un 22 % más.
   - Por provincia, las dos series coinciden: correlación 0,94.
   - La diferencia, ~35.000, es lo esperable por muertes violentas que nunca se registraron como tales. Además, las "muertes violentas de naturaleza desconocida" suman 7.900 en esos años. H es coherente con la violencia registrada y algo mayor, como debe ser.
3. **1940–42 queda acotado, pero no resuelto:**
   - La violencia registrada como tal está entre ~28.000 (solo homicidios en 1941–42) y ~64.000 (si se cuenta todo el rubro "otras violentas o accidentales"). H da 95.000.
   - Es decir, entre 31.000 y 67.000 muertes de hombres de más en 1940–42 no figuran como violentas. Pueden ser dos cosas que estos datos no permiten separar:
     - el hambre y el tifus matando más hombres, que sería un artefacto del método;
     - la represión registrada bajo otras causas, como las muertes en prisión por hambre o enfermedad.
   - Las causas mal definidas subieron en 1941 en ambos sexos por igual (hombres 7.300 → 10.600, mujeres 5.100 → 7.000), así que no muestran una violencia masculina escondida en ese rubro.

### Bombardeos y mujeres víctimas (script 85)

**El problema.** π = 0,95 supone que en todas las provincias el 95 % de las víctimas son hombres. Un bombardeo mata a hombres y mujeres casi por igual, así que eleva poco el exceso de hombres. Con π = 0,95, H cuenta en promedio **0,19 de cada muerto por bombardeo**. El resto queda en el exceso "no violento".

**Lo que muestra el registro.** No hay una rúbrica de bombardeo, pero las víctimas parecen estar en "ejecución en la población civil por los ejércitos beligerantes" y en "heridas de guerra":
- En Barcelona 1938, el año de los bombardeos de marzo, esa rúbrica registra 1.301 hombres y **848 mujeres (39 %)**.
- En Oviedo, por el asedio, las mujeres son el 13 % de las víctimas registradas en 1936–39. En Barcelona, el 12 %. En Lérida o Vizcaya, menos del 2 %.

**La corrección.** En vez de suponer π, tomo del registro las mujeres muertas violentamente (Vf) en cada provincia y año:
- Como las muertes de hombres son ρ·(mujeres que habrían muerto igual) + hombres víctimas, se despeja H = (hombres − ρ·mujeres) + (1 + ρ)·Vf. No necesita π.
- Para no perder a mujeres víctimas registradas bajo otra causa, Vf es al menos el 3 % de las víctimas, el mínimo que se observa en el registro.
- Uso también las cifras publicadas de muertos por bombardeo por provincia (Solé i Sabaté y Villarroya y otros, `data_input/reference/spain_bombing_deaths_province.csv`). Suman unas 9.300, frente a los ~10.000 que da la literatura para toda España. Si las mujeres muertas en bombardeos (el 40 % de esos muertos) superan a las mujeres registradas como víctimas violentas en la provincia, agrego la diferencia.

| | π = 0,95 | Mujeres del registro | + mínimo 3 % | + bombardeos publicados |
|---|---|---|---|---|
| España 1936–39 | 193.500 | 192.400 | 195.500 | **196.800** (+1,7 %) |

| Provincia | π = 0,95 | Corregida | Cambio | Mujeres entre las víctimas registradas | Muertos por bombardeo (publicados) |
|---|---|---|---|---|---|
| Oviedo | 13.950 | 16.000 | +15 % | 13 % | 50 (sin el asedio) |
| Barcelona | 12.970 | 14.180 | +9 % | 12 % | 2.800 |
| Badajoz | 6.250 | 6.830 | +9 % | 9 % | — |
| Madrid | 22.990 | 24.110 | +5 % | 6 % | 2.000 |
| Alicante | 2.800 | 2.910 | +4 % | 10 % | 490 |
| Tarragona | 7.600 | 7.790 | +2,5 % | 4 % | 1.135 |
| Vizcaya | 6.230 | 6.370 | +2 % | 2 % | 610 |
| Zaragoza | 11.800 | 11.450 | −3 % | 4 % | — |

![Bombardeos y mujeres víctimas](../figures/09_international/spain_bombing.png)

**Lo que muestra:**
1. **En el total nacional los bombardeos casi no pesan.** Fueron ~10.000 de ~195.000 muertes violentas, y el registro ya contiene a la mayoría de las mujeres que mataron. La corrección sube H un 1,7 %.
2. **En algunas provincias sí pesan.** Oviedo (asedio), Barcelona (bombardeos), Badajoz (probablemente la matanza de agosto de 1936, que alcanzó también a mujeres) y Madrid (asedio) suben entre 5 % y 15 %. Las provincias donde casi no murieron mujeres bajan un 3–5 %, porque allí π era más alto que 0,95.
3. **El registro contiene a las víctimas de los grandes bombardeos.** En Barcelona y Madrid las mujeres registradas como víctimas violentas superan a las que implican las cifras publicadas. En Tarragona, Valencia, Vizcaya y Lérida faltan: el registro de esas provincias tiene menos mujeres víctimas que las que mataron los bombardeos, y ahí la corrección agrega la diferencia.
4. **Las cifras publicadas son débiles.** Salen de sumar ciudades, casi todas de segunda mano. La obra de referencia (*España en llamas*, 2003) no está en línea. Para la corrección pesan poco, porque se usan solo donde el registro tiene menos mujeres que ellas.

### El modelo de estados ocultos con las causas registradas (script 87)

En la comparación de los tres métodos en cinco países ([informe de la validación internacional](reporte_validacion_internacional.html), script 86), el modelo de estados ocultos fue el mejor o empató en casi todo. El estimador directo falló donde la violencia pesa poco. Por eso corrí también en España el modelo de estados ocultos, el mismo de Colombia en su versión logit.

**Cómo está armado.** Por provincia y año sigue dos cantidades ocultas: la proporción de muertes violentas y cuánto se aparta la razón de sexos no violenta de la provincia de la nacional de preguerra. Usa tres observaciones:
- **La razón de sexos de todas las muertes, 1926–46,** con π = 0,95.
- **Las causas violentas registradas, 1933–46:**
  - en 1933–40, homicidio, guerra y ejecuciones;
  - en 1941–46, la lista abreviada no tiene rubros de guerra ni de ejecuciones, así que el registro es el homicidio más el exceso de «otras muertes violentas o accidentales» sobre el nivel de accidentes de cada provincia en 1933 y 1935 (sección 4, script 93).

  En 1933–35 el registro se toma como completo. Desde 1936 no se toma como la verdad sino como un piso: el modelo estima qué parte de la violencia contiene el registro, con un valor para 1936–39, otro para 1940 y otro para 1941–46.
- **En 1926–32, sin causas,** un ancla débil en la proporción violenta registrada en 1933 y 1935 (0,09 % de las muertes, unas 400 al año).

*Actualizado el 13 de diciembre de 2026* con las causas de 1933–35 y 1941–43, y el mismo día con las de 1944–46. Antes, 1941–42 no entraban, porque solo se tenía el homicidio, y el ancla de preguerra era un supuesto de 0,3 %. Con 1941–43, 1936–39 bajó un 1 % y 1940–42 un 5 %. Con 1944–46, 1936–39 y 1940–42 casi no cambian (+0,4 % y +1 %) y 1943–46 baja un 6 %, de 47.600 a 44.700.

Hubo que resolver dos problemas:
1. **La velocidad con que se mueve la razón de sexos no violenta de cada provincia se aprende solo de 1926–35.** Con todo libre, el modelo dejaba que esa razón se moviera rápido en la guerra y absorbiera el exceso de hombres, y terminaba siguiendo al registro casi exactamente. Fijarla en lo que se movía en paz es el mismo supuesto del estimador directo.
2. **El filtro se relinealiza en cada paso (filtro de Kalman extendido iterado).** En Cádiz y Sevilla en 1941, con el tifus, las muertes y la razón de sexos se disparan. Con una sola linealización el filtro se pasaba de largo: daba 8.900 violentas en Cádiz, cuando la identidad contable no permite tantas. Con la iteración da 2.600, igual que el estimador directo.

**Resultados:**

| Periodo | Estados ocultos (87) | Intervalo 90 % | Directo (80) | Registrada como violenta |
|---|---|---|---|---|
| 1936–39 | **192.900** | 189.900–195.800 | 193.500 | 158.700 |
| 1940 | 36.100 | 34.700–37.500 | 34.600 | 23.200 |
| 1941 | 46.300 | 44.600–47.900 | 46.600 | 18.200 |
| 1940–42 | **98.500** | 96.100–101.000 | 95.000 | 51.500 |
| 1943 | 10.600 | 9.700–11.600 | 8.100 | 7.100 |
| 1943–46 | 44.700 | 42.700–46.600 | 40.100 | 26.800 |

El registro de 1941–46 es el homicidio más el exceso de «otras muertes violentas o accidentales».

![Modelo de estados ocultos en España](../figures/09_international/spain_state_space.png)

**Lo que muestra:**

1. **1936–39 queda confirmado por un segundo método.** 192.900 frente a 193.500 del estimador directo y 196.000 de la simulación del script 84. Las tres cifras salen de los mismos datos, pero con supuestos de ruido y de movimiento muy distintos.
2. **El registro contiene el 82 % de la violencia en 1936–39, el 64 % en 1940 y cerca de la mitad en 1941–46.** En cifras, son 158.700 de 192.900, 23.200 de 36.100 y 55.100 de 107.100. Es la primera estimación con incertidumbre de cuánto se perdió del registro. La caída después de la guerra es coherente con una represión de posguerra registrada en parte bajo otras causas, pero también con el hambre de 1941, que el modelo cuenta como violencia (punto 4).
3. **Las provincias con poca violencia mejoran.** En 1936–46 el estimador directo da negativo en 62 provincia-años (25 provincias); el modelo, nunca. En Canarias da 65–95 muertes violentas en 1936–39 (registradas 48 y 83), donde el directo daba −160 y −400. En Lugo da 630 (registradas 375), donde el directo daba 1.590.
4. **1940–42 queda en 98.500, frente a 95.000 del directo.** Antes de usar las causas de 1941–42 daba 102.700. El exceso de hombres en enfermedades sigue contando como violencia, igual que en el directo: el modelo no separa el hambre que mata más hombres. Por la sección de causas (script 93), unos 43.000 de esos hombres de más están en enfermedades, sobre todo en 1941, y las causas por edad (script 96) dicen que unos 33.000 son hambre de hombres de 45 años y más. Por eso 1940–42 es un techo.
5. **1943–46 da 44.700 frente a 40.100 del directo y 26.800 registradas.** El modelo no da valores negativos y la razón de sexos no violenta de cada provincia queda donde la dejó la guerra. Con el registro de 1944–46 como dato, estas cifras dejaron de ser las más inciertas de la tabla: el modelo da 12.400, 8.300 y 13.400 en 1944, 1945 y 1946, con 8.800, 5.400 y 5.600 registradas.
6. **Con la tendencia nacional de preguerra de la razón de sexos,** en vez de su promedio, todo sube 2.000–3.500 por periodo (194.800, 101.200 y 48.000), y el modelo ajusta peor (log-verosimilitud 69 frente a 82; con 1944–46 hay más observaciones, así que no se compara con los valores de la versión anterior). Por eso la principal es sin tendencia.
7. **Los intervalos son demasiado estrechos** (±1,5 %). No incluyen la incertidumbre de los parámetros ni los sesgos de estructura, y la validación internacional mostró que los intervalos de este modelo cubren de menos fuera de los años con datos. Para la incertidumbre hay que seguir usando el ±7 % estadístico del script 84 y el rango razonable de la conclusión.

### Hambre o represión en 1940–42: la prueba por edad (script 91)

**La pregunta.** En 1940–42 el exceso de muertes de hombres (~95.000–98.000) supera con creces a la violencia registrada como tal (28.000–64.000). La diferencia puede ser hambre y tifus matando más hombres que mujeres, que el método lee como violencia, o represión registrada bajo otras causas. Las dos se distinguen por la edad: la violencia recae sobre todo en hombres jóvenes, y el hambre y las epidemias, en niños y viejos.

**Los datos.** Muertes por provincia, sexo y edad simple de 15 a 44 años, de 1933 a 1946. Las digitalizó la sesión de datos de España a partir de los anuarios del INE, y luego las leyó una segunda vez a ciegas, sin ver la primera lectura (15 de diciembre). Las dos lecturas difieren en 19 de 42.000 celdas (0,05 %); en las 19 la imagen dio la razón a la segunda, y en 15 de ellas el error de la primera venía de forzar la columna a cuadrar con su total impreso. Diez totales impresos no cuadran con sus celdas: se dejan las celdas como están impresas y el total se toma como errata. La base de preguerra es 1933 y 1935; 1934 queda fuera por la revolución de Asturias.

**El cálculo.** El mismo estimador, aplicado por separado a las muertes de 15–44 años y a las demás edades, cada uno con su propia razón de sexos de preguerra (1,054 y 1,053).

| Año | Exceso de hombres a 15–44 | En las demás edades | Total | % a 15–44 | Registradas como violentas |
|---|---|---|---|---|---|
| 1936 | 25.600 | 21.100 | 46.700 | 55 % | 39.600 |
| 1937 | 32.900 | 22.200 | 55.100 | 60 % | 44.400 |
| 1938 | 27.800 | 19.700 | 47.400 | 59 % | 38.300 |
| 1939 | 33.100 | 16.700 | 49.800 | 66 % | 36.300 |
| 1940 | 24.700 | 11.100 | 35.800 | 69 % | 23.200 |
| **1941** | 22.300 | **25.500** | 47.800 | **47 %** | 2.700 (solo homicidios) |
| 1942 | 12.600 | 2.200 | 14.900 | 85 % | 2.100 (solo homicidios) |
| 1943 | 9.200 | 0 | 9.100 | 100 % | — |
| 1944 | 10.800 | 1.100 | 11.800 | 91 % | — |
| 1945 | 7.800 | 100 | 7.900 | 99 % | — |
| 1946 | 8.500 | 6.700 | 15.100 | 56 % | — |
| **1940–42** | **59.700** | **38.800** | **98.500** | **61 %** | |

![Exceso de hombres por edad](../figures/09_international/spain_ages_15_44.png)

**Lo que muestra:**
1. **En la guerra, la violencia no cae toda en 15–44.** En 1936–38, cuando la violencia domina el exceso, solo el 55–60 % está en esas edades. El resto son víctimas mayores de 44 años y algo de mortalidad no violenta de la guerra. Esa proporción sirve de referencia para la posguerra.
2. **1941 es el único año de posguerra por debajo de esa referencia:** 47 %, con 25.500 muertes de hombres de más fuera de 15–44. Es el pico del hambre y del tifus. En 1940 y 1942 la proporción es igual o mayor que en la guerra (69 % y 85 %), y en 1943–45 casi todo el exceso está en 15–44.
3. **Separación de 1940–42.** Depende de qué parte de la violencia de posguerra caiga en 15–44:
   - **Si toda cayera en 15–44** (el perfil de 1943–45), la violencia sería 59.700 y el hambre 38.800.
   - **Si se repartiera como en la guerra** (60 % en 15–44), la violencia sería ~88.000 y el hambre ~10.000, casi todo en 1941.
   - **Rango: violencia de ~60.000–88.000, incluida la represión registrada bajo otras causas, y hambre de ~10.000–39.000.** Las dos cifras centrales razonables son ~65.000 y ~33.000.
4. **Incluso en el extremo bajo, la violencia de 1940–42 supera lo registrado como tal** (28.000–64.000). Hay represión registrada bajo otras causas, del orden de decenas de miles de muertes.
5. **Las provincias no son todas iguales.** En Madrid, Barcelona, Ciudad Real, Valencia y Oviedo, más del 55 % del exceso de 1940–42 está en 15–44. En Sevilla, Huelva y Badajoz, menos del 45 %, lo que apunta a un peso mayor del hambre de 1941 en el oeste andaluz y extremeño.
6. **El exceso sigue en 1943–46,** con ~8.000–11.000 muertes de hombres jóvenes de más al año: represión de posguerra, muertes en prisión e inscripciones tardías. Dentro de ese periodo, 1946 vuelve a tener exceso en las demás edades, que habría que revisar.

**Lo que este cálculo no separa:**
- **Las muertes de guerra inscritas tarde,** en 1939–41, son de soldados jóvenes y caen en 15–44. Son violencia, pero de la guerra, no de la posguerra.
- **El hambre en prisiones y campos de trabajo** también mata a hombres jóvenes y cae en 15–44. Es represión, pero no violencia directa.
- **Si el hambre mató más a los hombres jóvenes que a las mujeres jóvenes por otras razones,** como en Colombia, donde la razón de sexos de 15–44 se movió por otras causas, una parte del exceso de 15–44 sería hambre. En España el horizonte es corto (4–9 años desde la base), lo que limita ese sesgo.
- **Las causas de muerte por sexo** dicen en qué causas se registró ese exceso: es la subsección siguiente (script 93).

### Exceso por causa de muerte y dónde se registró el exceso de hombres (script 93)

**Los datos.** Muertes por provincia, sexo y 18 grupos de causa de 1933, 1934, 1935 y 1939–1946, que digitalizó la sesión de datos de España a partir de los anuarios del INE. No hay causas para 1936–1938. Todas las columnas fueron verificadas contra el total impreso; 10 de unas 1.100 no cuadran porque el total impreso no coincide con sus celdas, y quedaron como están impresas. Agrupé muerte repentina con las mal definidas, porque la lista abreviada de 1941–1946 no la separa, y agregué «otras causas» como el total menos los grupos (un cuarto de las muertes).

**Dos preguntas distintas, dos cálculos:**
1. **¿En qué causas subió la mortalidad?** Exceso por causa = muertes registradas − esperadas. Las esperadas de cada sexo son la tendencia 1926–1935 del total, repartida entre causas con la composición de 1933 y 1935. Así el exceso por causa suma exactamente el exceso total. Con solo dos años de preguerra por causa no se puede estimar una tendencia suave (P-spline) para cada causa: la composición queda fija en su nivel de preguerra.
2. **¿Qué parte de ese aumento recayó de más en los hombres?** Dentro de cada causa, los hombres por encima de la razón de sexos de esa causa en 1933 y 1935. Por ejemplo, en las enfermedades del corazón morían 0,87 hombres por mujer; si en 1941 murieron más hombres que eso, ese sobrante es el exceso masculino de la causa. La suma de estos sobrantes, más la violencia registrada y un término de composición, da **exactamente** el exceso de hombres del estimador con todas las causas juntas (secciones 2 y 4). El término de composición es el exceso que solo viene de que crecieron causas donde siempre mueren más hombres; no es violencia, y resultó pequeño (−600 a +250 al año).

**Exceso total de muertes, ambos sexos** (miles, frente a la tendencia de preguerra): 1939, 101; 1940, 60; **1941, 123**; 1942, 27; 1943, −5; 1944, −5; 1945, −20; 1946, 5.

![Exceso por causa y sexo](../figures/09_international/spain_cause_excess.png)

**Dónde se registró el exceso de hombres** (en muertes violentas equivalentes, π = 0,95):

| | 1939 | 1940 | 1941 | 1942 | 1943 | 1944 | 1945 | 1946 |
|---|---|---|---|---|---|---|---|---|
| Violencia registrada | 37.600 | 24.100 | 2.300 | 1.800 | 500 | 400 | 100 | 100 |
| Accidentes y otras muertes violentas | 2.300 | 1.500 | **11.400** | 6.400 | 6.300 | 8.100 | 5.300 | 3.300 |
| Mal definidas y muerte repentina | 3.300 | 2.800 | 4.300 | 1.600 | 900 | 1.000 | 1.200 | 1.800 |
| Corazón y circulatorio | 2.400 | 3.200 | **11.900** | 1.800 | −500 | −300 | −1.000 | 2.200 |
| Respiratorias (tuberculosis, neumonía, gripe) | 1.600 | 900 | 3.900 | 1.200 | 400 | 300 | 700 | 2.100 |
| Diarrea, carencias nutricionales, tifus | −600 | −100 | 3.600 | 0 | −300 | −300 | −500 | 500 |
| Otras causas, senilidad, cáncer, suicidio | 3.500 | 3.100 | **11.000** | 2.500 | 1.600 | 2.600 | 2.600 | 6.100 |
| Composición (no es violencia) | −600 | 200 | −200 | 100 | 0 | −300 | −700 | −900 |
| **Total (estimador)** | **49.600** | **35.700** | **48.100** | **15.200** | **8.900** | **11.500** | **7.700** | **15.200** |
| En causas violentas o mal definidas | 87 % | 80 % | 37 % | 65 % | 87 % | 83 % | 85 % | 34 % |

![Dónde se registró el exceso de hombres](../figures/09_international/spain_cause_male_excess.png)

**Lo que muestra:**
1. **En 1939 y 1940 el exceso de hombres está casi todo en causas violentas.** La violencia registrada explica el 76 % y el 68 %. Las muertes mal definidas, los accidentes y otras muertes violentas suman otro 11–12 %. El resto, unas 5.000–6.000 por año, está disperso en enfermedades.
2. **1941 es otra cosa.** La mortalidad subió en ambos sexos, 85.000 hombres y 39.000 mujeres de más, y en las causas del hambre: corazón, senilidad, diarreas, carencias nutricionales, neumonía. En los hombres subió más que en las mujeres dentro de esas mismas causas: el corazón y el aparato circulatorio concentran 11.900 hombres de más, y las «otras causas», 11.000. Ese exceso masculino dentro de causas no violentas es lo que el estimador con todas las causas leía como violencia. Pueden ser represión registrada como enfermedad o muertes de hambre que golpearon más a los hombres, por ejemplo en prisiones y campos de trabajo; con las causas solas no se distinguen.
3. **Desde 1941, la violencia que no es homicidio está en «otras muertes violentas o accidentales».** La lista abreviada no tiene rubros de guerra ni de ejecuciones. Ahí hay 11.400 hombres de más en 1941, unos 6.000 al año en 1942–43, 8.100 en 1944 y 3.300–5.300 en 1945–46, mucho más que los homicidios registrados (2.300 y menos). Una parte es el aumento de los accidentes comunes de hombres, que el rubro no separa. Es una cota de la violencia de esos años que no figuraba en las cifras registradas que usaba la sección 4.
4. **Separación de 1940–42, por causas:** de los ~99.000 hombres de más, **~56.000 están en causas violentas o mal definidas**, y ~43.000 en enfermedades, sobre todo en 1941. Coincide con el extremo bajo de la prueba por edad (violencia ~60.000–88.000, hambre ~10.000–39.000). Las dos pruebas apuntan a lo mismo: el exceso de hombres de 1941 en enfermedades es en buena parte hambre, y la violencia de 1940–42 está más cerca de 60.000 que de 88.000. Si parte de esas muertes por enfermedad fue represión encubierta, la violencia sería mayor.
5. **El tifus y la gripe pesan poco:** el tifus mató ~1.700 personas al año en 1941–42 (58 % hombres), y la gripe estuvo por debajo de lo esperado en todos los años.
6. **Provincias, 1939–1946 sumados:** en Madrid, Barcelona, Valencia, Ciudad Real, Toledo y Córdoba, la violencia registrada y las otras muertes violentas son la mayor parte del exceso de hombres (66–89 %). En el suroeste es al revés: Cádiz (4.700 hombres de más, 300 registrados como violencia), Sevilla (5.100 y 400), Málaga (5.900 y 600) y Badajoz (10.100 y 2.300). Ahí el exceso está en mal definidas, circulatorio y otras causas. Es el patrón esperable de represión no registrada como tal, pero también del hambre de 1941, que la prueba por edad ya ubicaba en el oeste andaluz y extremeño.
7. **1944–46:** el exceso de hombres es de 11.500, 7.700 y 15.200. En 1944–45 el 83–85 % está en causas violentas o mal definidas, sobre todo en «otras muertes violentas o accidentales» (8.100 y 5.300), lo que es coherente con la represión y la guerrilla de esos años, pero también con más accidentes de hombres. 1946 vuelve a tener exceso en enfermedades (corazón 2.200, respiratorias 2.100, otras causas 6.100) y solo el 34 % en causas violentas: es el mismo exceso en edades mayores que ya mostraba la prueba por edad, y no parece violencia.

**Lo que este cálculo no resuelve:**
- **Dentro de una causa no separa violencia de hambre.** Las causas por edad lo hacen, pero los anuarios solo cruzan causa, sexo y edad para el total nacional: es la subsección siguiente (script 96).
- **El cambio de lista en 1941** mueve rubros entre grupos. Las agrupaciones «carencias» (avitaminosis y otras generales) y «otras causas» no significan exactamente lo mismo antes y después. Solo afecta al exceso de hombres si los rubros que se mueven tienen una razón de sexos distinta.
- **La composición de preguerra es fija.** Una causa que venía bajando, como las diarreas (−2.800 a −3.500 por sexo en 1942–43), aparece con exceso negativo. Eso afecta el exceso por causa, pero casi nada el exceso de hombres dentro de cada causa.
- **1934**, con la revolución de Asturias, queda como año de control: 1.000 hombres de más, 600 de ellos en violencia registrada.

### Hambre o violencia oculta dentro de cada causa: causa, sexo y edad (script 96)

**Los datos.** La tabla nacional de muertes por causa (lista abreviada de 43 causas hasta 1940 y de 44 desde 1941), sexo y grupo de edad de 1933 y 1935–1946 (falta 1934), que digitalizó la sesión de datos de España (script 94 de esa rama). El total por sexo coincide con la suma de provincias en los 13 años. Las tablas y la figura de abajo muestran 1939–1943; la figura de exceso de hombres por edad cubre 1936–1946. 46–48 de 48 columnas suman su total impreso; las que no, son erratas de la fuente y quedaron como están impresas. Los anuarios no traen esta tabla por provincia. Agrupé las causas en 13 grupos que significan lo mismo en las dos listas, y las edades en 0–4, 5–14, decenios de 15 a 54, 55–59 y 60+ (1933 no separa más allá de 60). La «violencia registrada» incluye aquí homicidio, guerra, ejecuciones y accidentes: en esta tabla la guerra y las ejecuciones están siempre en el rubro de muertes violentas o casuales.

**La idea.** La violencia oculta y el hambre dejan marcas distintas por edad y sexo. Las ejecuciones y la violencia caen en hombres de 20 a 50 años y casi no tocan a las mujeres. El hambre y las epidemias golpean primero a niños y viejos, y también a las mujeres, aunque menos que a los hombres.

**Dos cálculos, iguales a los del script 93 pero por edad:**
1. **Exceso por causa, edad y sexo.** Las esperadas son las muertes de 1933 y 1935 de cada causa, edad y sexo, multiplicadas por la tendencia 1926–35 del total de ese sexo.
2. **Exceso de hombres por causa y edad.** Dentro de cada causa y edad, los hombres por encima de la razón de sexos de esa causa y edad en 1933 y 1935, en muertes violentas equivalentes (π = 0,95). La suma por edades es una versión estandarizada por edad del estimador: 51.600, 36.800, 50.800, 17.400 y 10.000 en 1939–43, frente a 49.600, 35.700, 48.100, 15.200 y 8.900 del estimador con todas las edades juntas.

![Exceso de hombres por edad y causa](../figures/09_international/spain_cause_age_male_excess.png)

**Exceso de hombres por edad, en causas violentas y en las demás** (muertes violentas equivalentes; «las demás» incluye las mal definidas):

| | 1939 | 1940 | 1941 | 1942 | 1943 |
|---|---|---|---|---|---|
| Causas violentas, todas las edades | 42.400 | 26.500 | 16.200 | 9.200 | 6.700 |
| Las demás causas, 15–44 | 7.500 | 4.300 | **10.300** | 5.600 | 3.500 |
| Las demás causas, 45–59 | 2.300 | 3.500 | **12.200** | 3.100 | 800 |
| Las demás causas, 60+ | 1.600 | 3.200 | **11.600** | −900 | −2.500 |
| Niños, edad desconocida y composición | −2.200 | −800 | 400 | 500 | 1.500 |
| **Total (estandarizado por edad)** | **51.600** | **36.800** | **50.800** | **17.400** | **10.000** |

**Lo que muestra:**
1. **La violencia registrada tiene siempre la misma forma por edad.** En todos los años, el 37–39 % de su exceso de hombres está en 25–34 años y solo el 4–8 % en mayores de 60. Esa es la huella de la violencia en esta población.
2. **El exceso de hombres de 1941 en enfermedades tiene la forma opuesta: crece con la edad.** De 15–24 a 60+ pasa del 7 % al 34 %. Está en el corazón y el aparato circulatorio (5.100 hombres de más en 15–54 y 6.700 en 55+), la nefritis, las avitaminosis, las diarreas y las respiratorias, y las mujeres de más de 55 también mueren mucho más que lo esperado en las mismas causas: 10.200 de más en el corazón, 5.700 en senilidad, 4.100 en respiratorias. Es la forma del hambre, que en las hambrunas documentadas mata más a los hombres adultos que a las mujeres, y no la de las ejecuciones.
3. **Cota de la violencia oculta en enfermedades:** en 15–44 no puede pasar del exceso de hombres en causas no violentas: 4.300 en 1940, 10.300 en 1941 y 5.600 en 1942, unas 20.000 en 1940–42. Si la violencia oculta tiene la forma por edad de la registrada, que pone el 75–81 % en 15–44, el techo para todas las edades es **~26.000**. Es un techo: incluye la tuberculosis de hombres jóvenes (1.600 en 1941, que sube en todos los años de 1939–43 y también en mujeres jóvenes), las muertes de hambre en prisiones y campos de trabajo, y el hambre de los hombres jóvenes.
4. **Violencia de 1940–42: entre 52.000 y ~78.000.** Las causas violentas registradas dan 52.000 (estandarizado por edad) y la violencia oculta suma como mucho ~26.000. El hambre que golpeó de más a los hombres de 45 años y más suma ~33.000, casi todo en 1941. Dentro de ese rango, la subsección siguiente (script 97) da una sola estimación.
5. **1939 es distinto:** el exceso de hombres en causas no violentas es joven (27 % en 15–24) y está en tuberculosis, respiratorias y mal definidas. Son soldados y prisioneros que murieron de enfermedad, y muertes de guerra inscritas tarde. A eso se suman 4.900 hombres de edad desconocida en causas violentas.
6. **1942–43:** el exceso de hombres que queda es joven, en causas violentas (6.700–9.200) y algo en tuberculosis y mal definidas. En los mayores ya hay menos muertes que las esperadas (los más frágiles murieron en 1941).

**Lo que este cálculo no resuelve:**
- **Es solo nacional.** El reparto por provincia, con la forma nacional de cada causa, está en la subsección siguiente (script 97).
- **El hambre en prisión es represión, pero no violencia directa**, y por edad se parece a la violencia: cae en hombres jóvenes. Para separarla hace falta la mortalidad en prisiones documentada en la literatura.
- **La base es de dos años** (1933 y 1935), así que cada celda de causa y edad tiene ruido. Las celdas con menos de 100 muertes de preguerra de algún sexo usan la razón de sexos de todas las causas de esa edad.

### Una sola estimación para 1940–42, y su reparto por provincia (script 97)

**La pregunta.** El exceso de hombres de 15–44 en causas no violentas (unas 20.000 en 1940–42) es hambre o violencia oculta. El hambre también subió la mortalidad de las mujeres de 15–44, y eso sirve para separarlo: si se sabe cuánto más subió en hombres que en mujeres, el exceso de hombres de 15–44 que el hambre no explica es violencia oculta.

**Cómo.** Para las causas no violentas, R = (exceso relativo de hombres) / (exceso relativo de mujeres): cuántas veces más subió la mortalidad por hambre en los hombres. El hambre de los hombres de 15–44 es R por el exceso relativo de las mujeres de 15–44, aplicado a las muertes esperadas de hombres. El resto es violencia oculta. Como en la violencia registrada, se supone que el 75–81 % de la violencia oculta está en 15–44 y el resto en mayores.

La dificultad es medir R. La estimación principal lo despeja junto con la violencia oculta a partir de dos grupos de edad, 15–44 y 45–59. Supone que R es el mismo en los dos y que la violencia oculta de 45–59 guarda con la de 15–44 la misma proporción que la registrada. Como sensibilidad, R se mide solo en 45–59, en 55+ o en 60+. En esas edades la violencia casi no llega, pero el hambre golpeó a los hombres de otra manera.

**Resultados, 1940–42** (muertes violentas equivalentes):

| R medido en | R (1940, 1941, 1942) | Violencia oculta | Violencia total | Hambre y otras causas |
|---|---|---|---|---|
| **15–44 y 45–59 juntos (principal)** | 3,3; 2,6; 2,0 | **9.200** | **61.100** | **43.800** |
| 45–59 | 3,4; 2,7; 2,2 | 7.600 | 59.600 | 45.400 |
| 55+ | 1,5; 1,5; 1,1 | 22.800 | 74.700 | 30.300 |
| 60+ | 1,4; 1,4; 1,0 | 23.900 | 75.800 | 29.100 |
| Techo: todo el exceso de 15–44 es violencia | — | 26.100 | 78.000 | 27.000 |

La violencia registrada es 51.900 en todas las filas, y el exceso total de hombres es 105.000 (estandarizado por edad).

**Lo que muestra:**
1. **La violencia de 1940–42 está en ~61.000** (rango 60.000–76.000, techo 78.000). La mayor parte es la registrada como violenta: homicidio, guerra, ejecuciones y otras muertes violentas. La violencia oculta en enfermedades es de unas 9.000.
2. **El hambre multiplicó la mortalidad de los hombres adultos 2–3 veces más que la de las mujeres** (R de 2,0–3,3 en 15–59), y la de los viejos solo 1,0–1,5 veces. Es el patrón conocido de las hambrunas. Por eso medir R en los viejos (55+, 60+) atribuye a la violencia lo que es hambre de hombres jóvenes: esas filas son un límite alto, no una alternativa igual de buena.
3. **1940 casi no tiene violencia oculta** (500); 1941 y 1942, unas 4.000–4.500 cada uno.
4. **1943 no se puede estimar así:** el exceso de las mujeres de 15–59 es casi cero, y R sale negativo.
5. **El hambre y otras causas suman ~44.000 hombres de más** en 1940–42, casi todos en 1941.

**Por provincia.** Los anuarios no cruzan causa y edad por provincia. El exceso de hombres de cada provincia en cada causa (script 93) se reparte por edad con la forma nacional de esa causa. Después, la parte de 15–44 de las causas no violentas se convierte en violencia oculta con la proporción nacional de cada año.

![Violencia y hambre por provincia, 1940-42](../figures/09_international/spain_hunger_violence_provinces.png)

6. **El suroeste es otro patrón.** En Cádiz, Sevilla, Málaga, Badajoz, Huelva y Córdoba juntas, la violencia es el 44 % del exceso de hombres de 1940–42; en el resto del país, el 69 %. Las más bajas: Cádiz 31 %, Badajoz 36 %, Cáceres 36 %, Málaga 39 %, Sevilla y Huelva 45 %. Las más altas: Zaragoza ~100 %, Castellón 88 %, Oviedo 80 %, Barcelona 72 %, Madrid 71 %. En el suroeste, la mayor parte del exceso de hombres de 1940–42 fue hambre: la prueba por edad del script 91 ya lo sugería, y ahora tiene cifras.
7. **Las provincias suman 67.500 de violencia,** no 61.100. Parten de la descomposición por causa con todas las edades juntas (script 93), que trata distinto los accidentes y no está estandarizada por edad. Sirven para comparar provincias, no para el total.

**Lo que no resuelve:**
**Comprobación con los años de guerra.** La tabla por causa y edad de 1936–38 no separa la guerra y las ejecuciones (están en «muerte violenta o casual»), pero en esos años el exceso de hombres en causas violentas es casi todo guerra y represión. Su forma por edad es la que supone el cálculo:

| Año | 15–24 | 25–34 | 35–44 | 45–54 | 55–59 | 60+ | En 15–44 |
|---|---|---|---|---|---|---|---|
| 1936 (represión de retaguardia y frente) | 22 % | 31 % | 22 % | 14 % | 4 % | 6 % | 75 % |
| 1937 | 34 % | 33 % | 15 % | 8 % | 3 % | 6 % | 82 % |
| 1938 | 36 % | 33 % | 13 % | 8 % | 3 % | 7 % | 82 % |
| 1940–42 (promedio) | 19 % | 38 % | 22 % | 12 % | 3 % | 6 % | 79 % |

1936, el año de las ejecuciones en la retaguardia, pone en 15–44 el 75 %, como la posguerra; 1937–38, con el frente y los reclutas, son más jóvenes. Usar la forma de 1936 en vez de la de cada año sube la violencia oculta de 1940–42 en unas 600 muertes, un 1 % de la violencia total. Además, en 1936–38 hay 10.600–16.100 hombres de más de edad desconocida en causas violentas: muertos de guerra sin edad, que la posguerra casi no tiene (300–1.300).

- **R constante entre 15–44 y 45–59 es un supuesto.** Si el hambre golpeó todavía más a los hombres de 15–44 que a los de 45–59, la violencia oculta es aún menor. Si los golpeó menos, es mayor, hasta el techo de 26.000.
- **Por provincia se usa la forma nacional por edad.** Donde el hambre mató a hombres más jóvenes que en el promedio nacional, la violencia oculta de la provincia queda sobreestimada, y al revés.
- **El hambre en prisión** sigue contando como hambre si mató también a mujeres jóvenes en la misma proporción, y como violencia oculta si no.

### ¿Las crisis de mortalidad suben la razón de sexos? (script 95)

**La pregunta.** El método supone que la razón de sexos de las muertes no violentas (ρ) se queda en su nivel de preguerra. Si el hambre y el tifus mataron proporcionalmente más hombres, ρ subió en 1940–42 y parte del exceso de hombres no es violencia. Aquí se mide si ρ se mueve con la intensidad de la crisis, allí donde casi no hay violencia.

**El cálculo.**
- **Intensidad de la crisis:** muertes de mujeres sobre las esperadas según la preguerra de la provincia (nivel y tendencia propios). Las mujeres casi no son víctimas de la violencia, así que miden la crisis sin contaminarse con ella.
- **Cambio de ρ:** razón de sexos de las muertes no violentas (todas las muertes menos la violencia registrada como tal) sobre la de preguerra.
- **La pendiente β** entre las dos, en tres muestras con poca violencia:
  - **A:** años de paz, 1926–35, todas las provincias.
  - **B:** provincia-años de 1936–40 con violencia registrada por debajo del 1 % de las muertes.
  - **C:** 1941–42 en las provincias con menos violencia registrada en 1936–40: Lugo, Orense, Las Palmas, Tenerife y Soria. Tuvieron crisis grandes en 1941: las muertes de mujeres subieron un 25–30 %.
- **El ruido** de las muertes de mujeres entra en las dos variables con signos opuestos y empuja β hacia abajo. Para descartarlo, en A se instrumenta la crisis de cada provincia con la de las demás provincias del mismo año.

| Muestra | Provincia-años | β | Intervalo 95 % |
|---|---|---|---|
| A, paz 1926–35 | 496 | −0,21 | −0,26 a −0,16 |
| A, instrumentada | 496 | −0,28 | −0,48 a −0,09 |
| B, 1936–40 con poca violencia | 36 | −0,13 | −0,23 a −0,02 |
| C, 1941–42 en las provincias menos violentas | 10 | −0,23 | −0,48 a +0,03 |

![Crisis y razón de sexos](../figures/09_international/spain_crisis_sex_ratio.png)

**Lo que muestra:**
1. **Donde hay poca violencia, las crisis no suben la razón de sexos: la bajan.** Las cuatro estimaciones son negativas. Las crisis matan sobre todo a niños y a viejos, y entre los viejos hay más mujeres. En Galicia y Canarias en 1941, con un hambre del mismo tamaño que en el sur, ρ quedó igual o bajó (Orense −0,01, Las Palmas −0,09, La Coruña +0,04 en logaritmo).
2. **El supuesto del hambre que mata más hombres no aparece en los datos.** Ajustar ρ por la crisis sube H en vez de bajarlo:

| | 1936–39 | 1940–42 | 1943–46 |
|---|---|---|---|
| ρ de preguerra (script 80) | 193.500 | 95.000 | 40.100 |
| β conjunto de B y C (−0,14) | 207.100 | 105.000 | 34.900 |
| β de paz (−0,21) | 213.600 | 109.900 | 32.200 |
| Peor caso: el mayor límite superior (β = +0,02) | 190.900 | 93.100 | 41.100 |

   Ni en el peor caso baja H más de un 2 %. El techo de 1940–42 que daba el método no se debe a un sesgo del hambre en general.
3. **El sur de 1941 es otra cosa.** En Huelva, Badajoz, Cádiz, Sevilla, Cáceres, Córdoba y Ciudad Real, ρ subió 0,24–0,33 en logaritmo (un 27–39 %), con crisis de tamaño parecido o algo mayor que las de Galicia. Esa subida no la produce la crisis en sí: es un exceso de hombres propio de esas provincias. Puede ser represión y muertes en prisión, o un hambre que mató más a los jornaleros. Este cálculo no lo separa, pero lo acota: la explicación tiene que ser regional, no un efecto general del hambre.
4. **Cuánto hay que creerle a la corrección.** No la tomo como estimación principal:
   - B y C pueden tener violencia no registrada que se mueva con la crisis.
   - Las crisis de las muestras de calibración llegan a 0,44 en logaritmo; las del sur, hasta 0,67.

   Lo que sí deja es una conclusión: corregir ρ por la crisis no baja la violencia estimada, y el exceso de 1940–42 (95.000) no está inflado por un efecto general del hambre. Lo que queda por separar es el sur en 1941, y para eso hacen falta las causas por sexo.

**Cómo encaja con los scripts 96 y 97.** Este script mide la razón de sexos de todas las edades juntas; el 97 compara el exceso relativo de hombres y mujeres dentro de cada edad. Las dos cosas pueden ser ciertas a la vez: una crisis que mata sobre todo a niños y a viejos (más mujeres) baja la razón de todas las edades aunque, entre los 15 y los 59 años, suba algo más la mortalidad de los hombres que la de las mujeres. Lo que este script sí deja es una advertencia para el 97: donde casi no hubo violencia, el hambre no dejó un exceso de hombres visible. Si eso vale también para los 15–59 años, parte de los ~43.800 hombres que el 97 atribuye al hambre sería violencia o hambre en prisión, y la estimación de 1940–42 se acercaría al extremo alto de su rango (~76.000). Para comprobarlo hace falta la causa por edad en provincias con poca violencia (tabla XXIII, 1933–40).

## 5. Prueba ciega del método donde se conoce la causa

Apliqué el estimador igual que en España: periodo base para ρ y la tendencia, π = 0,95 y solo el sexo de los muertos. Luego lo comparé con las muertes violentas observadas por encima de la proporción del periodo base.

| Caso | Periodo | Edades | Estimado (miles) | Observado (miles) | Error total | Correlación entre unidades |
|---|---|---|---|---|---|---|
| Ecuador (base 2015–19) | 2022–24, salto de violencia | todas | 15,5 | 15,5 | 0 % | 1,00 |
| | | 15–44 | 15,1 | 13,2 | +14 % | 1,00 |
| | 2020–21, COVID | todas | 16,4 | 0,3 | **falla** | 0,65 |
| | | 15–44 | 1,3 | 1,1 | +20 % | 0,96 |
| México (base 2000–06) | 2008–12, guerra contra el narco | todas | 41,4 | 54,9 | −25 % | 0,94 |
| | | 15–44 | 48,6 | 48,5 | 0 % | 0,96 |
| | 2020–21, COVID | todas | 148,1 | 22,9 | **falla** | 0,02 |
| | | 15–44 | 21,9 | 27,0 | −19 % | 0,60 |
| Colombia (base 1979–83) | 1985–93 | todas | 132,1 | 121,0 | +9 % | 1,00 |
| | | 15–44 | 126,4 | 104,0 | +22 % | 1,00 |
| | 1998–2002 | todas | 97,9 | 98,6 | −1 % | 0,99 |
| | | 15–44 | 98,9 | 82,9 | +19 % | 0,99 |
| Brasil (base 1996–2000) | 2010–17 | todas | −523 | −5 | **falla** | 0,95 |
| | | 15–44 | 111,4 | 114,9 | −3 % | 0,97 |
| EE. UU. (base 1999–2004) | 2015–19 | todas / 15–44 | 592 / 16 | −7 / 3 | **falla** | — |

![Prueba ciega](../figures/09_international/intl_blind_test_spain_estimator.png)

**Qué aprendimos:**

1. **Acierta cuando la violencia cambia de golpe y el horizonte es corto.** Ecuador 2022–24, México 2008–12 en 15–44 y Colombia en todas las edades dan errores de 0–9 %, con las unidades bien ordenadas. Donde se pudo evaluar, la división del exceso también acierta.
2. **Falla cuando la mortalidad no violenta cambia su composición por sexo.** Esos hombres de más se leen como violencia:
   - el COVID mató más hombres;
   - en horizontes de 15–20 años pesan el envejecimiento (Brasil) y los opioides (EE. UU.);
   - en EE. UU., además, la violencia pesa demasiado poco.
3. **Las edades 15–44 suelen resistir mejor,** como con el COVID y en Brasil, pero no siempre. En Colombia 15–44 sobreestima un 20 %, porque la razón de sexos de las muertes no violentas de 15–44 subió un 20–30 % entre 1985 y 2019. Mi hipótesis es que se debe a la caída de la mortalidad de mujeres jóvenes (materna) y a los accidentes de hombres, pero no lo he verificado.
4. **El π observado es 0,87–0,93, no 0,95.** Usar 0,95 cuando el valor real es ~0,89 subestima H en ~12 %. En una guerra, con frente y represión, π debería ser más alto que en la violencia criminal, pero no lo hemos medido para España.
5. **En Colombia no se pudo evaluar la parte no violenta,** porque el registro creció muy rápido en 1979–83, el periodo base.

**Qué implica para España:**
- **1936–39** se parece a los casos donde el método funciona: un salto brusco de violencia a 1–4 años de la base. Ahí la estimación es confiable, dentro del rango de π.
- **1940–42** es el punto débil. Si el hambre y el tifus mataron proporcionalmente más hombres, como el COVID, parte de ese exceso se estaría contando como violencia. Las provincias lejos del frente (Galicia, Canarias) sugieren que el efecto fue pequeño, pero no es concluyente.

## 6. Qué faltaría para mejorar

1. **Separar hambre de represión oculta en 1940–42.** Hay tres respuestas que coinciden (sección 4). Con las edades 15–44 (script 91): ~60.000–88.000 violentas y ~10.000–39.000 de hambre. Con las causas (script 93): ~56.000 de los hombres de más están en causas violentas o mal definidas, y ~43.000 en enfermedades. Con las causas por edad (scripts 96 y 97): ~61.000 violentas (60.000–76.000) y ~44.000 de hambre y otras causas. Falta:
   - ~~la segunda lectura independiente de los datos del script 91~~: hecha el 15 de diciembre; corrige 19 celdas y apenas mueve 1940–42 (59.500 → 59.700 a 15–44);
   - ~~la forma por edad de la violencia de guerra~~: comprobada con 1936–38 (script 97); confirma el supuesto;
   - **las provincias:** el reparto del script 97 usa la forma nacional por edad de cada causa; la tabla de provincia, sexo, edad y causa existe para 1933–40 (tabla XXIII, unas 40 páginas por año), pero no para 1941–42;
   - **separar las muertes de guerra inscritas tarde** de la represión de posguerra;
   - **la mortalidad en prisiones documentada en la literatura,** para saber cuánto del exceso masculino en enfermedades fue hambre en prisión.
   - **el sur en 1941:** el script 95 descarta un efecto general del hambre sobre la razón de sexos, y el reparto por provincia del script 97 da al suroeste (Cádiz, Sevilla, Málaga, Badajoz, Huelva, Córdoba) solo un 44 % de violencia en el exceso de hombres de 1940–42, frente al 69 % del resto: la mayor parte de su exceso está en enfermedades con la forma por edad del hambre. Ese reparto usa la forma nacional por edad de cada causa, así que no distingue el hambre de los jornaleros del hambre en prisión.
2. ~~Modelo de espacio de estados con las causas registradas como anclas.~~ Hecho en el script 87 (sección 4), con las causas de 1933–35 y 1941–46 desde el 13 de diciembre. La tabla nacional por causa y edad ya cubre 1936–38 y 1944–46 (script 96).
3. **Bombardeos:** ya incorporados en el script 85 con el registro y las cifras publicadas. Faltaría la tabla por provincia y año de *España en llamas* (Solé i Sabaté y Villarroya, 2003), que no está en línea, y una cifra para el camino de Málaga a Almería (1937, 3.000–5.000 muertos según la fuente).
4. **Desplazados y refugiados por provincia, y exilio de 1939.** Hoy inflan el exceso no violento de las provincias que reciben gente (Jaén, Almería, Murcia, Alicante) y lo bajan en las de origen.
5. **Año de defunción frente a año de registro:** estimar las inscripciones tardías (1939–41, 1943–44) para comparar con Salas en la misma base.
6. **Búsqueda bibliográfica más exhaustiva.** Una revisión rápida (25 de noviembre) encontró la idea solo en su versión simple (Kobak y otros, 2025; Hacker, 2011), sin víctimas mujeres, sin separar el exceso por provincia y sin corregir el registro.

## 7. Conclusión: ¿funciona?

**Sí funciona, con condiciones, y las condiciones de España en 1936–39 son las favorables.**

**Cuándo funciona:** la violencia sube de golpe, pesa mucho en el total de muertes y el periodo está a pocos años de la base. Ahí el error total es de 0 a 25 %, y las unidades quedan bien ordenadas (correlación 0,94–1,00):

| Caso | Error |
|---|---|
| Ecuador 2022–24 | 0 % |
| México 2008–12, 15–44 | 0 % |
| Colombia, todas las edades | −1 % y +9 % |
| México 2008–12, todas las edades | −25 % |

El −25 % de México se debe en buena parte a usar π = 0,95 cuando el valor real era ~0,89. En una guerra π debería estar más cerca de 0,95.

**Cuándo no funciona:**
- cuando la mortalidad no violenta cambia su composición por sexo, como con el COVID;
- en horizontes de 15 años o más (envejecimiento, opioides);
- cuando la violencia pesa muy poco (EE. UU.).

En esos casos el error puede ser de varias veces el valor real.

**Qué tan lejos podemos estar en España:**

- **π:** las causas registradas confirman π = 0,95 (registrado: 0,93–0,97). Tomar del registro las mujeres víctimas en cada provincia, para contar bien los bombardeos y asedios, sube el total solo un 1,7 %, pero corrige Oviedo (+15 %), Barcelona (+9 %) y Madrid (+5 %).
- **1936–39:** se parece a los casos donde funciona, y las causas registradas lo confirman. Las ~193.000 muertes violentas estimadas superan en 22 % a las 158.700 registradas como violentas, y coinciden con ellas provincia por provincia (correlación 0,94). Ese 22 % es lo esperable por violencia nunca registrada como tal. También coinciden con Salas (194.700 en la suma comparable). El modelo de estados ocultos, con otros supuestos, da lo mismo: 192.900, y estima que el registro contiene el 82 % de la violencia. El error estadístico es de solo ±7 % (183.000–210.000). Sumando el error de estructura que muestra la prueba ciega, el rango razonable es **160.000–240.000**: el piso es lo registrado como violento y el techo, el error de la prueba ciega.
- **1940–42:** las ~95.000 de H son un **techo**, y lo registrado como violento (28.000–64.000) un piso. La prueba por edad, con datos leídos dos veces, separa las dos cosas. Un 61 % del exceso de hombres está en 15–44 años, como en los años de guerra. Eso da **~60.000–88.000 muertes violentas** (central ~65.000), incluida la represión registrada bajo otras causas y las muertes de guerra inscritas tarde, y **~10.000–39.000** de hambre y tifus (central ~33.000), sobre todo en 1941: el único año de posguerra en que el exceso cae menos en 15–44 que en la guerra. Las causas por edad (scripts 96 y 97) acotan más: **~61.000 violentas** (rango 60.000–76.000; 52.000 registradas en causas violentas y ~9.000 ocultas en enfermedades) y ~44.000 de hambre y otras causas. El extremo alto de la prueba por edad no es compatible con la forma por edad del exceso de 1941.
- **El total del exceso,** violento más no violento, no depende de este supuesto. Es sólido: ~590.000 en 1936–42.

**En resumen:**
- El método funciona para España en la guerra: π validado, coincidencia con las causas registradas y con Salas, y un error de ±20 %.
- Para la posguerra, 1940–42, H es un límite superior. La violencia registrada como tal da el límite inferior.
- Las pruebas por edad y por causa coinciden en que la mayor parte de la diferencia es violencia. Comparando hombres y mujeres por edad, la violencia queda en **~61.000 muertes** (60.000–76.000), sobre todo hombres de 15–44, y el hambre y otras causas en ~44.000, concentradas en 1941. En el suroeste, el hambre pesa más que la violencia. La forma por edad que supone el cálculo es la de la represión de 1936. Queda separar las muertes de guerra inscritas tarde y el hambre en prisiones.
