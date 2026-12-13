# España 1936–1946: muertes violentas y no violentas estimadas con la razón de sexos, y prueba ciega del método

*25 de noviembre de 2026, actualizado el 13 de diciembre · scripts `code/80` a `87`, `91`, `93` y `94` (`intl_*`)*

## Resumen

- Con solo las muertes registradas por provincia, sexo y año (INE, 1926–1946), el exceso de muertes de 1936–1942 suma **unas 590.000**. De ellas, **unas 290.000 son violentas** (exceso de muertes de hombres) y **unas 300.000 no violentas** (hambre, enfermedad, refugiados).
- Las cifras coinciden con la literatura: el exceso total con Salas, Díez Nicolás y Ortega y Silvestre, y la violencia registrada por provincia con Salas (correlación 0,93–0,94).
- Las causas de muerte registradas por el INE en 1936–42 confirman el supuesto clave: los hombres son el 93–97 % de las víctimas, frente a π = 0,95. En 1936–39 la estimación supera a la violencia registrada como tal en un 22 % y coincide con ella provincia por provincia (correlación 0,94). En 1940–42 solo entre un tercio y dos tercios del exceso de hombres figura como violento.
- Los bombardeos matan a hombres y mujeres por igual, y con π = 0,95 el método cuenta solo una quinta parte de cada víctima. Si se toman de las causas registradas las mujeres muertas violentamente, en vez de suponer π, el total nacional de 1936–39 casi no cambia (+1,7 %). Barcelona sube un 9 %, Oviedo un 15 % y Madrid un 5 %.
- El modelo de estados ocultos de Colombia, aplicado a España con las causas registradas como piso, da lo mismo para 1936–39: 194.000 muertes violentas. Estima que el registro contiene cerca del 80 % de la violencia en 1936–39 y del 65 % en 1940, y elimina las estimaciones negativas de las provincias con poca violencia.
- En una prueba ciega en cinco países con causa de muerte conocida, el método acierta cuando la violencia sube de golpe a pocos años de la base. Falla cuando la mortalidad no violenta cambia su composición por sexo, como con el COVID o con el envejecimiento a lo largo de muchos años. Por eso 1936–39 es más confiable que 1940–42.
- Donde casi no hay violencia, las crisis de mortalidad no suben la razón de sexos: la bajan (script 93). En Galicia y Canarias el hambre de 1941 no la movió, y corregir por la crisis no baja la violencia estimada de 1940–42. El exceso de hombres de 1941 se concentra en el sur y el oeste (Huelva, Badajoz, Cádiz, Sevilla). Eso apunta a una causa regional, como la represión o el hambre de los jornaleros, y no a un efecto general del hambre.

## Qué se sabía y qué aporta este análisis

### Lo que ya se sabía

- **El exceso total de muertes.** Tres estimaciones coinciden: unas 345.000 en 1936–39 y entre 540.000 y 567.000 hasta 1942 (Salas, 1977; Díez Nicolás, 1985; Ortega y Silvestre, 2005). Ortega y Silvestre lo separan por provincia y sexo, con los censos de 1930 y 1940: unas tres de cada cuatro muertes de más fueron de hombres.
- **Las muertes violentas registradas por provincia.** Salas Larrazábal (1977) las contó a partir de la causa de muerte inscrita en el registro civil, reasignando a la guerra las inscripciones tardías. Supone que toda muerte violenta se inscribió, y como tal. La investigación posterior lo desmiente: en Sevilla solo el 32 % de los asesinados por los sublevados aparece en el registro (García Márquez, 2012). Su tabla provincial de ejecuciones en la zona republicana no está en línea.
- **La represión con nombre y apellido.** Espinosa (2008) y Espinosa y Ledesma (2012) suman 130.199 víctimas de la represión franquista y 49.272 de la republicana, a partir de archivos. Son pisos: 16 provincias están estudiadas solo en parte, y el frente no entra.
- **El hambre de posguerra.** Se citan unas 200.000 muertes en 1939–42 (Del Arco Blanco), pero no encontré el método.
- **El exceso de hombres como medida de la violencia.** La idea existe: Díez Nicolás estimó unos 300.000 hombres muertos violentamente en 1936–41 a partir de las defunciones inscritas (lo vi solo citado de segunda mano), y Kobak y otros (2025) estiman así los muertos de Rusia en la guerra de Ucrania. En esas versiones todas las víctimas son hombres, el cálculo es nacional y no se compara con muertes violentas conocidas.

**Lo que seguía abierto:** cuánta violencia nunca se registró como tal; cuánto del exceso de 1940–42 fue represión y cuánto hambre; y cuánto pesan los bombardeos, que matan también mujeres.

### Lo que aporta este análisis

1. **Una estimación independiente de la violencia, por provincia y año, que no depende de la causa inscrita.** Solo usa las defunciones por sexo. Por eso sirve para contrastar a Salas, que depende de la causa: en 1936–39 dan lo mismo (193.500 frente a 194.700) y ordenan igual las provincias (correlación 0,93). Que dos fuentes con supuestos distintos coincidan es la novedad; los totales del exceso ya se conocían.
2. **Incertidumbre explícita.** ±7 % de error estadístico (183.000–210.000 en 1936–39) y un rango razonable de 160.000–240.000 al sumar el error de estructura que mide la prueba ciega. Las cifras de la literatura no traen intervalos.
3. **La primera estimación con incertidumbre de cuánta violencia quedó fuera del registro como tal.** Con las causas inscritas como piso, el modelo de estados ocultos estima que el registro contiene cerca del 80 % de la violencia en 1936–39 y del 65 % en 1940 (sección 4, script 87).
4. **Una separación de la posguerra entre represión y hambre.** La violencia registrada (28.000–64.000) y el exceso de hombres (95.000) acotan 1940–42 por abajo y por arriba. La edad de los muertos los separa: ~60.000–88.000 muertes violentas y ~10.000–39.000 de hambre, casi todas en 1941. Las crisis de mortalidad no suben la razón de sexos donde no hay violencia; el exceso de hombres del sur en 1941 es regional, no un efecto general del hambre (scripts 91 y 93).
5. **El método generalizado y puesto a prueba.** Las mujeres víctimas se toman del registro en vez de suponerlas, lo que cuenta bombardeos y asedios (Oviedo +15 %, Barcelona +9 %). La proporción de hombres entre las víctimas (π = 0,95) se valida con las causas inscritas (0,93–0,97). Una prueba ciega en cinco países dice cuándo funciona y cuándo no (sección 5).
6. **Datos abiertos.** No encontré ninguna base legible por máquina de defunciones españolas por provincia, sexo y edad para estos años. Este proyecto transcribe y verifica contra los totales impresos las defunciones por provincia y sexo (1926–46), las causas violentas (1936–42) y la edad 15–44 (1933–46, provisional). El gráfico de la sección 1 muestra qué hay y qué falta.

**Lo que no puede aportar:** las muertes nunca inscritas (desaparecidos, fosas comunes), porque el método solo ve las muertes registradas. Tampoco sustituye los recuentos nominales: dice cuántos y dónde, no quiénes.

*La revisión de la literatura fue rápida (`documents/notas_novedad_literatura_cociente_sexo.md`); falta una búsqueda sistemática, sobre todo en la demografía histórica española reciente.*

## 1. España: datos y método

- **Datos:** defunciones registradas por provincia y sexo, 1926–1946. Las transcribí de los anuarios del INE con dos verificaciones: hombres + mujeres = total, y suma de provincias = total impreso. Son defunciones por año de registro.
- **Qué datos hay y cuáles tenemos (script 94):** las defunciones por provincia y sexo están completas. Las causas violentas de 1933–35, los grupos de causas (tifus, nutrición, corazón) y la edad 15–44 de 1943–46 ya están transcritos en las ramas de la sesión de datos de España, pero no se usan todavía. La tabla nacional de causas por edad está en proceso. Faltan los grupos de causas de 1936–38 y todas las edades fuera de 15–44, que están en los PDF descargados.

![Datos de España disponibles](../figures/09_international/spain_data_availability.png)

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
- **Las causas violentas registradas, 1936–40** (homicidio, guerra y ejecuciones). No se toman como la verdad sino como un piso: el modelo estima qué parte de la violencia contiene el registro, un valor para 1936–39 y otro para 1940. 1941–42 no entra, porque la lista abreviada solo tiene homicidio.
- **Antes de la guerra,** un ancla débil en el nivel conocido de homicidios, unos 0,3 % de las muertes. Las causas de esos años no están transcritas.

Hubo que resolver dos problemas:
1. **La velocidad con que se mueve la razón de sexos no violenta de cada provincia se aprende solo de 1926–35.** Con todo libre, el modelo dejaba que esa razón se moviera rápido en la guerra y absorbiera el exceso de hombres, y terminaba siguiendo al registro casi exactamente. Fijarla en lo que se movía en paz es el mismo supuesto del estimador directo.
2. **El filtro se relinealiza en cada paso (filtro de Kalman extendido iterado).** En Cádiz y Sevilla en 1941, con el tifus, las muertes y la razón de sexos se disparan. Con una sola linealización el filtro se pasaba de largo: daba 8.900 violentas en Cádiz, cuando la identidad contable no permite tantas. Con la iteración da 2.600, igual que el estimador directo.

**Resultados:**

| Periodo | Estados ocultos (87) | Intervalo 90 % | Directo (80) | Registrada como violenta |
|---|---|---|---|---|
| 1936–39 | **194.000** | 191.000–197.000 | 193.500 | 158.700 |
| 1940 | 36.100 | 34.600–37.500 | 34.600 | 23.200 |
| 1940–42 | **102.700** | 99.700–105.700 | 95.000 | — |
| 1943–46 | 54.900 | 51.500–58.400 | 40.100 | — |

![Modelo de estados ocultos en España](../figures/09_international/spain_state_space.png)

**Lo que muestra:**

1. **1936–39 queda confirmado por un segundo método.** 194.000 frente a 193.500 del estimador directo y 196.000 de la simulación del script 84. Las tres cifras salen de los mismos datos, pero con supuestos de ruido y de movimiento muy distintos.
2. **El registro contiene cerca del 80 % de la violencia en 1936–39 y cerca del 65 % en 1940.** En proporciones, son 158.700 de 194.000 y 23.200 de 36.100. Es la primera estimación con incertidumbre de cuánto se perdió del registro, y la caída de 1940 es coherente con una represión de posguerra registrada en parte bajo otras causas.
3. **Las provincias con poca violencia mejoran.** En 1936–46 el estimador directo da negativo en 62 provincia-años (25 provincias); el modelo, nunca. En Canarias da 80–100 muertes violentas en 1936–39 (registradas 48 y 83), donde el directo daba −160 y −400. En Lugo da 590 (registradas 375), donde el directo daba 1.590.
4. **1940–42 sube un poco: 102.700 frente a 95.000.** Es sobre todo 1942 (17.700 frente a 13.800), porque el modelo no puede dar valores negativos y el directo sí. Sigue siendo un techo: el problema del hambre que mata más hombres afecta a los dos métodos por igual.
5. **1943–46 da 54.900 frente a 40.100,** por la misma razón y porque la razón de sexos no violenta de cada provincia queda donde la dejó la guerra. Es la cifra más incierta de la tabla.
6. **Con la tendencia nacional de preguerra de la razón de sexos,** en vez de su promedio, todo sube 3.000–5.000 por periodo, y el modelo ajusta peor (log-verosimilitud 564 frente a 587). Por eso la principal es sin tendencia.
7. **Los intervalos son demasiado estrechos** (±1,5 %). No incluyen la incertidumbre de los parámetros ni los sesgos de estructura, y la validación internacional mostró que los intervalos de este modelo cubren de menos fuera de los años con datos. Para la incertidumbre hay que seguir usando el ±7 % estadístico del script 84 y el rango razonable de la conclusión.

### Hambre o represión en 1940–42: la prueba por edad (script 91)

**La pregunta.** En 1940–42 el exceso de muertes de hombres (~95.000–98.000) supera con creces a la violencia registrada como tal (28.000–64.000). La diferencia puede ser hambre y tifus matando más hombres que mujeres, que el método lee como violencia, o represión registrada bajo otras causas. Las dos se distinguen por la edad: la violencia recae sobre todo en hombres jóvenes, y el hambre y las epidemias, en niños y viejos.

**Los datos.** Muertes por provincia, sexo y edad simple de 15 a 44 años, de 1933 a 1946. Las digitalizó la sesión de datos de España a partir de los anuarios del INE, y casi todas sus columnas cuadran con el total impreso. Son **provisionales**: falta la segunda lectura independiente. La base de preguerra es 1933 y 1935; 1934 queda fuera por la revolución de Asturias.

**El cálculo.** El mismo estimador, aplicado por separado a las muertes de 15–44 años y a las demás edades, cada uno con su propia razón de sexos de preguerra (1,054 y 1,053).

| Año | Exceso de hombres a 15–44 | En las demás edades | Total | % a 15–44 | Registradas como violentas |
|---|---|---|---|---|---|
| 1936 | 26.700 | 20.000 | 46.700 | 57 % | 39.600 |
| 1937 | 32.900 | 22.200 | 55.100 | 60 % | 44.400 |
| 1938 | 27.800 | 19.700 | 47.400 | 59 % | 38.300 |
| 1939 | 33.100 | 16.700 | 49.800 | 66 % | 36.300 |
| 1940 | 24.700 | 11.100 | 35.800 | 69 % | 23.200 |
| **1941** | 22.400 | **25.500** | 47.800 | **47 %** | 2.700 (solo homicidios) |
| 1942 | 12.400 | 2.500 | 14.900 | 84 % | 2.100 (solo homicidios) |
| 1943 | 9.200 | 0 | 9.100 | 100 % | — |
| 1944 | 10.800 | 1.100 | 11.800 | 91 % | — |
| 1945 | 7.800 | 100 | 7.900 | 99 % | — |
| 1946 | 8.500 | 6.700 | 15.100 | 56 % | — |
| **1940–42** | **59.500** | **39.000** | **98.500** | **60 %** | |

![Exceso de hombres por edad](../figures/09_international/spain_ages_15_44.png)

**Lo que muestra:**
1. **En la guerra, la violencia no cae toda en 15–44.** En 1936–38, cuando la violencia domina el exceso, solo el 57–60 % está en esas edades. El resto son víctimas mayores de 44 años y algo de mortalidad no violenta de la guerra. Esa proporción sirve de referencia para la posguerra.
2. **1941 es el único año de posguerra por debajo de esa referencia:** 47 %, con 25.500 muertes de hombres de más fuera de 15–44. Es el pico del hambre y del tifus. En 1940 y 1942 la proporción es igual o mayor que en la guerra (69 % y 84 %), y en 1943–45 casi todo el exceso está en 15–44.
3. **Separación de 1940–42.** Depende de qué parte de la violencia de posguerra caiga en 15–44:
   - **Si toda cayera en 15–44** (el perfil de 1943–45), la violencia sería 59.500 y el hambre 39.000.
   - **Si se repartiera como en la guerra** (60 % en 15–44), la violencia sería ~88.000 y el hambre ~10.000, casi todo en 1941.
   - **Rango: violencia de ~60.000–88.000, incluida la represión registrada bajo otras causas, y hambre de ~10.000–39.000.** Las dos cifras centrales razonables son ~65.000 y ~33.000.
4. **Incluso en el extremo bajo, la violencia de 1940–42 supera lo registrado como tal** (28.000–64.000). Hay represión registrada bajo otras causas, del orden de decenas de miles de muertes.
5. **Las provincias no son todas iguales.** En Madrid, Barcelona, Ciudad Real, Valencia y Oviedo, más del 55 % del exceso de 1940–42 está en 15–44. En Sevilla, Huelva y Badajoz, menos del 45 %, lo que apunta a un peso mayor del hambre de 1941 en el oeste andaluz y extremeño.
6. **El exceso sigue en 1943–46,** con ~8.000–11.000 muertes de hombres jóvenes de más al año: represión de posguerra, muertes en prisión e inscripciones tardías. Dentro de ese periodo, 1946 vuelve a tener exceso en las demás edades, que habría que revisar.

**Lo que este cálculo no separa:**
- **Las muertes de guerra inscritas tarde,** en 1939–41, son de soldados jóvenes y caen en 15–44. Son violencia, pero de la guerra, no de la posguerra.
- **El hambre en prisiones y campos de trabajo** también mata a hombres jóvenes y cae en 15–44. Es represión, pero no violencia directa.
- **Si el hambre mató más a los hombres jóvenes que a las mujeres jóvenes por otras razones,** como en Colombia, donde la razón de sexos de 15–44 se movió por otras causas, una parte del exceso de 15–44 sería hambre. En España el horizonte es corto (4–9 años desde la base), lo que limita ese sesgo.
- **Las causas de muerte por sexo,** que la sesión de datos está transcribiendo, dirán directamente cuánto exceso de 1941 fue tifus, diarreas y deficiencias de nutrición, y si el exceso masculino de posguerra se escondió en causas como enfermedades del corazón o mal definidas.

### ¿Las crisis de mortalidad suben la razón de sexos? (script 93)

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

1. **Separar hambre de represión oculta en 1940–42.** Hay una primera respuesta con las edades 15–44 (sección 4, script 91): ~60.000–88.000 violentas y ~10.000–39.000 de hambre. Falta:
   - **la segunda lectura independiente** de los datos por edad, que hoy son provisionales;
   - **separar las muertes de guerra inscritas tarde** de la represión de posguerra;
   - **las causas detalladas de 1940** (enfermedades por sexo) y la mortalidad en prisiones documentada en la literatura;
   - **el sur en 1941:** el script 93 descarta un efecto general del hambre sobre la razón de sexos. Falta saber si el exceso de hombres de Huelva, Badajoz, Cádiz y Sevilla es represión o hambre de los jornaleros. Las causas por sexo de 1941 (mal definidas, deficiencias de nutrición, tifus) pueden separarlo.
2. ~~Modelo de espacio de estados con las causas registradas como anclas.~~ Hecho en el script 87 (sección 4). Faltaría agregar al modelo las causas de 1933–35 y 1943–46, para que el ancla antes y después de la guerra sea un dato y no un supuesto. La sesión de datos de España puede transcribirlas.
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
- **1936–39:** se parece a los casos donde funciona, y las causas registradas lo confirman. Las ~193.000 muertes violentas estimadas superan en 22 % a las 158.700 registradas como violentas, y coinciden con ellas provincia por provincia (correlación 0,94). Ese 22 % es lo esperable por violencia nunca registrada como tal. También coinciden con Salas (194.700 en la suma comparable). El modelo de estados ocultos, con otros supuestos, da lo mismo: 194.000, y estima que el registro contiene cerca del 80 % de la violencia. El error estadístico es de solo ±7 % (183.000–210.000). Sumando el error de estructura que muestra la prueba ciega, el rango razonable es **160.000–240.000**: el piso es lo registrado como violento y el techo, el error de la prueba ciega.
- **1940–42:** las ~95.000 de H son un **techo**, y lo registrado como violento (28.000–64.000) un piso. La prueba por edad, con datos provisionales, separa las dos cosas. Un 60 % del exceso de hombres está en 15–44 años, como en los años de guerra. Eso da **~60.000–88.000 muertes violentas** (central ~65.000), incluida la represión registrada bajo otras causas y las muertes de guerra inscritas tarde, y **~10.000–39.000** de hambre y tifus (central ~33.000), sobre todo en 1941: el único año de posguerra en que el exceso cae menos en 15–44 que en la guerra.
- **El total del exceso,** violento más no violento, no depende de este supuesto. Es sólido: ~590.000 en 1936–42.

**En resumen:**
- El método funciona para España en la guerra: π validado, coincidencia con las causas registradas y con Salas, y un error de ±20 %.
- Para la posguerra, 1940–42, H es un límite superior. La violencia registrada como tal da el límite inferior.
- La prueba por edad sugiere que la mayor parte de la diferencia es violencia (~60.000–88.000 muertes, sobre todo hombres de 15–44) y no hambre (~10.000–39.000, concentrada en 1941). Queda confirmarlo con la segunda lectura de los datos por edad y separar las muertes de guerra inscritas tarde.
