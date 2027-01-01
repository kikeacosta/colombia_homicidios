# España 1936–1946: muertes violentas, hambre y exceso de mortalidad estimados con la razón de sexos de las defunciones

*Versión integrada, 15 de diciembre de 2026; contrastada con la literatura el 16 de diciembre ([revisión de literatura](revision_literatura_demografia_historica_espana.html)); scripts 83, 87, 91, 93, 96, 97 y 99 corridos de nuevo el 24 de diciembre con los datos corregidos (sección 2); **ajuste por inscripción tardía rehecho el 28 de diciembre con las causas detalladas de 1940–1961 (sección 4.4): baja la cifra de la guerra; el mismo día, R medido con las causas de 1939–40 (sección 6.8) y muertes en prisión por provincia (sección 6.9): la violencia de 1940–42 pasa de 61.000 a 65.000, un cambio pequeño porque dos correcciones se compensan; el 30 de diciembre, el hambre y la enfermedad se descuentan también en 1936–39 (sección 4.5): la violencia de esos años pasa de 193.000 a 181.000, y la de la guerra, de 235.000–265.000 a 225.000–255.000; con el error de esa cifra, el rango de la guerra es 220.000–260.000 (sección 4.4); el mismo día, una referencia de 1947–50 explica el exceso de 1943–46 (sección 6.11): su violencia pasa de 40.000–45.000 a 29.000. Con el hambre de 1946 y ese mismo cambio del nivel normal, la violencia de 1940–42 pasa de 65.000 a 60.000 (sección 6.12). El 31 de diciembre, las muertes de guerra inscritas tarde se reparten por provincia (sección 4.6) y el exceso no violento de cada provincia tiene en cuenta a los desplazados (sección 4.7); las cifras del país no cambian. El mismo día, las 57.662 ejecuciones "en zona nacional" de Salas se cotejan con las 22.641 ejecuciones judiciales de 1939–50 (sección 4.6), y mirar rubro por rubro lo inscrito en 1940–46 estrecha el rango de la guerra a 225.000–250.000, con 239.000 como valor central (sección 4.8). La forma del exceso con la edad respalda las 60.000 de 1940–42 y baja su extremo alto de 72.000 a 69.000 (sección 6.13), y las causas de los hombres jóvenes de más respaldan las 181.000 de 1936–39 (sección 4.9). El 1 de enero de 2027 se midió cuánto puede equivocarse el nivel normal de muertes de hombres jóvenes: las cifras finales casi no cambian, y el rango de la prueba por edad baja a 53.000–80.000 (secciones 6.3 y 6.14)**. Reúne todo el trabajo sobre España: scripts `code/79` a `99`, `113`, `118`, `119`, `132`, `134`, `135`, `139`, `140`, `141`, `142`, `143` y `149` (`intl_spain_*`) y la prueba ciega de `code/82`.*

## Cómo leer este documento

| Sección | Qué responde |
|---|---|
| Resumen | Las cifras principales en una página |
| 1. La pregunta | Qué se quiere medir y por qué es difícil |
| 2. Los datos | Qué se transcribió del INE, cómo se verificó y qué falta |
| 3. El método | La idea, la fórmula con un ejemplo numérico y sus extensiones |
| 4. La guerra, 1936–1939 | Estimaciones, incertidumbre, provincias, y los ajustes por inscripción tardía, hambre y desplazados |
| 5. Cinco pruebas del método | Literatura, causas registradas, bombardeos, segundo modelo y prueba ciega en cinco países |
| 6. La posguerra, 1940–1946 | Cómo se separó el hambre de la violencia |
| 7. Las cifras finales | Una tabla con la mejor estimación y su rango |
| 8. Límites y qué falta | Lo que el método no ve y los pasos pendientes |
| 9. Qué aporta este análisis | Lo que ya se sabía y los hallazgos nuevos |
| Anexo | Dónde está cada script, tabla y figura |

## Resumen

- **El exceso de muertes de 1936–1942 suma unas 590.000.** Se obtiene con solo las defunciones registradas por provincia, sexo y año (INE, 1926–1946), y coincide con las tres estimaciones publicadas (540.000–567.000).
- **En los años de registro 1936–1939 hubo unas 181.000 muertes violentas** (intervalo del 90 %: 178.000–185.000; rango razonable: 160.000–225.000). Antes dábamos 193.000: esa cifra contaba como violencia a hombres jóvenes que murieron de hambre y enfermedad (sección 4.5). Otra forma de medir lo oculto da 179.000–180.000 (sección 4.9). El resto del exceso de esos años, unas 180.000 muertes, es no violento: enfermedad, escasez y refugiados. La cifra cuenta las muertes **inscritas** en 1936–39, no las **ocurridas**: muchas muertes de la guerra se inscribieron después.
- **Con las inscripciones tardías, la violencia de la guerra sube a unas 239.000 (225.000–250.000)** (provisional; 205.000–290.000 con todos los errores). Al menos 42.600 muertes de guerra se inscribieron entre 1940 y 1961, 35.000 de ellas en 1940–46. A ellas se suma la mayoría de los homicidios inscritos en esos años, casi todos en provincias que fueron republicanas (sección 4.8). Lo que se suma a la guerra se resta de la posguerra, que queda en unas 39.000 muertes violentas en 1940–46 (25.000–55.000). La primera versión daba 280.000–300.000 a partir de Salas, pero esas inscripciones no aparecen en el registro.
- **La inscripción tardía se concentra en pocas provincias.** Diez reúnen el 65 %. En Jaén, Almería, Murcia y Alicante multiplica por 2,5 la violencia registrada de la guerra: de 6.500 a 16.400 muertes (sección 4.6).
- **Parte del exceso no violento de la retaguardia republicana eran refugiados.** En esas mismas cuatro provincias, cerca de un tercio se debe a que había más gente. En Madrid, la evacuación tapaba parte de la crisis: es donde más subió la mortalidad no violenta, un 42 % sobre lo esperado (sección 4.7).
- **El 88 % de esa violencia se inscribió como homicidio, guerra o ejecución:** 158.700 muertes de 1936–39. Otro 7 % está en muertes violentas de naturaleza desconocida y accidentes, y solo el 5 % (unas 9.500) quedó oculto en enfermedades. Estos porcentajes se refieren a la violencia **que dejó rastro en el registro**. Los estudios locales muestran que muchos asesinados nunca se inscribieron (en Sevilla, entre el 17 % y el 32 %). Esos no están en H, así que H es un piso donde hubo desapariciones masivas.
- **En los años de registro 1940–1942 hubo unas 60.000 muertes violentas** (intervalo del 90 %: 56.000–64.000; de 52.000 a 69.000 con otros supuestos sobre el hambre). La edad de los muertos es compatible con esa cifra, y si está equivocada, es más fácil que sea por exceso (sección 6.13). La versión anterior daba 65.000: tomaba como normal el nivel de muertes de antes de la guerra, que ya había subido (sección 6.12). Una parte son muertes de la guerra inscritas tarde (sección 4.4). Unas 52.000 figuran en el registro en causas violentas, y unas 8.000 están ocultas en enfermedades. Hubo además unas 45.000 muertes de hombres de más por hambre y enfermedad, la mayoría en 1941. El hambre tiene una huella por edad distinta de la de la violencia, y eso permite separarlas.
- **En 1943–1946 hubo unas 29.000 muertes violentas** (27.000–33.000), más de la mitad de la guerra e inscritas tarde. Antes dábamos 40.000–45.000 hombres de más, con 13.000–18.000 sin explicar. No eran violencia: la razón de sexos normal había cambiado, y 1946 fue otro año de hambre, con unos 10.000 hombres de más (sección 6.11).
- **El hambre mató más a los hombres jóvenes.** A los 15–44 años subió la mortalidad de los hombres 1,5 veces más que la de las mujeres (1,4–1,8), medido en 1939–40 en causas ligadas al hambre. El hambre de 1946 es compatible con ese valor (sección 6.12).
- **Cerca del 13 % de los hombres de más de 1940–42 murió en prisión** (unos 11.000 de 85.000), según lo que declararon las provincias; faltan algunas, como Málaga. No se suman a la violencia: ya están en las defunciones.
- **El suroeste es distinto.** En Cádiz, Sevilla, Málaga, Badajoz, Huelva y Córdoba la violencia es solo el 46 % del exceso de hombres de 1940–42, frente al 78 % en el resto del país. Los dos porcentajes sirven para comparar regiones, no para la cifra nacional (secciones 6.8 y 6.12). Ahí pesó más el hambre: también murieron de más las mujeres jóvenes.
- **Los bombardeos casi no cambian el total nacional** (+1,7 %), pero sí algunas provincias: Oviedo +15 %, Barcelona +9 %, Madrid +5 %.
- **El método funciona en las condiciones de la guerra.** En una prueba ciega en cinco países con causas de muerte conocidas acierta cuando la violencia sube de golpe y está cerca del periodo base: error de 0–25 %. Falla cuando la mortalidad no violenta cambia su composición por sexo, como con el COVID o el envejecimiento.

## 1. La pregunta

**Qué se quiere medir.** Cuántas personas murieron por violencia en España en la guerra civil y la posguerra, en cada provincia y cada año, y cuántas murieron por hambre y enfermedad.

**Por qué es difícil.** La fuente natural es la causa de muerte inscrita en el registro civil. Pero el registro no inscribió todas las muertes violentas, ni las inscribió siempre como violentas. Un fusilado podía quedar como "hemorragia cerebral" o "anemia aguda por hemorragia", o no quedar. La investigación local lo confirma: en Sevilla solo el 32 % de los asesinados por los sublevados llegó al registro entre 1936 y 2006, y apenas unos 370 de más de 10.000 se inscribieron en 1936 (García Márquez, 2012). Espinosa (2008) estima que entre el 30 % y el 50 % de las muertes irregulares llegó a los libros de defunciones. Las cifras basadas en la causa inscrita son, por eso, pisos.

**La alternativa.** El sexo de los muertos sí queda siempre registrado, aunque la causa esté mal. La violencia de la guerra mató sobre todo a hombres, y las demás causas matan a hombres y mujeres en una proporción muy estable. Si en una provincia mueren muchos más hombres que los que "corresponden" según las mujeres, ese sobrante mide la violencia, sin depender de la causa inscrita.

## 2. Los datos

Todos salen de los anuarios estadísticos del INE, transcritos en este proyecto. La sesión de datos de España transcribe; este documento solo los usa.

| Datos | Años | Nivel | Verificación | Estado |
|---|---|---|---|---|
| Defunciones por sexo | 1926–1946 | Provincia | Hombres + mujeres = total; suma de provincias = total impreso | Completo |
| Causas violentas por sexo (homicidio, guerra, ejecuciones) | 1933–1940 | Provincia | Las provincias suman el total impreso en las 120 columnas | Completo |
| 18 grupos de causas por sexo | 1933–46 | Provincia | ~1.090 de ~1.100 columnas cuadran; las demás son erratas de la fuente | Completo |
| Causa (43–44 rubros), sexo y grupo de edad | 1933 y 1935–50 | Nacional | 46–48 de 48 columnas por año cuadran | Completo |
| Edad simple 15–44 por sexo | 1933–1946 | Provincia | Leída dos veces a ciegas: las lecturas difieren en 19 de 42.000 celdas, y en las 19 la imagen dio la razón a la segunda; otras 6 celdas se corrigieron después | Completo |
| Muertes de guerra y ejecuciones (lista detallada) | 1941–1950 | Nacional | Los 36 rubros suman el total impreso | Completo |
| Causas violentas por sexo y edad (INE y OMS) | 1951–1979 | Nacional | 1951–53 idénticas en las dos fuentes | Completo; aquí se usa la guerra hasta 1961 |
| Muertes en prisión | 1933–1950 | Provincia | Las provincias suman el total impreso | Completo (sección 6.9) |
| Causa, sexo y grupo de edad (tabla XXIII) | 1933–1940 | Provincia | Las 43 causas suman todas las muertes en las 13.400 celdas | Completo (secciones 5.1, 6.8 y 6.9) |

![Datos de España disponibles](../figures/09_international/spain_data_availability.png)

**Dos detalles que importan:**
- **Las defunciones son por año de registro, no de muerte.** Muchas muertes de la guerra se inscribieron tarde, en 1939–41 y otra vez en 1943–44. Una parte de la "posguerra" es guerra inscrita tarde.
- **La lista de causas cambia en 1941.** Por provincia, las muertes de guerra y las ejecuciones quedan desde entonces dentro de "otras muertes violentas o accidentales". Solo la lista detallada nacional las separa.

**Correcciones de diciembre de 2026.** Al cotejar los datos con otras tablas del INE se corrigieron 70 celdas de los grupos de causas, 6 de las edades 15–44 y 2 de las causas violentas de 1940, y se añadió una rúbrica que faltaba en 1934. Casi todas mueven unas pocas muertes; las mayores, 90 en Cáceres y 90 en Palencia en 1942, se compensan. Con los datos corregidos, los totales nacionales de violencia cambian en menos de 25 muertes por periodo, y ninguna cifra de este informe cambia al redondear.

**Ya transcrito y todavía sin usar en los cálculos:** las edades de más de 59 años por provincia (1933–50), casi todas las 44 causas por provincia (1941–50), casi toda la lista de 200 causas (1941–46), la población por provincia, sexo y edad de los censos de 1930 y 1940, los nacimientos (1933–46) y las muertes por mes (1926–40).

**Qué falta:** la causa por edad y provincia en 1941–42, que no se encontró en los anuarios. Es justo el periodo del hambre.

![Razón de sexos de las defunciones por provincia, 1936-1942](../figures/09_international/spain_deaths_province_sex_1936-1942.png)

## 3. El método

### 3.1 La idea, con un ejemplo

En años de paz, en cada provincia, mueren unos pocos hombres más que mujeres, en una proporción casi fija. Esa proporción es la **razón de sexos de preguerra**, ρ. Se mide en 1926–35. En Badajoz es 1,110: por cada 100 mujeres muertas mueren 111 hombres.

En la guerra, las muertes de una provincia se pueden partir en dos:
- las **no violentas**, que siguen repartiéndose entre los sexos como en paz (ρ);
- las **violentas** (H), de las que una proporción π son hombres. Las causas registradas dan π = 0,93–0,97; se usa π = 0,95.

Con esas dos partes, las muertes de hombres y de mujeres cumplen una identidad contable, y de ella se despeja H:

> **H = (hombres − ρ · mujeres) / (π − ρ · (1 − π))**

- El numerador son los hombres que murieron por encima de lo que "corresponde" según las mujeres.
- El denominador corrige por dos cosas: no todas las víctimas son hombres (π < 1), y las mujeres víctimas también entran en "mujeres".

**Ejemplo: Badajoz, 1936.**

| Paso | Cálculo | Resultado |
|---|---|---|
| Muertes registradas | 7.345 hombres y 5.863 mujeres | |
| Hombres esperados según las mujeres | 1,110 × 5.863 | 6.510 |
| Hombres de más (numerador) | 7.345 − 6.510 | 835 |
| Denominador | 0,95 − 1,110 × 0,05 | 0,894 |
| **Muertes violentas, H** | 835 / 0,894 | **933** |

Son 933 muertes violentas en Badajoz en 1936, el año de la matanza de agosto. La cifra no usa ninguna causa de muerte.

**El exceso total y su parte no violenta.** Las muertes esperadas de cada provincia son el nivel de 1926–35 proyectado con la tendencia nacional de preguerra (−1,16 % al año). El exceso es registradas − esperadas, y la parte no violenta es exceso − H. En Badajoz 1936 se esperaban 11.707 muertes y se registraron 13.208: un exceso de 1.501, de las que 933 son violentas y 568 no violentas.

H no depende de las muertes esperadas, solo de ρ y π. Por eso es más sólida que la parte no violenta, que depende de la tendencia supuesta.

![Exceso de muertes de hombres por provincia](../figures/09_international/spain_excess_male_deaths.png)

### 3.2 Los supuestos, y cómo se pone a prueba cada uno

| Supuesto | Qué pasa si falla | Cómo se probó | Sección |
|---|---|---|---|
| π = 0,95: el 95 % de las víctimas son hombres | Si los bombardeos matan mujeres, H se queda corto | Causas registradas (0,93–0,97); corrección con las mujeres víctimas registradas | 5.2, 5.3 |
| ρ se queda en su nivel de preguerra | Si una crisis mata proporcionalmente más hombres, H cuenta esas muertes como violencia | Crisis donde no hay violencia; edades; causas; causas por edad | 4.5 y 6 |
| Las muertes se registran | Las muertes nunca inscritas no se ven | Comparación con la literatura | 5.1, 8 |
| El periodo base sirve de referencia | Lejos de la base, la composición por sexo cambia | Prueba ciega en cinco países; referencia posterior, 1947–50; cuánto se mueve la razón de sexos en plazos iguales en cinco países | 5.5, 6.11 y 6.14 |

### 3.3 Las extensiones

El estimador básico se amplió de cuatro maneras, cada una en su script:

1. **Mujeres víctimas tomadas del registro (script 85).** En vez de suponer π, se usan las mujeres muertas violentamente que inscribió el registro. Así se cuentan bien los bombardeos y los asedios (sección 5.3).
2. **Modelo de estados ocultos (script 87).** El mismo modelo que se usa en Colombia: sigue la violencia y la razón de sexos no violenta de cada provincia como cantidades que cambian en el tiempo, y usa las causas registradas como piso. Da intervalos y estima qué parte de la violencia contiene el registro (sección 5.4).
3. **El mismo cálculo por edad (script 91) y por causa (scripts 93, 96, 97, 99, 118 y 132).** La violencia mata hombres jóvenes y el hambre mata viejos y también mujeres. Repetir el cálculo dentro de cada edad y cada causa separa las dos cosas (secciones 4.5 y 6).
4. **Incertidumbre (script 84).** Una simulación de 2.000 repeticiones con todas las fuentes de error medibles (sección 4.2).

## 4. La guerra, 1936–1939

### 4.1 Estimaciones

| Periodo | Exceso total | Violentas (H), π = 0,95 | H con π = 0,90 | No violentas |
|---|---|---|---|---|
| 1936–39 | 360.000 | 193.500 | 219.000 | 166.000 (151.000*) |
| 1940–42 | 228.000 | 95.000 | 107.000 | 133.000 (116.000*) |
| 1943–46 | 6.000 | 40.000 | 45.000 | −35.000 |

*Con la tendencia propia de cada provincia, en lugar de la nacional.*

La tabla da el estimador básico, antes de separar el hambre. Al separarla, la violencia de 1936–39 baja a 181.000 (sección 4.5) y la de 1940–42, a 60.000 (sección 6.12).

### 4.2 Incertidumbre (script 84)

La simulación repite 2.000 veces el cálculo completo, cambiando en cada repetición:
- la razón de sexos de preguerra de cada provincia, dentro de su error;
- su variación de un año a otro, con choques comunes a todas las provincias y choques propios;
- una posible deriva de esa razón, entre cero y la tendencia de preguerra (−0,1 % anual);
- π, entre 0,92 y 0,98;
- las muertes esperadas: tendencia nacional o propia, error de los coeficientes y ruido anual.

| Periodo | Violentas (H) | Exceso total | No violentas |
|---|---|---|---|
| 1936–39 | 196.000 (183.000–210.000) | 350.000 (325.000–375.000) | 154.000 (124.000–181.000) |
| 1940–42 | 98.000 (90.000–107.000) | 217.000 (191.000–242.000) | 119.000 (90.000–145.000) |
| 1943–46 | 45.000 (38.000–53.000) | −12.000 (−54.000 a +24.000) | −57.000 (−100.000 a −20.000) |

*Mediana e intervalo del 90 %.*

![Incertidumbre por año](../figures/09_international/spain_uncertainty.png)

**Cómo leerla:**
1. **El error estadístico de H es pequeño:** ±7 % a nivel nacional, ±7–11 % en las provincias con más violencia. Por ejemplo, Madrid: 23.200, entre 21.500 y 25.000.
2. **El exceso total y la parte no violenta son más inciertos,** ±7–20 %, porque dependen de la tendencia esperada.
3. **La línea base pasa una prueba:** estimada solo con años de paz, deja el exceso de 1943–46 en torno a cero sin forzarlo.
4. **Lo que más pesa no está en la simulación:** los errores de estructura, como el hambre que mata más hombres o las muertes nunca registradas. La prueba ciega (sección 5.5) los pone en torno a ±25 %. Por eso el rango razonable de 1936–39, ya descontada el hambre (sección 4.5), es **160.000–225.000**: el piso es lo inscrito como violento, y el techo, el error de la prueba ciega sobre 181.000.

### 4.3 Provincias

- **Mayormente violento en 1936–39:** Oviedo, Zaragoza, Vizcaya, Málaga y Badajoz (70–92 % del exceso).
- **Mayormente no violento:** Jaén, Almería, Murcia y Alicante (10–26 % violento). Es la retaguardia republicana, con refugiados y escasez. En parte es también retraso del registro: ahí se inscribieron tarde unas 9.900 muertes de guerra (sección 4.6). Con la población desplazada, la parte violenta es el 13–33 % (sección 4.7).

![División del exceso](../figures/09_international/spain_excess_split.png)

![Mapa de muertes violentas, 1936-1939](../figures/09_international/maps/map_spain_1936-1939.png)

### 4.4 El segundo ajuste: la inscripción tardía (provisional, script 113)

**El problema.** Los anuarios cuentan las defunciones por año de **registro**. Muchas muertes de la guerra se inscribieron después: en 1939–41, en 1943–44 (un decreto de noviembre de 1936 exigía esperar cinco años para inscribir a un desaparecido como muerto), en los años cincuenta y en 1978–82. Esas muertes no están en el H de 1936–39. Las inscritas en 1940–46 están en el H de la posguerra; las inscritas después de 1946 no están en el H de ningún año.

**El ajuste.** Si L(t) son las muertes de la guerra inscritas en el año t:

> **Violencia de la guerra = violencia registrada en 1936–39 + L(1940–46) + L(después de 1946)**
>
> **Violencia de la posguerra = violencia registrada en 1940–46 + oculta en enfermedades − L(1940–46)**

La violencia registrada en 1936–39 es de 181.000, ya sin el hambre (sección 4.5). Restar L de la posguerra es obligatorio: si no, esas muertes se cuentan dos veces.

**Lo que ahora se ve.** La lista detallada de causas del INE, ya transcrita hasta 1953, y los datos de la OMS hasta 1979 separan las muertes de guerra y las ejecuciones. El propio INE advierte que esos rubros llevan "inscripciones diferidas".

| Años de registro | Muertes de guerra | Ejecuciones judiciales |
|---|---|---|
| 1940 | 7.700 | 6.700 |
| 1941–42 | 10.800 | 4.900 |
| 1943–46 | 16.500 | 2.400 |
| **1940–46** | **35.000** | **14.000** |
| 1947–50 | 5.300 | 300 |
| 1951–61 | 2.300 | no se separan del homicidio |
| **Total desde 1940** | **42.600** | |

![Muertes de guerra y ejecuciones inscritas después de la guerra](../figures/09_international/spain_late_registration.png)

- **Hay un segundo pico en 1944** (6.000 muertes de guerra, frente a 4.000 en 1942 y en 1943). Encaja con el plazo de cinco años para los desaparecidos.
- **La inscripción se apaga después de 1946.** Desde 1947 suman unas 7.600, y casi ninguna desde 1960. La versión anterior de este informe suponía entre 29.500 y 100.500 después de 1946: los datos no lo respaldan.
- **1951 y 1952 tienen solo 13 cada uno,** y 1953 vuelve a 395. La causa de esa caída no se conoce; si es un hueco, faltan unas 700.

**Los dos extremos.** Lo registrado como violento en 1940–46 suma 78.800 (51.900 en 1940–42 y 26.800 en 1943–46), y hay otras 10.900 ocultas en enfermedades: 8.300 en 1940–42 (sección 6.12) y 2.600 en 1943–46 (sección 6.11). La pregunta es cuántas de las 78.800 son de la guerra:

| | L (1940–46) | L (después de 1946) | Violencia de la guerra | Violencia de la posguerra |
|---|---|---|---|---|
| **Mínimo:** solo lo inscrito como muerte de guerra | 35.000 | 7.600 | **224.000** | **55.000** |
| **Máximo:** todo lo violento menos las ejecuciones judiciales | 64.800 | 7.600 | **253.000** | **25.000** |
| Techo aritmético: toda la violencia registrada es de la guerra | 78.800 | 7.600 | 267.000 | 11.000 |

Según la regla de reparto, quedan 224.000–253.000 en la guerra y 25.000–55.000 en la posguerra (1940–46). Los dos extremos van unidos: lo que gana la guerra lo pierde la posguerra, y la suma es siempre 278.000. No es un intervalo estadístico, sino el resultado de dos reglas de reparto.

**El rango completo.** A las dos reglas hay que sumarles el error de las 181.000 muertes de 1936–39:

| Violencia de la guerra | Desde | Hasta |
|---|---|---|
| Solo las dos reglas de reparto | 224.000 | 253.000 |
| **Más el intervalo del 90 % de 1936–39** (178.000–185.000) | **220.000** | **258.000** |
| Más el rango razonable de 1936–39 (160.000–225.000) | 201.000 | 299.000 |

Rango con estas dos reglas: **220.000–260.000, y 200.000–300.000 con todos los errores conocidos**. La sección 4.8 lo estrecha a 225.000–250.000 mirando cada rubro. *Ejemplo:* el piso es lo registrado como violento en 1936–39 más lo inscrito después como muerte de guerra, 158.700 + 42.600 = 201.300. El techo suma el error de la prueba ciega (25 %) y el máximo de inscripciones tardías: 181.100 × 1,25 + 72.400 = 298.700. Son sumas de extremos, así que los bordes son poco probables. Ninguno incluye las muertes nunca inscritas.

La posguerra tiene el mismo problema. Con el intervalo del 90 % de 1940–42 y el rango de 1943–46, las 25.000–55.000 pasan a 18.000–62.000; con los otros valores de R (sección 6.12), a 14.000–70.000.

- **Por qué el mínimo puede quedarse corto.** Una muerte de la guerra inscrita tarde pudo anotarse como homicidio (13.800 en 1940–46), como ejecución de civiles por los ejércitos (2.100 en 1940) o como accidente.
- **Por qué podría estar algo alto.** Las muertes de militares de 1941–43 pueden incluir a los de la División Azul en Rusia, que el INE no separa.
- **Por qué el máximo es generoso.** Trata como posguerra solo las ejecuciones judiciales y lo oculto en enfermedades. El techo aritmético no es creíble: exigiría que en 1940–46 no se inscribiera ninguna ejecución de posguerra. Tampoco es seguro lo contrario, porque parte de las ejecuciones también son inscripciones diferidas.
- **La literatura es compatible.** Da para 1940–46 unas 25.000–55.000: ejecuciones hasta 1945, unas 20.000 muertes en prisión y 2.000–4.000 de la guerrilla. Es casi el mismo rango, y esta vez sale del registro.

**Qué cambia frente a las versiones anteriores.** El 28 de diciembre la guerra quedó en 235.000–265.000. Descontar el hambre la baja en 12.000, e incluir el error de 1936–39 ensancha el rango. La primera versión daba 280.000–300.000, porque L se tomaba de Salas por diferencia: 266.900 muertes violentas por año de ocurrencia (frente 136.913, ejecuciones en zona nacional 57.662 y en zona republicana 72.344) menos las 158.700 inscritas en 1936–39, es decir, 108.200 tardías. **Esas 108.200 no caben en el registro:** el máximo da 72.400, y ni el techo aritmético pasa de 86.300. Faltan entre 22.000 y 66.000. Posibles razones:

1. **Salas puede tener de más en la zona republicana.** Sus 72.344 ejecuciones superan en 17.000–23.000 los recuentos nominales recientes (49.000–55.000).
2. **Salas pudo contar como guerra otras causas.** Por ejemplo, las 7.900 muertes "de naturaleza desconocida" de 1936–39, que no están en las 158.700.
3. **Salas casi seguro cuenta como de la guerra ejecuciones de posguerra** (sección 4.6). Sin las 14.300 ejecuciones judiciales inscritas en 1940–50, las tardías bajan de 108.200 a unas 93.900. Aun así pasan del máximo, y faltan entre 21.500 y 51.300.
4. **Parte se inscribió con otra causa** que ni él ni nosotros vemos.

La sección 4.6 localiza la diferencia: está sobre todo en las ejecuciones, no en las muertes de guerra. Resolverla exige el libro de Salas.

**Lo que ningún ajuste ve.** Las muertes de la guerra nunca inscritas, y las inscritas tarde con causa falsa después de 1942. Por eso la cifra de la guerra es conservadora. Las 13.000–18.000 muertes de hombres de más de 1943–46 que antes quedaban fuera ya están explicadas, y casi ninguna es violencia (sección 6.11).

**Qué falta para que no sea provisional.** Medir directamente cuántas muertes se inscribieron tarde. El reparto por provincia ya está estimado (sección 4.6), y también cuántos homicidios y ejecuciones de 1940–46 eran de la guerra (sección 4.8). Una muestra de libros del Registro Civil, con fecha de muerte y de inscripción, lo mediría directamente.

**Consecuencia para la comparación con Salas (sección 5.1).** Los 194.700 de Salas (frente y ejecuciones en zona nacional, por año de ocurrencia, con inscripciones tardías, sin causas falsas) y nuestros 193.500 (toda la violencia, por año de registro 1936–39, con causas falsas) **no miden lo mismo**. Que coincidan en el total es en parte casualidad: las causas falsas y el hambre que H añade se compensan con las inscripciones tardías que Salas añade. Sin el hambre, nuestra cifra es de 181.000. La correlación entre provincias (0,93) sí es informativa, porque las dos series reflejan dónde hubo violencia.

### 4.5 El tercer ajuste: hambre y enfermedad (script 132)

**El problema.** El estimador básico cuenta como violencia todo exceso de hombres. En 1940–42 eso incluye hambre, y la sección 6 la separa. En 1937–39 pasa lo mismo a menor escala: las muertes por enfermedad subieron, y más entre los hombres jóvenes.

**El cálculo.** Es el de la sección 6.8. R dice cuántas veces más subió la mortalidad de los hombres de 15–44 años que la de las mujeres, en causas ligadas al hambre. Lo que R no explica se cuenta como violencia oculta. Hay una ventaja frente a 1940–42: la tabla de causa, sexo y edad cubre estos años, así que R se mide en 1937–39 y no hay que traerlo de otro periodo.

**Ejemplo, 15–44 años, 1937–39 juntos.** En las causas ligadas al hambre murieron un 38,8 % más de hombres de lo esperado y un 18,9 % más de mujeres. R = 38,8 / 18,9 = **2,05** (1,8–2,4).

| Año | Estimador básico | Registrada en causas violentas | Oculta en enfermedades | **Violencia** | Hambre, enfermedad y otras causas |
|---|---|---|---|---|---|
| 1936 | 45.600 | 41.000 | 2.900 | **43.900** | 3.100 |
| 1937 | 53.600 | 47.800 | 3.300 | **51.100** | 4.000 |
| 1938 | 45.900 | 40.300 | 1.600 | **41.900** | 7.700 |
| 1939 | 48.400 | 42.400 | 1.700 | **44.100** | 7.500 |
| **1936–39** | **193.500** | **171.600** | **9.500** | **181.100** | **22.300** |

*Lo registrado, lo oculto y el hambre suman 203.400 y no 193.500, porque aquí cada edad se compara con su propia razón de sexos, como en la sección 6. "Registrada en causas violentas" es el exceso de hombres en todos los rubros violentos, accidentes incluidos.*

![El hambre dentro del exceso de hombres de 1936–39](../figures/09_international/spain_hunger_war_years.png)

**Lo que muestra:**
1. **La violencia de 1936–39 baja de 193.000 a 181.000** (intervalo del 90 %: 178.000–185.000). Es un 6 % menos. En 1940–42 el mismo paso quitaba un tercio.
2. **El hambre y la enfermedad pesan sobre todo en 1938 y 1939,** con unos 7.500 hombres de más cada año.
3. **La cifra depende poco de los supuestos.** Con R medido en otras causas, en 1939–40 o con otras muertes esperadas, queda entre 176.000 y 188.000. Sin violencia oculta sería de 172.000. Si el hambre hubiera afectado igual a hombres y mujeres (R = 1), de 198.000.
4. **Casi toda la violencia está en causas violentas.** El 88 % (158.700) figura como homicidio, guerra o ejecución. Otro 7 % (unas 13.000) está en los demás rubros violentos: muertes de naturaleza desconocida y accidentes. Solo el 5 % quedó oculto en enfermedades, frente al 14 % en 1940–42.

**Límites:**
- **Soldados enfermos.** Los que murieron de tifus o tuberculosis suben R y salen de la violencia junto con el hambre. Es lo correcto si se cuentan muertes violentas, pero también son muertes de la guerra. La sección 4.9 calcula cuántos fueron: unos 12.400, con los presos.
- **1936.** Las mujeres de 15–44 murieron menos de lo esperado, así que no hay hambre que medir. Se supone que los hombres habrían bajado igual. Si no hubieran bajado, la violencia sería de 178.000.
- **Accidentes.** Si las 13.000 de los demás rubros violentos fueran accidentes de verdad, quedarían 168.000.
- **Muertes sin edad.** Unos 3.300 hombres de más de edad desconocida, en causas no violentas, se cuentan como hambre y otras causas. Alguno pudo ser una víctima sin identificar.
- **Provincias.** El cálculo por provincia suma casi lo mismo (180.300) y las ordena igual que el básico (correlación de rangos 0,97), pero es inestable: Oviedo baja un 43 % y Madrid sube un 19 %. Para las provincias se mantienen el estimador básico y el modelo de estados ocultos, sabiendo que incluyen algo de hambre.

### 4.6 La inscripción tardía por provincia (script 139)

**El problema.** Las muertes de guerra se imprimen por provincia solo hasta 1940. En 1941–50 están dentro de "otras muertes violentas o accidentales", junto con las ejecuciones y los accidentes. Para el país entero, en cambio, se conoce cada parte.

**El cálculo.** El reparto de los accidentes entre provincias casi no cambia: la correlación entre 1933–35 y 1948–50 es de 0,96. Así se puede calcular cuántos accidentes tocan a cada provincia. Lo que sobra son muertes de guerra y ejecuciones, y tiene que sumar el total nacional conocido. Las ejecuciones se separan con su reparto de 1940, que es un dato.

En 1947–50 ya quedan pocas muertes de guerra y no se distinguen de los accidentes. Esos años, y los de 1951–61, llevan el reparto de los años anteriores.

**Prueba ciega.** En 1939 y 1940 las muertes de guerra y las ejecuciones por provincia se conocen. Se mezclaron con los accidentes, como en 1941, y se volvieron a estimar:

| Muertes asignadas a la provincia equivocada | 1939 | 1940 |
|---|---|---|
| Con el peso que tenían en 1941–42 | 19 % | 16 % |
| Con el peso que tenían en 1943–46 | 22 % | 19 % |
| Si se repartieran por igual entre las 50 provincias | 45 % | 45 % |

Separar ejecuciones y muertes de guerra es más difícil: el 28 % de las ejecuciones queda en la provincia equivocada.

**Las provincias con más muertes de guerra inscritas tarde:**

| Provincia | Inscritas tarde (intervalo del 90 %) | Violencia registrada en 1936–39 | Suma: piso de la violencia de la guerra | Aumento |
|---|---|---|---|---|
| Barcelona | 6.000 (1.400–8.700) | 10.200 | 16.200 | 59 % |
| Murcia | 3.300 (2.200–3.800) | 1.900 | 5.300 | 170 % |
| Madrid | 3.300 (400–4.800) | 28.200 | 31.500 | 12 % |
| Jaén | 2.900 (1.400–3.600) | 2.300 | 5.300 | 126 % |
| Badajoz | 2.900 (1.400–3.700) | 6.100 | 9.000 | 47 % |
| Alicante | 2.200 (1.300–2.600) | 1.400 | 3.600 | 154 % |
| Córdoba | 2.200 (500–3.100) | 5.700 | 7.800 | 38 % |
| Toledo | 1.900 (700–2.400) | 5.100 | 7.000 | 37 % |
| Sevilla | 1.700 (200–2.900) | 1.700 | 3.400 | 99 % |
| Almería | 1.400 (800–1.600) | 800 | 2.200 | 172 % |
| Las otras 40 | 14.900 | 95.100 | 110.000 | 16 % |
| **España** | **42.600** | **158.700** | **201.300** | **27 %** |

*Es la regla mínima de la sección 4.4: solo lo inscrito como muerte de guerra. La tabla `intl_spain_late_registration_provinces.csv` trae las 50 provincias, la regla máxima y la cifra con la violencia oculta. La provincia es la de inscripción, que puede no ser la de la muerte.*

![Muertes de guerra inscritas tarde, por provincia](../figures/09_international/spain_late_registration_provinces.png)

**Lo que muestra:**
1. **La inscripción tardía está muy concentrada.** Diez provincias reúnen el 65 %. En 26 hay menos de 300 muertes en cada una.
2. **Cambia sobre todo la retaguardia republicana.** En Jaén, Almería, Murcia y Alicante, el registro de 1936–39 tenía 6.500 muertes violentas; con las tardías son 16.400. Parte de lo que allí parecía poca violencia era retraso del registro.
3. **El orden general apenas cambia:** la correlación entre provincias antes y después es de 0,98.
4. **Salas llega a un reparto parecido.** Sus heridas de guerra por provincia, menos las inscritas en 1936–39, dan sus tardías: la correlación con las nuestras es de 0,85. Al sumarlas, 29 provincias quedan a menos de un 25 % de su cifra; sin ellas, 9. Salas usa la misma fuente, así que esto apoya el reparto, no el registro.

**Dónde está la diferencia con Salas.** Separar sus dos partidas la localiza:

| | Salas | Registradas en 1936–39 | Registradas después | Sin encontrar |
|---|---|---|---|---|
| Heridas de guerra | 136.900 | 81.300 | 42.600 | 13.000 |
| Ejecuciones y homicidios | 130.000 | 77.400 | 29.900, como máximo | 22.700, como mínimo |

- **Las muertes de guerra casi cuadran:** el registro tiene el 91 % de las de Salas.
- **Las ejecuciones no.** Faltan 22.700 aunque se cuenten como de la guerra todos los homicidios y ejecuciones de 1940–46, incluidas las de posguerra. Contando solo lo inscrito en 1936–39, faltan 52.600.
- **Las ejecuciones "en zona nacional" de Salas casi seguro incluyen las de posguerra.** Lo indican el total del país y el reparto por provincia.
  - *El total.* Salas contó 22.641 ejecuciones judiciales en 1939–50, según [Miguel Platón](https://www.revueconflits.com/entretien-avec-miguel-platon-auteur-de-la-repression-de-lapres-guerre-en-espagne/). La serie del INE que usamos suma exactamente 22.641. Si se restan de sus 57.662, quedan 35.021, casi las 35.500 que la otra versión de sus tablas da para la guerra.
  - *Las provincias.* Atribuye a la "zona nacional" 15.400 en las 14 provincias que fueron republicanas hasta 1938–39. En ellas el registro tiene 6.200 ejecuciones judiciales en 1939 y 9.700 en 1940–46: 15.900 en total. También cuadra provincia por provincia (correlación de 0,95). Por ejemplo, Madrid tiene 2.488 según Salas y 2.536 en el registro de 1939–46, de las que solo 784 son de 1939.
  - *Lo que no está cerrado.* Es una deducción, no una lectura del libro. Un artículo de Wikipedia en español ("Represión en la zona sublevada") presenta las de posguerra como añadidas a las 57.662, no incluidas. Y Salas avisaba, según Platón, de que muchas de esas 22.641 eran de la guerra, inscritas tarde.
- **Entonces las 108.200 muertes "tardías" no son todas de la guerra.** Sin las 14.300 ejecuciones judiciales inscritas en 1940–50 bajan a unas 93.900. Las 8.300 de 1939 no cambian la cuenta, porque están en los dos lados.
- **Eso no reduce lo que falta como mínimo.** Las 22.700 ya daban por encontradas las ejecuciones de posguerra. Sin ellas en ninguno de los dos lados, siguen faltando al menos 22.400.
- **Lo que falta puede estar en la zona republicana.** Ahí Salas da 72.344 ejecuciones, 23.100 más que los recuentos nominales (49.272). Es casi lo mismo que falta, pero no prueba que sea la causa. Es lo primero que hay que mirar en el libro.

**Límites:**
- **Los intervalos son anchos.** Sirven para ver dónde se concentra la inscripción tardía, no para dar cifras exactas de una provincia. En diez provincias lo que se deduce de Salas queda fuera del intervalo, entre ellas Madrid, Zaragoza, Valencia y Badajoz.
- **Un accidente grande o una ejecución pueden contarse como muerte de guerra** si cambiaron el reparto habitual de la provincia.
- **El reparto de 1947–61 es un supuesto,** aunque son solo 7.600 muertes.

### 4.7 Los desplazados por provincia (script 140)

**El problema.** Las muertes esperadas de cada provincia suponen la población de antes de la guerra. Pero mucha gente huyó de unas provincias a otras. Donde llegó, parte del exceso es solo que había más personas. Donde se fue, o donde el frente cortó el registro, parte del exceso queda escondido. No hay ninguna tabla de población por provincia durante la guerra.

**El cálculo.** Dos series del INE siguen a la población y casi no se parecen entre sí:
- **Las muertes por cáncer.** En el país apenas cambiaron: entre 16.400 y 16.900 al año de 1933 a 1940. Si en una provincia suben, es que hay más gente.
- **Los nacimientos,** que siguen a las mujeres jóvenes presentes.

El índice de población es la media de las dos, comparada con 1933–35 y con el país, y acercada a 1 según el ruido de cada año. Con él se corrigen las muertes esperadas de 1936–38. La suma del país no cambia: la gente se mueve, no desaparece.

*Ejemplo, Jaén, 1937–38.* Comparados con el país, el cáncer sube un 31 % y los nacimientos, un 28 % en 1937 y un 20 % en 1938. El índice da un 24 % más de población. En 1936–39 las muertes esperadas pasan de 47.900 a 53.900, y el exceso no violento baja de 20.000 a **14.000**.

| 1936–39 | Violencia | Exceso no violento, antes | **Con la población desplazada** (90 %) | Exceso no violento sobre lo esperado |
|---|---|---|---|---|
| Jaén, Almería, Murcia y Alicante | 9.300 | 47.600 | **32.700** (29.600–35.700) | 33 % → 20 % |
| Las cuatro anteriores más Albacete, Ciudad Real, Cuenca y Valencia | 26.600 | 83.800 | **56.600** (52.600–60.500) | 29 % → 18 % |
| Toledo, Teruel, Huesca y Guadalajara | 17.500 | −15.000 | **100** (−1.000 a 1.100) | −20 % → 0 % |
| Madrid | 23.000 | 27.900 | **33.600** (30.900–36.400) | 32 % → 42 % |
| Barcelona | 13.000 | 35.400 | **35.500** (32.000–38.700) | 37 % → 37 % |

*Violencia: estimador básico de cada provincia, sin descontar el hambre.*

![Exceso no violento con y sin la población desplazada](../figures/09_international/spain_displaced_provinces.png)

**Lo que muestra:**
1. **En la retaguardia republicana, cerca de un tercio del exceso no violento era más gente.** Los otros dos tercios son mortalidad más alta de verdad. Siguen siendo provincias sobre todo no violentas: la violencia es el 13–33 % del exceso, en lugar del 10–26 %.
2. **En Madrid pasa lo contrario.** La evacuación tapaba parte de la crisis: con menos población murieron un 42 % más de lo esperado por causas no violentas. Es la provincia donde más subió esa mortalidad, seguida de Barcelona.
3. **Donde el frente partió la provincia, faltaba población.** En 1937–38 el registro de Toledo, Huesca y Teruel cubría entre el 58 % y el 67 % de la población de antes. Por eso daban un exceso no violento negativo, que no tenía sentido.
4. **En total cambian de provincia unas 35.000 muertes esperadas.** Las cifras del país y la violencia de cada provincia no cambian.

**Comprobaciones:**
- **Los dos indicadores coinciden.** Su correlación entre provincias es de 0,83 en 1937 y 0,72 en 1938. Las diferencias son mayores que en paz: 17 %, frente al 8 % del cáncer y el 3 % de los nacimientos en 1934.
- **Los excesos imposibles casi desaparecen.** La suma de los excesos no violentos negativos pasa de −23.300 a −7.800.
- **El tamaño depende algo del indicador.** En las cuatro provincias del sureste quedan 38.200 solo con el cáncer, 30.100 solo con los nacimientos y 29.500 con cuatro causas estables en lugar del cáncer.
- **La mortalidad infantil no decide.** No depende de cuánta gente haya, así que debería parecerse más al exceso corregido. En 1938 y 1939 se parece algo más; en 1937, algo menos.

**Límites:**
- **1939 no se corrige.** La gente volvía a casa y los nacimientos eran los concebidos en 1938. Los dos indicadores bajan casi un tercio en Barcelona, y el censo de 1940 no lo refleja. Con el índice de ese año los excesos imposibles se triplican. Usarlo cambia poco el sureste (33.300), pero sube Barcelona a 41.100 y Madrid a 36.900.
- **El exilio no se mide.** El cálculo reparte a la gente entre provincias, pero no resta a quienes salieron del país en 1939.
- **El cáncer pudo registrarse peor en algunas zonas** por falta de médicos. Ahí el índice se quedaría corto.
- **La violencia podría estar algo baja donde llegaron refugiados.** Si eran sobre todo mujeres, niños y mayores, sus muertes bajan la razón de sexos.
- **El intervalo solo recoge el error del índice.**

### 4.8 Cuántos homicidios y ejecuciones de 1940–46 eran de la guerra (script 141)

**El problema.** La sección 4.4 deja la guerra entre dos reglas muy alejadas: contar como tardío solo lo inscrito como muerte de guerra (35.000 en 1940–46), o todo menos las ejecuciones judiciales (64.800). Aquí se mira cada rubro por separado.

| Inscritas en 1940–46 | Muertes | De la guerra: mínimo | Central | Máximo |
|---|---|---|---|---|
| Muerte de guerra | 35.000 | 100 % | 100 % | 100 % |
| Ejecución de civiles por los ejércitos (1940) | 2.100 | 55 % | 77 % | 100 % |
| Homicidio, por encima del nivel de 1933–35 | 11.400 | 41 % | 83 % | 100 % |
| Ejecución judicial | 14.000 | 0 % | 15 % | 31 % |
| Violenta sin causa definida, por encima de lo normal | 4.700 | 0 % | 45 % | 90 % |
| Homicidio corriente y otros accidentes | 11.500 | 0 % | 0 % | 0 % |
| **Total de la guerra inscrito en 1940–46** | **78.800** | **40.900** | **50.400** | **57.100** |

**Los homicidios: la mayoría eran víctimas de la zona republicana, inscritas tarde.** Cuatro pruebas apuntan ahí, y una quinta lo matiza:
1. **Dónde.** En las 22 provincias que siempre fueron zona nacional no hay ninguno de más. El 82 % está en las 14 que fueron republicanas hasta 1938–39.
2. **Cuántos.** Los homicidios de 1936–46, sin los corrientes, suman 49.100. Los recuentos nominales de la represión republicana dan 49.272 (Ledesma). Coincidir tan bien es en parte suerte: Madrid inscribe casi el doble de su recuento, y otras provincias, menos. Sin Madrid, el registro llega al 69 % de los recuentos con lo inscrito hasta 1939 y al 86 % con lo inscrito hasta 1946.
3. **Las mujeres.** Son el 4,3 % de los homicidios tardíos, como en los de 1936–39 (4,5 %). En las ejecuciones judiciales son el 1,5 %. Eso da un 92 % de la guerra (78–100 %).
4. **Provincia por provincia,** sin Madrid, los tardíos siguen a la represión republicana y no a las ejecuciones de posguerra (90 % frente a 10 %).
5. **La edad rebaja la cifra.** Los tardíos son más jóvenes: el 34 % tenía de 15 a 29 años, frente al 23 % en 1936–39. Se explica si, además de víctimas como las de antes, hay soldados (23 %) y ejecutados de posguerra (27 %). Eso deja un 73 % de la guerra (65–79 %). Sin soldados en la mezcla, solo un 47 % (41–54 %).

El valor central es la media de las mujeres y la edad (83 %). El mínimo es el extremo bajo de la edad sin soldados.

![Homicidios por encima de lo normal, por zona y año de inscripción](../figures/09_international/spain_late_homicides.png)

**Las ejecuciones judiciales: casi todas de posguerra donde se puede comprobar.** En las 14 provincias republicanas hasta 1938–39 el registro tiene 15.900 en 1939–46, y los recuentos nominales, 22.300. No sobra sitio para ejecuciones de la guerra. En las otras 36 hay 4.300 inscritas en 1940–46 que nada permite separar: van de ninguna a todas. Platón (sección 4.6) calcula unas 15.000 de posguerra, 7.600 menos que las inscritas en 1939–50. Parte de esa diferencia puede estar en los primeros meses de 1939.

**Fusilados de posguerra con otra etiqueta.** Guadalajara y Toledo inscribieron en 1940 973 "ejecuciones de civiles por los ejércitos" y solo 9 ejecuciones judiciales. Jaén pasó de 27 muertes violentas "de naturaleza desconocida" en 1936–38 a 847 en 1939–40. En las tres hubo una represión de posguerra muy superior a sus ejecuciones judiciales inscritas. El mínimo no cuenta esas muertes como de la guerra.

**Cómo quedan la guerra y la posguerra:**

| | Mínimo | **Central** | Máximo | Con el error del 90 % |
|---|---|---|---|---|
| **Violencia de la guerra** | 230.000 | **239.000** | 246.000 | **225.000–250.000** (antes 220.000–260.000) |
| **Violencia de la posguerra, 1940–46** | 49.000 | **39.000** | 32.000 | **25.000–55.000** (antes 18.000–62.000) |

*Ejemplo del valor central: 181.100 de 1936–39 + 50.400 inscritas en 1940–46 + 7.600 inscritas después = 239.100.*

Con todos los errores conocidos, la guerra va de 205.000 a 290.000. Con otros valores de R, la posguerra va de 22.000 a 64.000.

**Límites:**
- **Los rangos son extremos de reglas, no intervalos estadísticos.** Lo que no se puede separar entra a medias en el valor central.
- **Tres decisiones se tomaron después de ver los datos:** incluir a los soldados en la prueba de la edad, y separar Guadalajara y Toledo, y Jaén. Las tres están en el script.
- **La edad también cambia si unos se inscriben antes que otros.** Una viuda tenía más motivos para inscribir pronto a su marido que unos padres a un hijo soltero.
- **La "guerra" incluye todo 1939,** también las ejecuciones de abril a diciembre. Las judiciales de ese año son 8.300.
- **Las 35.000 "muertes de guerra" se aceptan como están.** Si alguna provincia puso ahí a fusilados de posguerra, el mínimo baja.
- **El reparto por provincia (sección 4.6) no cambia.** Usa los dos extremos de la sección 4.4.

### 4.9 ¿Hay más violencia oculta en 1936–39? El pico de hombres jóvenes (script 143)

**El problema.** La sección 6.13 encontró en 1939 un pico de unos 6.200 hombres, con edades de violencia, en causas no violentas. La sección 4.5 solo cuenta 1.700 muertes ocultas ese año. ¿Son fusilados con una causa falsa, o soldados y presos enfermos?

**La idea.** Las causas y la edad los distinguen:
- **Enfermedades de cuartel, trinchera y campo:** tifoidea y otras infecciones, tuberculosis, respiratorias, diarrea y carencias. Es difícil usarlas para tapar una muerte violenta.
- **Causas sospechosas:** mal definidas, corazón, cerebro y nervios. Un fusilamiento puede figurar como "paro cardíaco" o "hemorragia".

*Ejemplo, 1938.* El pico es de unos 7.800 hombres. De ellos, 6.200 están en enfermedades, sobre todo tifoidea (1.800), y solo 1.300 en causas sospechosas.

| Hombres de más con edades de violencia | 1936 | 1937 | 1938 | 1939 | **1936–39** (intervalo del 90 %) |
|---|---|---|---|---|---|
| Enfermedades de cuartel y campo | 300 | 3.100 | 6.200 | 2.700 | **12.400** (9.200–15.300) |
| Causas sospechosas | 1.200 | 1.100 | 1.300 | 3.000 | **6.700** (5.500–7.900) |
| Las demás | −200 | 200 | 200 | 300 | **600** (−400 a 1.200) |

![El pico de hombres jóvenes por grupo de causas](../figures/09_international/spain_hidden_war_years.png)

**La edad lo confirma.** Los soldados eran más jóvenes que los fusilados:

| Hombres de más, 1937–39 | 15–29 años | 30–44 | 45–59 |
|---|---|---|---|
| Enfermedades de cuartel y campo | **67 %** (61–75) | 23 % | 9 % |
| *Referencia: heridas de guerra* | *56 %* | *24 %* | *19 %* |
| Mal definidas | **36 %** (31–39) | 41 % | 23 % |
| *Referencia: ejecuciones judiciales* | *33 %* | *46 %* | *22 %* |

*Las referencias son las de la sección 4.8, y su último grupo es de 45 años o más.*

**La violencia de 1936–39 según lo que se cuente como oculto:**

| Qué se cuenta | Oculta | Violencia 1936–39 |
|---|---|---|
| **Causas sospechosas** | 7.800 (6.500–9.200) | **179.000** |
| Causas sospechosas y las demás | 8.400 (6.600–10.100) | 180.000 |
| Lo mismo, con otra curva u otro nivel normal | 5.000–10.300 | 177.000–182.000 |
| *Sección 4.5 (principal)* | *9.500* | *181.000* |
| Todo el pico, enfermedades incluidas | 23.000 (18.300–27.300) | 195.000 |

**Lo que muestra:**
1. **Las 181.000 se mantienen.** Un cálculo que mide la violencia oculta de otra manera da 179.000–180.000, dentro del intervalo.
2. **Cambia el reparto por años.** Lo oculto de 1939 sería de unas 3.400 muertes, el doble que en la sección 4.5, y el de 1936 y 1937, menos de la mitad (1.500 y 1.300, frente a 2.900 y 3.300).
3. **El escondite más claro son las "mal definidas" de 1939 y 1940:** unos 1.900 hombres cada año, con edades de ejecutado. Coincide con lo que se vio en 1940 (sección 6.13).
4. **La guerra también mató por enfermedad a unos 12.400 hombres con edades de soldado.** Aquí no cuentan como violencia. Sumarlos como muertes de la guerra llevaría 1936–39 a unas 195.000.

**Límites:**
- **La prueba por provincias no confirma el reparto.** Ninguno de los dos grupos sigue a los asesinatos y ejecuciones de cada provincia. Sin Madrid ni Barcelona, las causas sospechosas van algo con las heridas de guerra, así que una parte pueden ser heridos muertos en hospitales.
- **Los grupos de causas son una decisión,** tomada después de ver qué causas subían. La tuberculosis pudo tapar alguna ejecución, y el corazón también mata soldados.
- **Las causas sospechosas juntas no tienen edades tan claras** como las mal definidas: 46 % de 15–29 años, 23 % y 31 %.
- **No separa a los soldados de los presos.** Los campos de 1939 tenían hombres de las mismas edades.

## 5. Cinco pruebas del método

### 5.1 Frente a la literatura

| Medida | Otra estimación | Método de esa estimación | Nuestra cifra |
|---|---|---|---|
| Exceso total 1936–39 | Ortega y Silvestre (2005): ~346.000; Salas (1977): 343.500; Díez Nicolás (1985): 345.000 | Tendencia de preguerra o nivel de preguerra | 360.000 |
| Exceso total 1936–42 | Ortega y Silvestre: ~540.000; Salas: 567.000; Díez Nicolás: 559.000 | Ídem | 588.000 |
| Exceso total 1936–43 | Maluquer (2007): ~572.500; "tuvo que acercarse a 600.000" | Exceso sobre la tendencia de preguerra | ~590.000 (588.000 hasta 1942; 1943–46 suma solo 6.000) |
| Violencia por provincia, 1936–39 | Salas: operaciones militares + ejecuciones en zona nacional, 194.700* | Causa inscrita, con las inscripciones tardías reasignadas a la guerra | 193.500; correlación entre provincias 0,93 |
| Violencia total | Salas: 296.944* (incluye 72.344 ejecuciones en zona republicana, maquis y 25.500 extranjeros) | Ídem | 288.500 hasta 1942 (estimador básico) |
| Represión documentada | Espinosa y Ledesma (2012): 130.199 franquista + 49.272 republicana | Víctimas con nombre, de archivos; la franquista incluye la posguerra (~40.000) | Correlación entre provincias 0,81 (H incluye el frente; la represión, la posguerra) |
| Exceso de posguerra 1939–42 | Del Arco Blanco (2021, 2025): "más de 200.000", a partir de Salas 223.200, Díez Nicolás 214.000 y Ortega y Silvestre 194.000 | Exceso total sobre la preguerra (incluye represión, cárceles e inscripciones tardías) | Exceso total de 1940–42: 228.000, más parte de 58.000 en 1939 |

*\*Tablas de Salas tomadas de su reproducción en Wikipedia en español (`data_input/reference/spain_literature_deaths_province_notes.md`); no se han cotejado con el libro, y otra reproducción da menos ejecuciones en zona nacional (35.500), casi seguro porque no incluye las de posguerra (sección 4.6).*

- **Las dos cifras no miden lo mismo.** Salas cuenta por año de ocurrencia, con las inscripciones tardías y sin las causas falsas; H cuenta por año de registro, sin las inscripciones tardías y con las causas falsas. Además, sus 194.700 casi seguro incluyen unas 14.300 ejecuciones judiciales inscritas en 1940–50 (sección 4.6). La coincidencia del total (194.700 frente a 193.500) es en parte casualidad, porque las diferencias se compensan. La sección 4.4 combina los dos ajustes.
- **La coincidencia con Salas valida las dos lecturas del registro, no el registro.** Los dos métodos no comparten supuestos sobre la causa (Salas usa la causa inscrita; aquí solo se usa el sexo), pero sí la fuente: los dos son ciegos a las muertes que nunca se inscribieron. García-Sanz Marcotegui encontró en el País Vasco y Navarra que el exceso registrado en 1936–41 era ~60 % del real (en Navarra, un tercio), y que muchos muertos en el frente se inscribieron en otra provincia.
- **Donde quedamos por encima de Salas** en 1936–39 no hay una sola explicación. La tabla por provincia, edad y causa permite ver dónde se registró el exceso de hombres (script 113):
  - **Albacete** (2.300 frente a 1.400): zona republicana. Pesan las ejecuciones republicanas (920 según Espinosa), que esa tabla de Salas no incluye. Dos tercios del exceso están en causas violentas.
  - **Cuenca** (1.500 frente a 1.100): también zona republicana. El 87 % está en causas violentas, pero unas 750 muertes figuran como "de naturaleza desconocida".
  - **Cáceres** (2.200 frente a 1.700): zona **nacional**, así que las ejecuciones republicanas (130) no lo explican. El 65 % está en causas violentas y el 40 % en causas mal definidas, donde pudo ocultarse represión; las demás causas quedan por debajo de lo esperado.
  - **Lugo** (1.600 frente a 1.000): zona **nacional** desde el comienzo, sin ejecuciones republicanas. Solo el 37 % del exceso está en causas violentas; el resto se reparte entre muchas enfermedades. Las muertes de hombres de 15–44 años subieron un 29 % y las de mujeres bajaron un 10 %. Puede ser violencia con causa falsa o soldados muertos por enfermedad: los datos no lo distinguen.
- **Ortega y Silvestre no es una prueba independiente:** usan los mismos datos del INE. Pasados por nuestra fórmula, coinciden año a año (figura `spain_literature_comparison.png`, script 81).
- **La cifra de "hambre" de Del Arco es en realidad exceso total.** Las ~200.000 que se citan como muertes de hambre son la sobremortalidad de posguerra de los demógrafos, con la represión dentro. Del Arco escribe que nadie ha dado una cifra de muertes atribuibles solo al hambre (sección 6).
- **π = 0,95 tiene respaldo externo:** el 99,87 % de 21.758 combatientes catalanes muertos eran hombres (Oliva i Llorens, 2023), y las mujeres son el 2–9 % de las víctimas de la represión en el suroeste.

La revisión completa de la literatura, con el veredicto para cada hallazgo, está en [revisión de literatura](revision_literatura_demografia_historica_espana.html).

![Nuestras cifras frente a la literatura: totales nacionales y provincias](../figures/09_international/spain_literature_section_5_1.png)

### 5.2 Frente a las causas de muerte registradas (script 83)

Los anuarios registran, por provincia y sexo, las causas violentas de cada año. En 1936–40 con lista detallada (homicidio, heridas de guerra, ejecución de civiles por los ejércitos, ejecución judicial); desde 1941 con lista abreviada (homicidio, y "otras muertes violentas o accidentales", que mezcla violencia y accidentes).

| Año | H (exceso de hombres) | Violencia registrada | Homicidio | Guerra | Ejecuciones | Hombres entre las víctimas (π) |
|---|---|---|---|---|---|---|
| 1936 | 45.600 | 39.600 | 14.500 | 12.600 | 12.500 | 0,93 |
| 1937 | 53.600 | 44.400 | 5.300 | 30.200 | 9.000 | 0,94 |
| 1938 | 45.900 | 38.300 | 4.000 | 28.300 | 6.100 | 0,94 |
| 1939 | 48.400 | 36.300 | 15.300 | 10.300 | 10.800 | 0,97 |
| 1940 | 34.600 | 23.200 | 6.700 | 7.700 | 8.800 | 0,97 |

![Causas registradas y exceso de hombres](../figures/09_international/spain_causes_check.png)

**Lo que muestra:**
1. **π = 0,95 es correcto.** Entre las víctimas registradas, los hombres son el 93–97 %. Usar el π de cada año cambia H entre −5 % y +5 %.
2. **En 1936–39 las dos series coinciden.** El registro inscribió 158.700 muertes violentas (81.300 de guerra, 39.000 homicidios, 38.400 ejecuciones). H da 193.500, un 22 % más, y ordena igual las provincias (correlación 0,94). De la diferencia, ~35.000, unas 12.000 son hambre y enfermedad que H cuenta como violencia; el resto está en otros rubros violentos o en enfermedades (sección 4.5). Las "muertes violentas de naturaleza desconocida" suman otras 7.900.
3. **H es mayor que lo registrado, como debe ser.** Si H fuera menor, el método estaría fallando.
4. **El calendario del registro va con retraso respecto al de las muertes.** La historiografía sitúa más de la mitad de las víctimas de la retaguardia en los cuatro primeros meses de la guerra (Ledesma y Leira-Castiñeira, 2025). En el registro, de los 77.400 homicidios y ejecuciones inscritos en 1936–39, solo el 35 % (27.000) es de 1936; 1939 casi iguala a 1936 (26.100). Parte de las muertes de 1936 se inscribió en 1939–40. Por eso la serie anual de H es una serie por año de registro, y el pico de 1939–40 mezcla represión de posguerra e inscripciones tardías de 1936.

### 5.3 Bombardeos y mujeres víctimas (script 85)

**El problema.** Un bombardeo mata hombres y mujeres casi por igual, así que sube poco el exceso de hombres. Con π = 0,95, H cuenta en promedio solo **0,19 de cada muerto por bombardeo**; el resto queda en el exceso "no violento".

**La solución.** En vez de suponer π, se usan las mujeres muertas violentamente que inscribió el registro (Vf). Como las muertes de hombres son ρ × (mujeres que habrían muerto igual) + hombres víctimas, se despeja:

> **H = (hombres − ρ · mujeres) + (1 + ρ) · Vf**

Esta versión no necesita π. Vf se toma como al menos el 3 % de las víctimas, el mínimo observado en el registro. Si las cifras publicadas de muertos por bombardeo (Solé i Sabaté y Villarroya, y otros; unas 9.300 en total, el 40 % mujeres) implican más mujeres de las que inscribió el registro, se agrega la diferencia.

**Ejemplo: Barcelona, 1938.** El año de los bombardeos de marzo, la rúbrica "ejecución en la población civil por los ejércitos" registra 1.301 hombres y 848 mujeres: el 39 % son mujeres, no el 5 %.

| | π = 0,95 | Mujeres del registro | + mínimo 3 % | + bombardeos publicados |
|---|---|---|---|---|
| España 1936–39 | 193.500 | 192.400 | 195.500 | **196.800** (+1,7 %) |

| Provincia | π = 0,95 | Corregida | Cambio | Mujeres entre las víctimas registradas |
|---|---|---|---|---|
| Oviedo | 13.950 | 16.000 | +15 % | 13 % |
| Barcelona | 12.970 | 14.180 | +9 % | 12 % |
| Badajoz | 6.250 | 6.830 | +9 % | 9 % |
| Madrid | 22.990 | 24.110 | +5 % | 6 % |
| Zaragoza | 11.800 | 11.450 | −3 % | 4 % |

![Bombardeos y mujeres víctimas](../figures/09_international/spain_bombing.png)

**Lo que muestra:**
1. **En el total nacional los bombardeos casi no pesan:** ~10.000 de ~195.000 muertes violentas, y el registro ya contiene a la mayoría de las mujeres que mataron.
2. **En las provincias de asedios y bombardeos sí pesan:** Oviedo, Barcelona, Badajoz y Madrid suben 5–15 %. Donde casi no murieron mujeres, H baja un 3–5 %, porque ahí π era mayor que 0,95.
3. **Las cifras publicadas de bombardeos son débiles** (suman ciudades, casi todas de segunda mano), pero pesan poco: solo se usan donde el registro tiene menos mujeres víctimas que ellas, como Tarragona, Valencia, Vizcaya y Lérida.

### 5.4 Un segundo método: el modelo de estados ocultos (script 87)

**Por qué un segundo método.** El estimador directo trata cada año por separado y puede dar valores negativos donde hay poca violencia. En la validación internacional, el modelo de estados ocultos fue el mejor o empató en casi todo ([informe de la validación internacional](reporte_validacion_internacional.html)).

**Cómo funciona, en palabras.** Para cada provincia el modelo sigue dos cantidades que no se ven directamente y que cambian de un año a otro:
- la **proporción de muertes violentas**, que puede cambiar rápido;
- cuánto se aparta la **razón de sexos no violenta** de la provincia de la nacional, que cambia despacio.

Cada año, el modelo mira tres cosas y combina lo que dicen, ponderando cada una por su ruido:
1. **La razón de sexos de todas las muertes, 1926–46.** Por la identidad de la sección 3.1, depende de las dos cantidades ocultas.
2. **Las causas violentas registradas, 1933–46.** En 1933–35 se toman como completas. Desde 1936 son un **piso**: el modelo estima qué parte de la violencia contiene el registro, con un valor para 1936–39, otro para 1940 y otro para 1941–46. En 1941–46 el registro es el homicidio más el exceso de "otras muertes violentas o accidentales" sobre el nivel de preguerra.
3. **En 1926–32, sin causas,** un ancla débil en el nivel violento de 1933 y 1935 (0,09 % de las muertes).

**Un ejemplo de por qué ayuda.** En Canarias, con muy poca violencia, el estimador directo da −160 y −400 muertes violentas en 1936–39: un año con algo más de mujeres muertas se lee como violencia negativa. El modelo da 65–95, cerca de las 48 y 83 registradas. Ninguna combinación de provincia y año sale negativa, frente a 62 con el directo.

**Dos decisiones técnicas:**
1. **La velocidad de la razón de sexos no violenta se aprende solo en 1926–35.** Con todo libre, el modelo dejaba que esa razón se moviera rápido en la guerra y absorbiera el exceso de hombres. Fijarla en lo que se movía en paz es el mismo supuesto del estimador directo.
2. **El filtro se relinealiza en cada paso** (filtro de Kalman extendido iterado). En Cádiz en 1941, con el tifus, la versión simple daba 8.900 violentas, más de lo que permite la identidad contable. La iterada da 2.400, cerca de los 2.700 del directo.

| Periodo | Estados ocultos | Intervalo 90 % | Directo | Registrada como violenta | Parte en el registro |
|---|---|---|---|---|---|
| 1936–39 | **192.900** | 189.900–195.800 | 193.500 | 158.700 | 82 % |
| 1940 | 36.100 | 34.700–37.500 | 34.600 | 23.200 | 64 % |
| 1940–42 | 98.500 | 96.100–101.000 | 95.000 | 51.500 | 52 % |
| 1943–46 | 44.700 | 42.700–46.600 | 40.100 | 26.800 | 60 % |

![Modelo de estados ocultos en España](../figures/09_international/spain_state_space.png)

**Lo que muestra:**
1. **El exceso de hombres de 1936–39 queda confirmado:** 192.900, frente a 193.500 del directo y 196.000 de la simulación. Son los mismos datos, con supuestos de ruido y de movimiento muy distintos. Pero ninguno de los tres descuenta el hambre: para la violencia vale la cifra de la sección 4.5, 181.000.
2. **Estima con incertidumbre qué parte de la violencia registrada se inscribió con causa violenta:** 82 % en la guerra, 64 % en 1940 y cerca de la mitad después. Son mínimos, porque el modelo cuenta el hambre como violencia; sin ella, el 82 % sube al 88 %. No mide las muertes nunca inscritas, que no están ni en el registro ni en el exceso de hombres.
3. **El modelo, igual que el directo, es un techo, sobre todo en 1940–42.** Ninguno de los dos separa el hambre que mata más hombres. Eso se hace en las secciones 4.5 y 6.
4. **Los intervalos son demasiado estrechos** (±1,5 %): no incluyen la incertidumbre de los parámetros ni los errores de estructura. Para la incertidumbre se usan la simulación (±7 %) y el rango razonable de la sección 4.2.
5. **Con la tendencia nacional de preguerra de la razón de sexos,** todo sube 2.000–3.500 por periodo, y el modelo ajusta peor. Por eso la versión principal es sin tendencia.

### 5.5 La prueba ciega en cinco países (script 82)

**La idea.** En España no se conoce la verdad. Pero sí en países con causas de muerte confiables. Ahí se aplicó el estimador igual que en España (periodo base para ρ y la tendencia, π = 0,95, solo el sexo de los muertos) y se comparó con las muertes violentas observadas.

| Caso | Periodo | Edades | Estimado (miles) | Observado (miles) | Error | Correlación entre unidades |
|---|---|---|---|---|---|---|
| Ecuador (base 2015–19) | 2022–24, salto de violencia | todas | 15,5 | 15,5 | 0 % | 1,00 |
| | 2020–21, COVID | todas | 16,4 | 0,3 | **falla** | 0,65 |
| México (base 2000–06) | 2008–12, guerra contra el narco | todas | 41,4 | 54,9 | −25 % | 0,94 |
| | | 15–44 | 48,6 | 48,5 | 0 % | 0,96 |
| | 2020–21, COVID | todas | 148,1 | 22,9 | **falla** | 0,02 |
| Colombia (base 1979–83) | 1985–93 | todas | 132,1 | 121,0 | +9 % | 1,00 |
| | 1998–2002 | todas | 97,9 | 98,6 | −1 % | 0,99 |
| Brasil (base 1996–2000) | 2010–17 | todas | −523 | −5 | **falla** | 0,95 |
| | | 15–44 | 111,4 | 114,9 | −3 % | 0,97 |
| EE. UU. (base 1999–2004) | 2015–19 | todas | 592 | −7 | **falla** | — |

![Prueba ciega](../figures/09_international/intl_blind_test_spain_estimator.png)

**Lo que enseña:**
1. **Acierta cuando la violencia sube de golpe, pesa mucho y está cerca de la base.** Ecuador 2022–24, México 2008–12 en 15–44 y Colombia dan errores de 0–9 %, con las unidades bien ordenadas.
2. **Falla cuando la mortalidad no violenta cambia su composición por sexo.** El COVID mató más hombres, y el método lo leyó como violencia. En horizontes de 15–20 años pesan el envejecimiento (Brasil) y los opioides (EE. UU.).
3. **El π de la violencia criminal es 0,87–0,93.** Usar 0,95 cuando el real es ~0,89 subestima H un ~12 %; de ahí buena parte del −25 % de México. En España el registro da 0,93–0,97.

**Qué implica para España:** 1936–39 se parece a los casos donde funciona, a 1–4 años de la base. 1940–42 se parece al COVID: una crisis de mortalidad que puede matar más hombres. Por eso la posguerra necesita la sección 6.

## 6. La posguerra, 1940–1946: hambre o violencia

### 6.1 El problema

En 1940–42 murieron unos 95.000–105.000 hombres de más (según el método). Las causas violentas registradas suman unas 52.000. La diferencia, unas 45.000–50.000, puede ser dos cosas:
- **violencia oculta:** represión inscrita como enfermedad, muertes en prisión;
- **hambre:** el hambre de 1941 y el tifus, si mataron proporcionalmente más hombres que mujeres. Para el método, eso parece violencia.

Las dos se distinguen por **a quién matan**: la violencia mata hombres de 20 a 50 años y casi ninguna mujer; el hambre mata niños y viejos, y a las mujeres también. Ocho pruebas, cada una con más datos que la anterior, usan esa diferencia. La cifra final sale de la octava (sección 6.12).

### 6.2 Primera prueba: ¿las crisis suben la razón de sexos donde no hay violencia? (script 95)

**El cálculo.** Se mide la intensidad de la crisis con las muertes de mujeres sobre las esperadas (las mujeres casi no son víctimas, así que miden la crisis sin la violencia). Se mide el cambio de la razón de sexos no violenta, y la pendiente β entre las dos, en tres muestras con poca violencia: años de paz (1926–35); provincia-años de 1936–40 con violencia registrada por debajo del 1 % de las muertes; y 1941–42 en las cinco provincias menos violentas (Lugo, Orense, Las Palmas, Tenerife, Soria), que tuvieron crisis grandes en 1941.

| Muestra | Provincia-años | β | Intervalo 95 % |
|---|---|---|---|
| Paz, 1926–35 | 496 | −0,21 | −0,26 a −0,16 |
| Paz, instrumentada con la crisis de las demás provincias | 496 | −0,28 | −0,48 a −0,09 |
| 1936–40 con poca violencia | 36 | −0,13 | −0,23 a −0,02 |
| 1941–42, provincias menos violentas | 10 | −0,23 | −0,48 a +0,03 |

![Crisis y razón de sexos](../figures/09_international/spain_crisis_sex_ratio.png)

**Lo que muestra:**
1. **Con todas las edades juntas, las crisis bajan la razón de sexos, no la suben.** Matan sobre todo a niños y viejos, y entre los viejos hay más mujeres. En Galicia y Canarias en 1941, con un hambre del tamaño de la del sur, la razón quedó igual o bajó.
2. **En el sur de 1941 subió un 27–39 %** (Huelva, Badajoz, Cádiz, Sevilla, Cáceres, Córdoba, Ciudad Real). Ese exceso de hombres es regional, no un efecto general de la crisis.

**Su límite.** Con todas las edades juntas, la mezcla de edades puede tapar un hambre que mate más a los hombres adultos. Las pruebas siguientes miran dentro de cada edad, y muestran que eso fue lo que pasó (sección 6.5).

### 6.3 Segunda prueba: por edad (script 91)

**El cálculo.** El mismo estimador, por separado para las muertes de 15–44 años y las demás, cada uno con su razón de sexos de preguerra (1933 y 1935). La tabla deja fija esa razón; el rango final la deja cambiar.

| Año | Exceso de hombres a 15–44 | En las demás edades | % a 15–44 |
|---|---|---|---|
| 1936 | 25.600 | 21.100 | 55 % |
| 1937 | 32.900 | 22.200 | 60 % |
| 1938 | 27.800 | 19.700 | 59 % |
| 1939 | 33.100 | 16.700 | 66 % |
| 1940 | 24.700 | 11.100 | 69 % |
| **1941** | 22.300 | **25.500** | **47 %** |
| 1942 | 12.600 | 2.200 | 85 % |
| 1943–45 | 7.800–10.800 al año | 0–1.100 al año | 91–100 % |

![Exceso de hombres por edad](../figures/09_international/spain_ages_15_44.png)

**Lo que muestra:** 1941 es el único año de posguerra en que el exceso de hombres cae menos en 15–44 que en la guerra. Es el pico del hambre. Según qué parte de la violencia de posguerra se suponga en 15–44, la violencia de 1940–42 queda entre ~53.000 y ~80.000. La versión anterior daba 60.000–88.000, porque dejaba fija la razón de sexos de 1933 y 1935 (la de la tabla). Después de la guerra la razón normal era más alta, y pasar poco a poco a la de 1947–50 quita 6.500 muertes a los 15–44 años en 1940–42 (sección 6.14). **Es un rango amplio**, porque con solo dos grupos de edad y sin causas no se puede precisar más. Los datos están leídos dos veces; la segunda lectura corrigió 19 celdas y movió 1940–42 en 200 muertes.

### 6.4 Tercera prueba: dónde se registró el exceso de hombres (script 93)

**La idea.** Repetir el cálculo dentro de cada uno de 18 grupos de causas, con la razón de sexos de preguerra de esa causa. **Ejemplo:** en las enfermedades del corazón morían 0,87 hombres por cada mujer en 1933–35. Si en 1941 murieron más hombres que eso, el sobrante es el exceso masculino del corazón. La suma de los sobrantes de todas las causas da exactamente el exceso de hombres del estimador básico (más un término de composición pequeño, de −900 a +250 al año).

| Exceso de hombres (muertes violentas equivalentes) | 1939 | 1940 | 1941 | 1942 | 1943 |
|---|---|---|---|---|---|
| Violencia registrada | 37.600 | 24.100 | 2.300 | 1.800 | 500 |
| Accidentes y otras muertes violentas | 2.300 | 1.500 | **11.400** | 6.400 | 6.300 |
| Mal definidas y muerte repentina | 3.300 | 2.800 | 4.300 | 1.600 | 900 |
| Corazón y circulatorio | 2.400 | 3.200 | **11.900** | 1.800 | −500 |
| Respiratorias | 1.600 | 900 | 3.900 | 1.200 | 400 |
| Diarrea, carencias, tifus | −600 | −100 | 3.600 | 0 | −300 |
| Otras causas | 3.500 | 3.100 | **11.000** | 2.500 | 1.600 |
| **Total** | **49.600** | **35.700** | **48.100** | **15.200** | **8.900** |
| En causas violentas o mal definidas | 87 % | 80 % | 37 % | 65 % | 87 % |

![Dónde se registró el exceso de hombres](../figures/09_international/spain_cause_male_excess.png)

**Lo que muestra:**
1. **En 1939–40 el exceso de hombres está casi todo en causas violentas** (80–87 %).
2. **En 1941 solo el 37 %.** El resto está en el corazón, el aparato circulatorio y otras enfermedades del hambre.
3. **Desde 1941, la violencia que no es homicidio está en "otras muertes violentas o accidentales":** 11.400 hombres de más en 1941, unos 6.000 al año después. La lista abreviada ya no tiene rubros de guerra ni ejecuciones. **La lista detallada nacional muestra qué son:** las muertes de guerra (inscritas tarde) y las ejecuciones judiciales suman 34.100 hombres en 1941–46, el 93 % del exceso de ese rubro (entre 87 % y 101 % según el año; script 113). No son accidentes.
4. **Con causas solas no se sabe si el exceso del corazón es hambre o represión encubierta.** Hace falta la edad.
5. **En 1936–38, que no están en la tabla, pasa lo mismo que en 1939:** el 90 %, el 86 % y el 83 % del exceso de hombres está en causas violentas o mal definidas.

### 6.5 Cuarta prueba: causa, sexo y edad juntos (script 96)

**Los datos.** La tabla nacional por causa, sexo y grupo de edad de 1933 y 1935–46. Los anuarios no la traen por provincia.

| Exceso de hombres | 1939 | 1940 | 1941 | 1942 |
|---|---|---|---|---|
| Causas violentas, todas las edades | 42.400 | 26.500 | 16.200 | 9.200 |
| Las demás causas, 15–44 | 7.500 | 4.300 | **10.300** | 5.600 |
| Las demás causas, 45–59 | 2.300 | 3.500 | **12.200** | 3.100 |
| Las demás causas, 60+ | 1.600 | 3.200 | **11.600** | −900 |

![Exceso de hombres por edad y causa](../figures/09_international/spain_cause_age_male_excess.png)

**Lo que muestra:**
1. **La violencia registrada tiene siempre la misma forma por edad.** En todos los años, el 37–39 % de su exceso de hombres está en 25–34 años, y solo el 4–8 % en mayores de 60.
2. **El exceso de hombres de 1941 en enfermedades tiene la forma opuesta: crece con la edad,** del 7 % en 15–24 al 34 % en 60+. Y las mujeres mayores también mueren mucho de más en las mismas causas (10.200 en el corazón, 5.700 en senilidad). Es la huella del hambre, no la de las ejecuciones.
3. **Esto corrige la primera prueba.** Con todas las edades juntas la razón de sexos baja en una crisis, pero dentro de cada edad adulta el hambre mató más hombres que mujeres. El efecto existía; la mezcla de edades lo tapaba.

### 6.6 Quinta prueba: una sola estimación para 1940–42 (script 97)

*Las cifras de esta sección y de la 6.7 son las de la versión anterior. La sección 6.8 corrige un defecto del cálculo y las sustituye.*

**La idea.** El exceso de hombres de 15–44 en causas no violentas (unas 20.000 en 1940–42) es una mezcla de hambre y violencia oculta. El hambre también subió la mortalidad de las mujeres de 15–44. Si se sabe cuántas veces más subió en los hombres que en las mujeres (R), se puede calcular cuánto hambre de hombres jóvenes hubo, y el resto es violencia oculta.

**Un ejemplo con números redondos.** Supongamos que en 1941 la mortalidad no violenta de las mujeres de 15–44 subió un 20 % sobre lo esperado, y que R = 2,6. Entonces la de los hombres de 15–44 habría subido 2,6 × 20 % = 52 % por hambre. Si se esperaban 20.000 muertes de hombres de 15–44 por causas no violentas, el hambre explica 10.400 de más. Si se observaron 14.500 de más, las 4.100 restantes son violencia oculta.

**Cómo se mide R.** Se despeja junto con la violencia oculta con dos grupos de edad, 15–44 y 45–59, suponiendo que R es el mismo en los dos. Como sensibilidad, R se mide solo en edades mayores, donde casi no hay violencia.

| R medido en | R (1940, 1941, 1942) | Violencia oculta | Violencia total | Hambre y otras causas |
|---|---|---|---|---|
| **15–44 y 45–59 (principal)** | 3,3; 2,6; 2,0 | **9.200** | **61.100** | **43.800** |
| 45–59 | 3,4; 2,7; 2,2 | 7.600 | 59.600 | 45.400 |
| 55+ | 1,5; 1,5; 1,1 | 22.800 | 74.700 | 30.300 |
| 60+ | 1,4; 1,4; 1,0 | 23.900 | 75.800 | 29.100 |
| Techo: todo el exceso de 15–44 es violencia | — | 26.100 | 78.000 | 27.000 |

*La violencia registrada es 51.900 en todas las filas; el exceso de hombres es 105.000, estandarizado por edad.*

**Lo que muestra:**
1. **La violencia de 1940–42 está en ~61.000** (60.000–76.000; techo 78.000). La mayor parte es la registrada; la oculta en enfermedades es de unas 9.000.
2. **El hambre multiplicó la mortalidad de los hombres adultos 2–3 veces más que la de las mujeres,** y la de los viejos solo 1,0–1,5 veces. Es el patrón conocido de las hambrunas. Por eso medir R en los viejos atribuye a la violencia lo que es hambre de hombres jóvenes: esas filas son un límite alto, no una alternativa igual de buena.
3. **La forma por edad supuesta para la violencia oculta es la de 1936,** el año de la represión en la retaguardia: 75 % en 15–44. Usar la de cada año de guerra cambia el total un 1 %.

**Por provincia.** Los anuarios no traen la causa por edad por provincia, así que el script 97 reparte el exceso por causa de cada provincia con la forma nacional por edad de cada causa. La sexta prueba lo rehace con las edades de cada provincia.

### 6.7 Sexta prueba: R medido donde hubo poca violencia, provincias con sus propias edades, e intervalos (script 99)

**La pregunta.** El script 97 supone que el hambre subió la mortalidad de los hombres adultos 2–3 veces más que la de las mujeres (R), y lo mide con las edades 15–44 y 45–59 del país entero. La primera prueba dice que, con todas las edades juntas, las crisis no suben la razón de sexos donde no hay violencia. ¿Vale R ≈ 2–3 también a los 15–44 años donde casi no hubo violencia? Si no, parte de las ~44.000 muertes de hambre serían violencia o hambre en prisión.

**Los datos.** Las muertes de 15–44 años por provincia y sexo (las de la segunda prueba), que sí llegan a 1941–42. En cada provincia: exceso relativo de hombres y de mujeres de 15–44 sobre lo esperado (1933 y 1935 con la tendencia de preguerra), quitando la violencia registrada.

**Tres mediciones de R:**

| R medido en | 1940 | 1941 | 1942 | 1940–42 (intervalo del 90 %) |
|---|---|---|---|---|
| Las cinco provincias con menos violencia (Lugo, Orense, Las Palmas, Tenerife, Soria) | 1,5 | 2,0 | 3,2 | **2,1** (0,7–7,6) |
| Todas las provincias, controlando la violencia registrada de 1936–40 | 0,6 | 1,7 | 1,0 | 1,25 (0,8–1,35) |
| Script 97: país entero, 15–44 y 45–59 | 3,3 | 2,6 | 2,0 | — |

![Exceso relativo de hombres y mujeres de 15-44 por provincia](../figures/09_international/spain_hunger_ratio.png)

**Lo que muestra:**
1. **Donde casi no hubo violencia, el hambre también mató más a los hombres jóvenes que a las mujeres jóvenes: R ≈ 2.** Es lo que supone el script 97. La primera prueba no lo veía porque mezclaba todas las edades. Con cinco provincias pequeñas el intervalo es muy ancho, y Lugo tiene un exceso de hombres jóvenes sin exceso de mujeres que no parece hambre; pero el centro coincide con el script 97.
2. **Entre todas las provincias, R sale más bajo (1,25; 1,7 en 1941).** Ahí la violencia y el hambre fueron peores en las mismas provincias del sur, y el control por la violencia de 1936–40 no lo separa del todo. Con ese R, la violencia oculta sube a ~19.000 y el total a ~77.000: es el extremo alto.

**Las provincias con sus propias edades.** La violencia oculta de cada provincia es su exceso de hombres de 15–44 (sin la violencia registrada) menos el hambre, medida con las mujeres de 15–44 de la misma provincia y el R del script 97.

![Violencia y hambre por provincia, 1940-42, con las edades de cada provincia](../figures/09_international/spain_hunger_violence_own_ages.png)

- **En la violencia oculta, las provincias suman casi lo mismo que el país:** 9.000 en 1940–42, frente a 9.200 en el cálculo nacional. En la violencia total no: suman 67.300, y no 61.100, porque lo registrado por provincia no está estandarizado por edad (58.400 frente a 51.900).
- **El contraste del suroeste se agranda: 40 % de violencia, frente al 78 % en el resto** (44 % y 69 % con la forma nacional). En Sevilla, Huelva, Cáceres y Granada las mujeres de 15–44 también murieron mucho de más (22–32 %), así que el hambre explica todo el exceso de hombres que no está en causas violentas.
- **Por provincia el cálculo es ruidoso.** Las provincias pequeñas pueden dar violencia oculta negativa en un año, o una violencia por encima del 100 % del exceso (Oviedo, Zaragoza). Sirven para comparar regiones, no para cifras provinciales exactas.

**Intervalos para 1940–42.** Se repite el cálculo 2.000 veces con ruido de Poisson en las muertes de 1940–42 y en la base de preguerra (y, para las R medidas por provincia, 400 veces con las provincias remuestreadas).

| Estimación | Violencia 1940–42 | Intervalo del 90 % | De ella, oculta |
|---|---|---|---|
| **Script 97 (R de 15–44 y 45–59)** | **61.100** | **56.900–66.000** | 9.200 (5.000–14.100) |
| R de las cinco provincias con menos violencia | 71.200 | 15.000–82.900 | 12.800 |
| R de todas las provincias | 77.200 | 75.300–81.600 | 18.900 |

El ruido de los datos mueve la estimación principal ±5.000. El supuesto sobre R pesa más: de 61.000 a 77.000. Las cinco provincias con poca violencia, la única medición de R libre de la violencia, apuntan a la principal, pero son demasiado pocas para descartar el extremo alto.

### 6.8 Séptima prueba: R medido con las causas de 1939–40 (script 118)

*Las cifras de esta sección toman como normal el nivel de antes de la guerra. La sección 6.12 lo corrige: la violencia de 1940–42 pasa de 64.600 a 60.200, y el R de 1939–40, de 1,8 a 1,5.*

**La pregunta.** Los scripts 97 y 99 despejan R de las propias muertes de 1940–42. La tabla XXIII (causa, provincia, sexo y edad, 1933–40) permite medirlo aparte, en las causas ligadas al hambre, donde es difícil esconder una muerte violenta.

**El cálculo.** R es el exceso relativo de muertes de hombres entre el de mujeres, a la misma edad. Las muertes esperadas son la media de 1933–35 con la tendencia de preguerra. Quedan fuera las violentas, los suicidios y las muertes de embarazo y parto.

**Ejemplo, 15–44 años, 1939 y 1940 juntos, causas ligadas al hambre.** Murieron un 29,2 % más de hombres de lo esperado (8.500 de más) y un 16,4 % más de mujeres (4.300 de más). R = 29,2 / 16,4 = **1,8**.

| Causas incluidas | R a 15–44, 1939–40 | R a 45–59, 1939–40 | R a 15–44, 1941–42 | R a 45–59, 1941–42 |
|---|---|---|---|---|
| A. Carencias y diarrea | 2,4 (1,8–3,3) | 1,4 (1,2–1,7) | 3,8 (3,1–4,9) | 2,9 (2,6–3,4) |
| B. A + infecciones y tuberculosis | 1,6 (1,4–2,0) | 1,0 (0,9–1,2) | 1,8 (1,6–2,0) | 1,4 (1,3–1,6) |
| **C. B + respiratorias (principal)** | **1,8 (1,5–2,2)** | **1,2 (1,0–1,4)** | **1,9 (1,6–2,2)** | **1,5 (1,4–1,7)** |
| D. C + corazón, nefritis y digestivas | 1,9 (1,6–2,5) | 1,6 (1,4–1,9) | 2,3 (2,0–2,8) | 2,3 (2,0–2,6) |
| E. Todas las naturales | 2,0 (1,6–2,6) | 1,7 (1,4–2,1) | 2,4 (2,0–3,1) | 2,4 (2,1–3,0) |
| F. E + mal definidas | 2,4 (2,0–3,3) | 1,9 (1,6–2,5) | 2,6 (2,2–3,4) | 2,6 (2,2–3,2) |

*Entre paréntesis, intervalo del 90 %: ruido de las muertes, error de la tendencia y variación de un año a otro.*

![R según las causas, las provincias y las muertes esperadas](../figures/09_international/spain_hunger_ratio_causes.png)

**Lo que muestra:**
1. **El hambre subió la mortalidad de los hombres de 15–44 años 1,8 veces más que la de las mujeres** (1,5–2,2). En 1939 da 1,9 y en 1940, 1,6.
2. **Las causas importan, y la violencia oculta infla R.** Al añadir las mal definidas, R pasa de 2,0 a 2,4. En esa rúbrica los hombres jóvenes murieron en 1940 el doble que antes de la guerra, y las mujeres menos.
3. **Las provincias importan menos, pero ensanchan el intervalo.** Sin el suroeste, 1,7 (1,3–2,5); sin las diez con más muertes en prisión, 1,8 (1,3–3,1); en el tercio con menos violencia registrada fuera del suroeste, 2,2 (1,5–4,4).
4. **Las muertes esperadas también importan.** Con otras tres formas de calcularlas, R queda entre 1,4 y 1,7. Se mantiene la tendencia común de los scripts anteriores porque acierta en 1943–45: deja a las mujeres de 15–44 a menos del 4 % de lo esperado, y la tendencia propia de la edad las deja un 10–13 % por encima.
5. **Con todas las causas, 1940 solo no basta.** Las mujeres de 15–44 murieron apenas un 7,5 % más de lo esperado, y dividir por un número tan pequeño da valores inestables.

**Un defecto del cálculo anterior.** Los scripts 97 y 99 contaban las muertes de embarazo y parto entre las no violentas de las mujeres. Esas muertes bajaron de unas 2.200 a 1.300 al año entre 1933–35 y 1941 porque nacieron menos niños, no porque hubiera menos hambre. Escondían parte del exceso de las mujeres y hacían parecer violencia lo que era hambre. Paso a paso:

| Paso | R (1940; 1941; 1942) | Violencia 1940–42 |
|---|---|---|
| Script 97, como se publicó | 3,3; 2,6; 2,0 | 61.100 |
| El mismo cálculo, con 15–44 como un solo grupo | 3,9; 2,7; 2,2 | 62.300 |
| Sin muertes maternas ni suicidio en las mujeres | 4,6; 2,8; 2,5 | 52.600 |
| Con 1934 en la base | 3,5; 2,7; 2,2 | 53.000 |
| **Con R medido en 1939–40, causas ligadas al hambre** | **1,8; 1,8; 1,8** | **64.600** |

Los dos cambios se compensan en gran parte: corregir las muertes maternas baja la cifra en unas 10.000, y medir R directamente la sube en unas 12.000. **La cifra apenas cambia, y en parte es una coincidencia.**

**El supuesto para llevar R a 1941–42.** Hay que suponer que la desventaja de los hombres jóvenes frente al hambre fue la misma en 1941–42 que en 1939–40, aunque el hambre fuera mayor, hubiera tifus y hubiera más presos. No se puede probar del todo, porque para 1941–42 no hay causa por edad y provincia. Tres comprobaciones:

- **A favor:** la tabla nacional sí llega a 1941–42, y en las causas ligadas al hambre R es casi el mismo, 1,9 frente a 1,8.
- **En contra:** en el corazón y las demás naturales R sube en 1941–42, también a los 45–59 años, donde la violencia llega poco. Si eso es hambre, la violencia baja a 56.000–58.000. Si son muertes en prisión (sección 6.9), no baja.
- **En contra, en el otro sentido:** comparando provincias entre sí, R sale más bajo, 0,8 en 1939–40 y 1,3 en 1941–42. Esa comparación confunde el hambre con los refugiados y los soldados, y el ruido de las provincias pequeñas la empuja hacia abajo. Con esos valores la violencia sube a 79.000 y 72.000.

**La violencia de 1940–42 con cada R:**

| R medido en | R | Violencia | Intervalo del 90 % | Oculta | Hambre (hombres de más) |
|---|---|---|---|---|---|
| **1939–40, causas ligadas al hambre (principal)** | 1,8 | **64.600** | **59.600–69.200** | 12.700 | 40.400 |
| Lo mismo, con las otras tres esperadas | 1,4–1,7 | 61.800–63.000 | 57.600–67.300 | 9.900–11.100 | 42.000–43.200 |
| Lo mismo, tercio con menos violencia | 2,2 | 58.300 | 51.800–69.500 | 6.400 | 46.700 |
| 1939–40, todas las naturales | 2,0 | 61.800 | 56.100–66.800 | 9.900 | 43.200 |
| 1939–40, también las mal definidas | 2,4 | 55.500 | 52.400–62.300 | 3.600 | 49.500 |
| 1941–42, causas ligadas al hambre | 1,9 | 63.400 | 59.500–67.500 | 11.500 | 41.600 |
| 1941–42, todas las naturales | 2,4 | 56.200 | 53.300–60.800 | 4.300 | 48.800 |
| Entre provincias, 1941–42 | 1,3 | 71.700 | 65.000–77.200 | 19.800 | 33.300 |
| Entre provincias, 1939–40 | 0,8 | 78.700 | 71.600–83.500 | 26.800 | 26.200 |

**La cifra nueva es de unas 65.000 (60.000–69.000).** Sube 3.500 respecto a la anterior y cae dentro de su intervalo (57.000–66.000), pero eso no es una confirmación independiente: el método anterior, ya sin el defecto, da 53.000, fuera de ese intervalo. La cifra nueva se apoya en la medida directa de R. Con otros supuestos sobre R va de 52.000, el piso registrado, a 79.000.

**Por provincia,** con el R nuevo y las edades de cada provincia, la violencia es el 48 % del exceso de hombres en el suroeste y el 84 % en el resto (antes, 40 % y 78 %). El contraste se mantiene. Lo oculto suma lo mismo que en el país, 12.700, pero los totales no coinciden, porque las cifras por provincia no están estandarizadas por edad:

| 1940–42 | Registrada | Oculta | Violencia total | Exceso de hombres | Violencia / exceso |
|---|---|---|---|---|---|
| Cálculo nacional | 51.900 | 12.700 | **64.600** | 105.000 | 62 % |
| Suma de las provincias | 58.400 | 12.700 | 71.000 | 95.000 | 75 % |

Por eso el 48 % y el 84 % solo sirven para comparar unas regiones con otras. Para el país vale el cálculo nacional.

**Un detalle dentro de lo registrado.** La rúbrica "hambre o sed" (1.276 hombres y 659 mujeres en 1941–42) está dentro de "otras muertes violentas". Son como mucho unas 700 de las 51.900 registradas. No se han descontado.

### 6.9 Cuánto del exceso ocurrió en prisión (script 119)

**La pregunta.** Las muertes en prisión ya están en las defunciones de cada provincia, con la causa que se inscribió. **No se suman a la violencia:** serían un doble conteo, y muchas fueron por hambre o enfermedad. Aquí solo se comparan con el exceso de hombres.

| | 1939 | 1940 | 1941 | 1942 | 1940–42 |
|---|---|---|---|---|---|
| Muertes en prisión | 3.546 | 3.325 | 5.401 | 2.779 | 11.505 |
| Hombres, por encima de 1933–35 | 3.400 | 3.100 | 5.200 | 2.600 | 11.000 |
| Exceso de hombres, todas las causas | 43.400 | 31.000 | 41.700 | 12.400 | 85.100 |
| **Parte del exceso en prisión** | **8 %** | **10 %** | **12 %** | **21 %** | **13 %** |

*Son hombres de más, sin convertir a muertes violentas equivalentes; por eso el exceso de 1940–42 es 85.100 y no 95.000. Desde 1941 no hay sexo: se aplica el 97 % de hombres de 1939–40.*

![Exceso de hombres y muertes en prisión por provincia](../figures/09_international/spain_prison_provinces.png)

| 1939–42 | Exceso de hombres | Registrado como violento | Muertes en prisión (hombres, sobre la paz) | Parte del exceso |
|---|---|---|---|---|
| Córdoba | 6.200 | 4.900 | 2.200 | 35 % |
| Barcelona | 8.900 | 6.800 | 1.800 | 20 % |
| Madrid | 13.400 | 11.300 | 900 | 7 % |
| Pontevedra | 1.100 | 600 | 700 | 67 % |
| Toledo | 7.000 | 4.900 | 600 | 9 % |
| Burgos | 900 | 800 | 600 | 70 % |
| León | 1.000 | 600 | 600 | 59 % |
| Sevilla | 4.000 | 1.800 | 500 | 11 % |
| Cádiz | 3.500 | 900 | 400 | 12 % |
| Badajoz | 7.000 | 2.700 | 400 | 5 % |

**Lo que muestra:**
1. **La mayor parte del exceso ocurrió fuera de las prisiones.** Las muertes en prisión declaradas equivalen al 13 % de los hombres de más de 1940–42. La cifra real es mayor: Málaga no informa en 1938–44, Salamanca en 1941–43 ni Valladolid en 1938–39, y no consta si se cuentan campos, batallones y hospitales.
2. **Está muy concentrada.** Diez provincias suman el 62 % de las muertes en prisión de 1939–42. En Burgos, Pontevedra y León, con grandes penales y poca violencia registrada, equivalen a más de la mitad del exceso de hombres.
3. **En 1941–42 la mayoría parecen inscritas como enfermedad, con mucho margen.** Entre provincias, cada muerte en prisión va con 0,4 hombres de más a los 15–44 años (0,2–0,8) y 0,3 a los 45–59 (0,0–0,7) en causas no violentas. Sumadas las dos edades, unas siete de cada diez, pero los datos también admiten que fueran menos de la mitad.
4. **Eso equivale a unos dos tercios de la violencia oculta de esos dos años a los 15–44:** unas 3.100 de 4.600 muertes, con un margen que va de un tercio a todas. Es una comparación entre provincias, no un recuento de presos.
5. **En 1939–40 la columna parece incluir ejecutados en algunas provincias.** En Córdoba hay unas 1.300 muertes en prisión y solo 365 hombres de más a los 15–59 fuera de las causas violentas: el resto tuvo que inscribirse como violento, o la columna cuenta otra cosa. Para el país el cálculo de esos años no es concluyente.

**Qué implica para la violencia oculta.** Las 8.300 muertes ocultas de 1940–42 no son 8.300 ejecuciones disfrazadas. Son hombres jóvenes que murieron por encima de lo que explica el hambre de las mujeres de su edad, y una parte importante murió en prisión. Contarlos como violencia es una decisión de definición (sección 8).

### 6.10 Cómo encajan las nueve pruebas

| Prueba | Violencia 1940–42 | Hambre (hombres de más) | Qué aporta |
|---|---|---|---|
| Estimador básico | 95.000 (techo) | — | El techo |
| Causas registradas | 51.900 (piso) | — | El piso |
| 1. Crisis sin violencia | No baja el techo | No lo ve con todas las edades | Descarta un efecto general; señala el sur |
| 2. Edad (15–44 frente al resto) | 53.000–80.000 (60.000–88.000 con la razón de sexos fija) | 12.000–39.000 | 1941 es distinto |
| 3. Causas | ~56.000 en causas violentas o mal definidas | ~43.000 en enfermedades | Dónde se registró |
| 4. Causa y edad | 52.000–78.000 | ~33.000 en hombres de 45+ | El exceso de 1941 tiene forma de hambre |
| 5. Hombres frente a mujeres por edad | 61.100 (60.000–76.000) | 43.800 | Una sola estimación |
| 6. R donde hubo poca violencia, provincias, intervalos | 61.100 (56.900–66.000); 77.200 con el R entre provincias | 43.800 | Confirma R ≈ 2 a los 15–44; da el intervalo y las provincias |
| 7. R con las causas de 1939–40 | 64.600 (59.600–69.200); 52.000–79.000 con otros supuestos | 40.400 | R medido aparte, sin muertes maternas |
| **8. El hambre de 1946 y el nivel normal nuevo (sección 6.12)** | **60.200 (56.100–64.000); 52.000–72.000 con otros supuestos** | **44.800** | **R comprobado en otra hambre; nivel normal corregido: la cifra final** |
| 9. La forma con la edad (sección 6.13) | 55.500 (52.300–61.500) o 61.200 (57.400–68.600), según la curva | 43.800–49.500 | R medido en los propios años; baja el extremo alto a 69.000 |

Ninguna prueba contradice a las demás. La séptima no estrechó el rango: lo hizo más honesto, porque incluye el error de las muertes esperadas y muestra cuánto depende de R. La octava baja la cifra y recorta el extremo alto. La novena no mueve la cifra y recorta un poco más ese extremo.

### 6.11 1943–1946 (script 134)

**El problema.** El estimador básico deja 40.100 hombres por encima de la razón de sexos de preguerra: 8.100, 10.900, 7.000 y 14.200 al año. Solo 26.800 están registrados como violentos. Hasta el 30 de diciembre, las otras 13.000–18.000 muertes quedaban sin explicar. ¿Son violencia oculta, o es que la referencia de 1933–35 ya no servía diez años después?

**La prueba.** Las muertes de 1947–50, ya transcritas, dan una referencia posterior. Si el exceso fuera violencia, la razón de sexos de las muertes no violentas debería bajar cuando la violencia baja. Si se queda igual, lo que cambió es el nivel normal.

*Ejemplo, 15–44 años, sin violentas ni muertes de embarazo y parto.* Antes de la guerra morían 107 hombres por cada 100 mujeres. En 1943–45 morían 116, un exceso aparente. Pero en 1947–50 seguían muriendo 116: no hay nada que explicar.

| Hombres por cada 100 mujeres, muertes no violentas | 1933–35 | 1943–45 | 1946 | 1947–50 | 1951–55 | 1956–60 |
|---|---|---|---|---|---|---|
| 15–44 años | 107 | 116 | 121 | 116 | 114 | 113 |
| 45–59 años | 134 | 138 | **161** | 143 | 139 | 142 |
| 60 y más | 91 | 89 | 94 | 88 | 86 | 87 |

![La referencia de antes y la de después de la guerra](../figures/09_international/spain_postwar_reference.png)

**Lo que muestra:**
1. **En 1943–45 no queda exceso sin explicar.** Con la referencia de 1947–50, el exceso de hombres en causas no violentas es de −300 (−4.200 a 3.300). Con la de preguerra era de 7.900.
2. **El nivel normal cambió y no volvió atrás.** A los 15–44 años, la razón de 1951–60 sigue por encima de la de preguerra, cuando la violencia ya había terminado. Parte del cambio es tuberculosis: pasó del 30 % al 41 % de las muertes no violentas de los hombres de esa edad, y mataba más hombres que antes.
3. **También murieron menos mujeres de parto.** Las muertes maternas cayeron a cerca de la mitad, y el estimador básico lo lee como un exceso de hombres: unas 5.500 muertes en 1943–46.
4. **1946 es otra cosa: un año de hambre.** Hubo unos 10.000 hombres de más en causas no violentas (8.000–12.000), casi todos de 45 años o más, sobre todo del corazón, diarrea, hígado y avitaminosis. Se parece a 1941 en pequeño. Frente a 1945 y 1947, murieron de más unas 18.000 personas de 15 años o más (13.700 hombres y 4.300 mujeres). Del Arco Blanco (2025) da unas 20.000 para el hambre de 1946, según la prensa.

**La violencia de 1943–46** es entonces la registrada más una parte oculta pequeña, medida como en 1940–42 con los hombres de 15–44 años:

| Referencia | Oculta | Violencia 1943–46 |
|---|---|---|
| Después de la guerra (1947–50) | 300–2.000 | 27.000–29.000 |
| **Línea entre las dos (principal)** | **2.600**–4.800 | **29.000**–32.000 |
| Antes de la guerra (1933–35), ya descartada | 7.700–12.100 | 35.000–39.000 |

*La primera cifra de cada fila cuenta como hambre el exceso de jóvenes de 1946; la segunda, como violencia.*

**La cifra es de unas 29.000 (27.000–33.000), en lugar de 40.000–45.000.** El rango va desde nada oculto hasta el límite superior del 90 % de la fila principal.

**Qué son las 26.800 registradas.** La lista detallada nacional lo resuelve (script 113): 16.500 (61 %) son **muertes de guerra inscritas tarde**, con su máximo en 1944, 2.400 son ejecuciones judiciales, y las otras 8.000 son homicidios y otras muertes violentas.

**Con eso desaparece el choque con la literatura.** La guerrilla suma 3.400–8.000 muertes en todo 1943–52 (cifras oficiales; Marco, 2020), y las ejecuciones bajan desde 1943 y casi terminan en 1945: represión y guerrilla difícilmente pasan de 10.000–15.000 en 1943–46. Sin las muertes de guerra quedan 10.400 registradas como violentas, unas 13.000 con las ocultas, dentro de ese orden.

**Límites:**
- **La referencia posterior puede contener algo de violencia oculta de 1947–50.** Si fuera mucha, la razón habría bajado al terminar. A los 15–44 años solo bajó de 116 a 114 en 1951–55, y en 1954 llegó a 108. Por eso la cifra principal usa la línea entre las dos referencias, no la posterior sola.
- **No se sabe cuándo cambió el nivel normal.** Si subió poco a poco desde 1934, la violencia oculta de 1936–39 sería unas 3.000 menor, dentro de su intervalo. La de 1940–42 ya tiene en cuenta el cambio (sección 6.12).
- **Con todas las edades juntas el cambio no se ve.** El estimador básico casi se anula en 1947–50 (5.700 en cuatro años, menos que las violentas registradas), porque la baja a los 60 años y más compensa la subida en los jóvenes. Hay que mirar por edad.

### 6.12 Octava prueba: el hambre de 1946 y la cifra final de 1940–42 (script 135)

**La pregunta.** La violencia de 1940–42 depende de dos supuestos que la sección 6.8 no podía comprobar: que R no cambió después de 1940, y que el nivel normal de muertes de hombres jóvenes era el de antes de la guerra. La sección 6.11 da con qué probar los dos. 1946 fue otro año de hambre, con poca violencia y pocas muertes en prisión. Y en 1943–45 el nivel normal ya había subido sin que fuera violencia.

**Primera prueba: R en 1946.** Las muertes esperadas salen de los años vecinos.

*Ejemplo, 15–44 años, carencias y diarrea.* En 1946 murieron un 44 % más de hombres de lo esperado y un 20 % más de mujeres. R = 44 / 20 = **2,2**. En 1939–40 era 2,0.

| R (intervalo del 90 %) | 1939–40 | 1941–42 | 1946 |
|---|---|---|---|
| **15–44 años.** Carencias y diarrea | 2,0 (1,6–2,6) | 3,2 (2,7–4,0) | 2,2 (1,6–3,6) |
| Causas ligadas al hambre | **1,5 (1,4–1,8)** | 1,6 (1,4–1,8) | 2,5 (1,3 o más) |
| Todas las naturales | 1,6 (1,4–2,0) | 2,0 (1,7–2,4) | 4,2 (1,6 o más) |
| **45–59 años.** Carencias y diarrea | 1,3 (1,2–1,6) | 2,7 (2,4–3,1) | 3,9 (3,1–5,4) |
| Causas ligadas al hambre | 1,0 (0,8–1,1) | 1,3 (1,2–1,4) | 4,2 (2,4 o más) |
| Todas las naturales | 1,4 (1,3–1,7) | 2,2 (2,0–2,4) | 6,5 (3,1 o más) |

*Con el nivel normal que cambia poco a poco; por eso difieren de la tabla de la sección 6.8. "O más": las mujeres apenas murieron por encima de lo normal y el cociente no tiene límite superior. Con 1945 y 1947 como únicos vecinos, la primera fila da lo mismo (2,3) y a los 15–44 años las causas amplias no dan valor.*

![R en tres momentos de hambre, y violencia de 1940–42 según R y el nivel normal](../figures/09_international/spain_hunger_1946.png)

**Lo que muestra:**
1. **1946 es compatible con el R de 1939–40 a los 15–44 años.** En carencias y diarrea, donde se mide bien, R es casi igual. En las causas ligadas al hambre, el valor común a los dos momentos es 1,6 (1,4–2,0).
2. **Los valores de R más bajos pierden apoyo.** Comparar provincias daba 0,8 en 1939–40, y de ahí salía el extremo de 79.000. Ninguna medida nacional baja de 1,3, así que el extremo alto queda en 72.000 (en 69.000 con la sección 6.13).
3. **La subida de R a los 45–59 años fue hambre.** En 1941–42 R subió a esa edad, y la sección 6.8 no sabía si era hambre o cárcel. En 1946, casi sin muertes en prisión, fue aún más alto.

**Segunda prueba: el nivel normal.** Con el de antes de la guerra, el cálculo toma como exceso de 1940–42 parte de un aumento que siguió después sin violencia. Se probaron tres niveles, y con cada uno se vuelve a medir R en 1939–40:

| Nivel normal de 1940–42 | R | Violencia | Intervalo del 90 % | Oculta |
|---|---|---|---|---|
| El de antes de la guerra (sección 6.8) | 1,8 | 64.600 | 59.600–69.200 | 12.700 |
| **Cambio gradual entre 1934 y 1944 (principal)** | 1,5 | **60.200** | **56.100–64.000** | **8.300** |
| El de 1943–45, ya completo en 1940 | 1,3 | 60.200 | 56.800–63.500 | 8.300 |

**La violencia de 1940–42 queda en unas 60.000 (56.000–64.000), en lugar de 65.000.** Da lo mismo si el nivel cambió poco a poco o de golpe durante la guerra. Solo volvería a 65.000 si no hubiera cambiado nada hasta 1942. Con otros supuestos va de 52.000, el piso registrado, a 72.000. La sección 6.13 baja ese extremo a 69.000.

**Lo que cambia con esto:**
- **Las otras muertes de hombres de más** pasan de 40.000 a unas 45.000. Son hambre y enfermedad, e incluyen el aumento del nivel normal, que no se puede separar bien.
- **Por provincia,** la violencia es el 46 % del exceso de hombres en el suroeste y el 78 % en el resto (antes, 48 % y 84 %). El contraste se mantiene.
- **La posguerra por año de ocurrencia** (sección 4.4) baja a 25.000–55.000. La guerra no cambia.

**Límites:**
- **1946 fue un hambre más suave que la de 1941.** Las mujeres jóvenes apenas murieron de más, así que en las causas amplias solo pone un mínimo a R, no un máximo.
- **La cifra podría ser menor.** Con el R de todas las causas naturales en 1941–42 (2,0), la violencia sería de 55.000. No se adopta porque en esos años parte del exceso de hombres jóvenes en enfermedades ocurrió en prisión (sección 6.9), y aquí cuenta como violencia.
- **1936–39 se deja igual.** Si el nivel ya subía en esos años, la violencia sería hasta 3.000 menor, dentro de su intervalo.

### 6.13 Novena prueba: la forma del exceso con la edad (script 142)

**La pregunta.** El R de la sección 6.12 se mide en 1939–40 y se aplica a 1941–42. ¿Se puede medir en los propios años, sin confundir el hambre con la violencia?

**La idea.** El hambre mata a todas las edades y su efecto cambia poco a poco con la edad. La violencia se concentra entre los 20 y los 45 años. Si hay violencia oculta en las enfermedades, los hombres de más deben formar un pico en esas edades. Lo que siga una curva suave de los 5 a los 69 años es hambre y enfermedad.

*Ejemplo, 1941, todas las causas no violentas.* A los 15–44 años, el exceso relativo de los hombres fue 2,2 veces el de las mujeres. A los 45–59, donde hubo muchas menos ejecuciones, fue 2,5 veces. La desventaja de los jóvenes no era mayor que la de sus padres: no hay pico.

| R, todas las causas no violentas (intervalo del 90 %) | 5–14 años | 15–44 | 45–59 | 60–69 |
|---|---|---|---|---|
| 1939 | 1,0 (0,9–1,2) | **1,9 (1,7–2,4)** | 1,3 (1,1–1,4) | 1,1 (1,0–1,2) |
| 1940 | 0,9 (0,7–1,0) | 2,1 (1,5–4,8) | 2,5 (1,8–6,8) | 1,3 (1,1–1,4) |
| 1941 | 1,3 (1,0–1,6) | 2,2 (1,9–2,8) | 2,5 (2,2–2,8) | 1,7 (1,5–1,8) |
| 1942 | 1,1 (0,6–1,6) | 1,8 (1,4–2,7) | 1,8 (1,4–2,6) | 1,2 (1,0–1,4) |

![Hombres de más en causas no violentas, por edad](../figures/09_international/spain_hunger_age_profile.png)

**El resultado.** Cada año se ajustan a la vez la curva del hambre y un pico con las edades de los muertos registrados como violentos:

| Cómo se ajusta | Oculta 1940–42 | Violencia 1940–42 | Intervalo del 90 % | ¿Encaja con los datos? |
|---|---|---|---|---|
| Curva simple | 3.600 | 55.500 | 52.300–61.500 | Sí |
| Curva más flexible | 9.300 | 61.200 | 57.400–68.600 | Sí, igual de bien |
| Curva simple, solo causas ligadas al hambre | 3.200 | 55.100 | 53.200–58.000 | Sí |
| Curva simple, sin las mal definidas | 900 | 52.900 | 51.700–58.700 | Sí |
| Curva simple, con el nivel normal de 1943–45 | 0 | 51.900 | 51.700–58.900 | Sí |
| Curva simple, con el nivel normal de antes de la guerra | 16.800 | 68.700 | 65.200–73.000 | **No** |
| El mismo R a todas las edades | 10.000 | 61.900 | 59.200–65.400 | **No** |
| *Sección 6.12 (principal)* | *8.300* | *60.200* | *56.100–64.000* | |

**Lo que muestra:**
1. **La cifra de 60.000 se mantiene.** Queda dentro del intervalo de las dos curvas, que dan 55.500 y 61.200, y los datos no permiten elegir entre ellas.
2. **Si está equivocada, es más fácil que sea por exceso.** Casi todas las variantes que encajan dan entre 52.000 y 56.000.
3. **El extremo alto baja de 72.000 a 69.000.** Los 72.000 usaban el nivel normal de antes de la guerra, y con él ningún año de 1940–42 encaja. Es otra señal de que ese nivel había cambiado (sección 6.12).
4. **En 1940, la violencia oculta parece estar en las muertes "mal definidas".** El pico es de unos 2.100 hombres, y de 350 sin esa rúbrica. En ella hubo ese año 1.200 hombres de 15–44 años más de lo normal y ninguna mujer.
5. **En 1941 no se distingue un pico.** La curva simple da 0 (hasta 2.800 hombres) y la flexible 2.700 (hasta 6.600).
6. **En 1939 sí hay un pico claro:** unos 6.200 hombres (4.200–8.200), frente a los 1.700 ocultos de la sección 4.5. La edad no separa a un soldado enfermo de un fusilado, pero las causas sí ayudan: cerca de la mitad está en enfermedades de cuartel y campo. La sección 4.9 lo calcula, y la cifra de 1936–39 no cambia.

**¿Y las cárceles?** Los presos muertos de hambre eran de más edad (de 26 a 60 años en Valdenoceda), así que esta prueba los deja en su mayoría en la curva del hambre. Con edades de presos en lugar de edades de violencia, el resultado es demasiado impreciso para servir. Las provincias dan una pista:

| R en 1941–42 | 15–44 años | 45–59 años |
|---|---|---|
| 10 provincias con más muertes en prisión | 2,7 (2,1–3,2) | 2,3 (2,0–2,5) |
| 17 intermedias | 1,9 (1,7–2,2) | 2,4 (2,0–2,9) |
| 20 con menos muertes en prisión | 2,1 (1,7–2,6) | 1,7 (1,3–2,2) |

Donde hubo pocas muertes en prisión, R sigue siendo de 2,1 a los 15–44 años. Las cárceles no explican por sí solas que sea mayor que el 1,5 de la sección 6.12.

**Qué significa para la definición.** Las muertes de hombres en prisión superaron en unas 7.800 el nivel de paz en 1941–42. Contarlas como violencia, aunque fueran de hambre, es una decisión (sección 8). Sin ellas, la cifra estaría más cerca de 55.000.

**Límites:**
- **El resultado depende de la forma de la curva,** y nada fuera de estos datos dice cuál es la correcta.
- **Una violencia oculta con edades más altas no se ve.** Queda dentro del hambre.
- **Las edades de 20–24 años son las menos fiables,** porque las mujeres apenas murieron de más. Sin ellas, la violencia es de 52.400 (51.700–59.800).
- **No se puede comprobar con 1946.** Ese año las mujeres jóvenes no murieron de más y no hay con qué escalar la curva.
- **Por provincia,** las muertes violentas de 1941–45 no tienen edad: se reparten con las edades del país.
- **El rango de la posguerra con otros valores de R** (secciones 4.4 y 4.8) sigue calculado con 72.000, así que su extremo alto es algo generoso.

### 6.14 Comprobación: cuánto puede equivocarse el nivel normal (script 149)

**La pregunta.** Todos los cálculos por edad suponen cuántos hombres de 15–44 años habrían muerto sin violencia. La sección 6.3 deja la razón de sexos fija en la de 1933 y 1935, y la 4.5 parte del nivel de preguerra. Las secciones 6.11 y 6.12 usan un cambio gradual entre antes y después de la guerra. Nadie vio el nivel verdadero de esos años. ¿Cuánto puede alejarse de lo supuesto, y cuánto cambiarían las cifras?

**Cuánto se mueve donde se conoce la verdad.** En Colombia, Brasil, México, Estados Unidos y Ecuador se sabe qué muertes fueron homicidios. Se repitió allí el calendario de España: una base de tres años, los años "de guerra" (2 a 5 después), los "de posguerra" (6 a 8 después) y una referencia posterior (13 a 16 después). Se empezó en cada año posible, de 18 a 25 por país.

| Error típico de la razón de sexos supuesta, 15–44 años | Como 1936–39: fija | Como 1936–39: línea | Como 1940–42: fija | Como 1940–42: línea |
|---|---|---|---|---|
| Colombia | 4,5 % | 2,7 % | 6,9 % | 3,4 % |
| Brasil | 2,0 % | 2,0 % | 2,7 % | 2,7 % |
| México | 0,7 % | 0,5 % | 1,6 % | 1,1 % |
| Estados Unidos | 4,2 % | 2,3 % | 6,4 % | 3,4 % |
| Ecuador | 4,6 % | 3,1 % | 6,9 % | 2,3 % |
| **Media** | **3,2 %** | **2,1 %** | **4,9 %** | **2,6 %** |

*Mediana del error, en logaritmos por 100, del total del país. "Fija": la razón se queda en la de la base. "Línea": pasa poco a poco de la de antes a la de después.*

![Error al suponer la razón de sexos, y efecto en la sección 6.3](../figures/09_international/spain_ratio_15_44_drift.png)

**Lo que muestra:**
1. **Una razón fija se equivoca más cuanto más lejos está la base.** En los años de posguerra el error típico es del 4,9 %, y llega a más del 20 % en el peor caso. Con una referencia posterior baja a cerca de la mitad.
2. **España está dentro de lo visto en América.** Su razón subió un 8 % entre 1933–35 y 1947–50, y en los cinco países el cambio típico en ese plazo es también del 8 %.
3. **El cálculo de la sección 6.3 sí era sensible.** Con la línea, el exceso de hombres de 15–44 años baja de 119.500 a 115.000 en 1936–39 y de 59.700 a 53.200 en 1940–42. En 1943–46 baja un tercio, de 36.400 a 24.800. Ahí cuentan también las muertes de parto, que esa sección no separa: con ellas el cambio es del 14 %.
4. **Las cifras finales casi no se mueven.** Se rehicieron las cuentas de las secciones 4.5 y 6.12 con errores sacados de los cinco países:

| Violencia | Publicada, con su intervalo | Con el error del nivel normal añadido |
|---|---|---|
| 1936–39 | 181.100 (177.700–185.400) | 173.900–185.000 |
| 1940–42 | 60.200 (56.100–64.000) | 55.800–64.000 |

*Si el error crece con los años desde 1934 en vez de ser parejo, 1940–42 queda en 54.900–64.000. Si en 1936–39 el nivel ya seguía la línea, la cifra sería de 179.900.*

**Por qué casi no se mueven.** La mayor parte de la violencia está registrada como tal y no depende del nivel normal: 171.600 de 181.100 y 51.900 de 60.200. En la parte oculta, dos efectos se compensan.

*Ejemplo, 1940–42.* Si los hombres de 15–44 años hubieran muerto normalmente un 5 % más de lo supuesto, habría menos exceso que explicar. Pero también habría menos exceso atribuido al hambre, porque R se mide contra ese mismo nivel y bajaría de 1,55 a 1,13. La violencia pasaría de 60.200 a 59.300.

**Límites:**
- **La compensación depende de medir R con el mismo nivel normal.** Con R fijo, un 5 % de error movería la violencia de 1940–42 entre 54.800 y 67.000, y la de 1936–39 entre 173.800 y 190.000.
- **En América los accidentes están dentro de la razón de sexos** y en España están fuera. En Brasil, solo con causas naturales e indeterminadas, los errores con la línea son parecidos: 2,3 % y 1,1 %.
- **Son cinco países,** y los años de comienzo vecinos se parecen entre sí. El tamaño del error es orientativo.
- **Mide el error del total del país.** En una provincia es mayor.

## 7. Las cifras finales

| | 1936–39 | 1940–42 | 1943–46 |
|---|---|---|---|
| Exceso total de muertes | 360.000 (325.000–375.000) | 228.000 (191.000–242.000) | ~0 |
| **Muertes violentas** | **181.000** (178.000–185.000; 160.000–225.000 con otros errores) | **60.000** (56.000–64.000; 52.000–69.000 con otros supuestos) | **29.000** (27.000–33.000)† |
| Registradas como violentas | 158.700‡ | 51.900 | 26.800 |
| Parte inscrita con causa violenta (de la violencia que dejó rastro en el registro) | 88 %‡ | ~86 % | ~90 % |
| Hambre y enfermedad: hombres de más | 22.300 | 44.800 | ~10.000 (1946) |
| Muertes en prisión (ya incluidas arriba; no se suman) | 4.900 | 11.500 | 2.200 |
| Exceso no violento (ambos sexos) | 179.000 | 133.000 + la parte de hambre que el estimador básico contaba como violencia | — |
| **Muertes violentas por año de ocurrencia, con inscripciones tardías (provisional, sección 4.8)** | **239.000; 225.000–250.000** (guerra; 205.000–290.000 con todos los errores) | **39.000; 25.000–55.000** (posguerra, 1940–46 juntos; 22.000–64.000 con otros valores de R) | |
| Inscritas como muerte de guerra | 81.300 | 18.600 | 16.500 (y 7.600 en 1947–61) |

*La fila en negrita con inscripciones tardías va por año de **ocurrencia**; las demás, por año de **registro**. Guerra más posguerra suma 278.000 por año de ocurrencia y 271.000 por año de registro (1936–46). La diferencia son las 7.600 inscritas después de 1946.*

*Rangos: 1936–39, intervalo del 90 % (script 132) y, aparte, del piso registrado al error de la prueba ciega; 1940–42, intervalo del 90 % por el ruido de los datos y de las muertes esperadas (script 135) y, aparte, los extremos con otros valores de R; exceso total, intervalo del 90 % de la simulación. Los intervalos del 90 % no incluyen el error del nivel normal de muertes de hombres jóvenes: con él serían 174.000–185.000 en 1936–39 y 56.000–64.000 en 1940–42 (sección 6.14). Ningún rango incluye las muertes nunca inscritas: en las provincias con desapariciones masivas (Andalucía occidental, Badajoz, Navarra), la violencia real es mayor. †1943–46: registradas como violentas más las ocultas a los 15–44 años, con una referencia entre la de preguerra y la de 1947–50 (sección 6.11); el rango va de ninguna oculta al límite superior del 90 %. ‡Homicidio, guerra y ejecuciones. En 1940–46 se incluye además el aumento de las otras muertes violentas y accidentales; con esa definición, 1936–39 da 171.600 y 95 %.*

**Cómo leer la columna de 1940–42.** El estimador básico atribuía a la violencia unas 95.000–105.000 muertes de hombres. De ellas, ~60.000 son violencia (52.000 registradas y ~8.000 ocultas) y ~45.000 son hambre y enfermedad. Esas 45.000 se suman al exceso no violento.

## 8. Límites y qué falta

**Lo que el método no puede ver:**
- **Las muertes nunca inscritas** (desaparecidos, fosas comunes). El método solo ve las muertes registradas, aunque sea con una causa falsa. Por eso H es un piso en las provincias con desapariciones masivas, con un error hacia abajo de tamaño desconocido que la prueba ciega no mide (se hizo en países con registro casi completo). García-Sanz Marcotegui advierte, por lo mismo, contra el desglose provincial del registro.
- **Quiénes murieron.** Dice cuántos y dónde, no quiénes. No sustituye los recuentos nominales.
- **El hambre en prisión cuenta como violencia.** Los presos muertos de hambre, tifus y tuberculosis eran hombres adultos (en Valdenoceda, 152 muertos, todos hombres de 26 a 60 años; Ríos Frutos y otros, 2008), y Rodríguez Teijeiro (2015) proyecta unas 20.000 muertes en prisión en la inmediata posguerra. Por el criterio de edad y sexo usado aquí caen del lado de la violencia, así que las ~8.000 "ocultas en enfermedades" incluyen la muerte bajo custodia: en 1941–42, unos dos tercios de las de 15–44 años, con mucho margen (sección 6.9). Es una decisión de definición, no un resultado empírico.
- **El suroeste está más subestimado.** Es donde más represión quedó sin inscribir, y muchos presos del sur murieron en cárceles de otras provincias (el 35 % de los muertos de Valdenoceda venía de Ciudad Real), inscritos donde murieron.
- **La violencia de 1940–46 es violencia inscrita en 1940–46.** Al menos 35.000 son muertes de la guerra inscritas tarde. La sección 4.4 da una corrección provisional para el país, y la 4.6, un reparto por provincia con intervalos anchos.

**Lo que falta, por orden de importancia:**
1. **Acotar más R, cuánto más mató el hambre a los hombres jóvenes que a las mujeres.** En 1936–39 pesa poco (sección 4.5). En 1940–42, medido con la tabla XXIII en 1939–40: 1,5 (1,4–1,8) en causas ligadas al hambre. El hambre de 1946 es compatible con ese valor, pero no le pone techo en las causas amplias (sección 6.12). La forma con la edad es compatible con las 60.000 y baja el extremo alto a 69.000 (sección 6.13). Sigue siendo lo que más mueve la cifra de 1940–42, entre 52.000 y 69.000 según cómo se mida, y con los datos transcritos ya no se puede acotar mucho más. Ayudaría saber la edad y la causa de los muertos en prisión, para separar la custodia del hambre.
2. ~~La segunda lectura de los datos por edad y provincia~~: hecha; corrigió 19 de 42.000 celdas. ~~Las provincias con su propia forma por edad~~: hecho con las edades 15–44 de cada provincia (script 99).
3. **Afinar L, las muertes de la guerra inscritas tarde** (sección 4.4). El total nacional ya tiene un mínimo observado (42.600) y un máximo (72.400). El reparto por provincia está hecho (sección 4.6). Los homicidios y ejecuciones de 1940–46 ya están repartidos entre la guerra y la posguerra (sección 4.8); lo menos seguro son las 4.300 ejecuciones judiciales fuera de la retaguardia republicana y 4.700 muertes sin causa definida. Falta entender por qué no aparecen las que se deducen de Salas (108.200, o unas 93.900 sin las ejecuciones de posguerra). La diferencia está sobre todo en sus ejecuciones: faltan al menos 22.700, frente a 13.000 muertes de guerra. Parte de las 108.200 parecen ejecuciones de posguerra. Ayudarían el libro de Salas y una muestra de libros del Registro Civil.
4. **Completar las muertes en prisión.** Ya están cruzadas con el exceso por provincia (sección 6.9): 17.300 en 1939–46, cerca del 13 % de los hombres de más de 1940–42. Es un orden parecido a las 20.000 que proyecta Rodríguez Teijeiro (2015), y es un mínimo: Málaga no informa en 1938–44. No consta si incluye hospitales, campos o ejecutados; en Córdoba, en 1939–40, parece incluir ejecutados. Tampoco hay datos de la provincia de origen, la edad ni la causa. Las Memorias de la Dirección General de Prisiones podrían darlos.
5. **Desplazados y exilio de 1939.** El movimiento entre provincias está corregido en 1936–38 con las muertes por cáncer y los nacimientos (sección 4.7). Faltan 1939 y el exilio. Ayudarían los recuentos de refugiados por provincia de las autoridades republicanas.
6. **Bombardeos:** la tabla por provincia de *España en llamas* (2003), que no está en línea, y una cifra para el camino de Málaga a Almería (1937). La corrección de Badajoz (+9 %) no tiene cifra de bombardeos que la respalde (puede reflejar mujeres de la represión de 1936), y la de Oviedo (+15 %) no tiene recuento del asedio. Las ~9.300 muertes publicadas son un mínimo: solo la Comunitat Valenciana suma 2.065.
7. **Leer en el original** las fuentes que la revisión de literatura solo vio de segunda mano: Salas (1977), Díez Nicolás (1985), Ortega y Silvestre (2006), Del Arco Blanco (2021, 2025) y Ledesma y Leira-Castiñeira (2025, capítulo de pago; solo se leyó el resumen). La lista completa está en la [revisión de literatura](revision_literatura_demografia_historica_espana.html).

## 9. Qué aporta este análisis

### 9.1 Lo que ya se sabía

- **El exceso total de muertes:** unas 345.000 en 1936–39 y 540.000–567.000 hasta 1942 (Salas, 1977; Díez Nicolás, 1985; Ortega y Silvestre, 2006), y ~572.500 hasta 1943 (Maluquer, 2007). Ortega y Silvestre lo separan por provincia y sexo: unas tres de cada cuatro muertes de más fueron de hombres.
- **Las muertes violentas registradas por provincia** (Salas Larrazábal, 1977), a partir de la causa inscrita. Supone que toda muerte violenta se inscribió como tal, lo que la investigación local desmiente: en Sevilla se inscribió el 17–32 % de los asesinados, en Huelva ~51 %, y en general el 30–50 % (García Márquez, 2012; Espinosa, 2008).
- **La represión con nombre y apellido:** 130.199 víctimas franquistas y 49.272 republicanas (Espinosa y Ledesma, 2012), la franquista con la posguerra incluida. Son pisos, y no incluyen el frente.
- **El exceso de posguerra:** "más de 200.000" muertes en 1939–42 (Del Arco Blanco, 2021 y 2025, a partir de Salas, Díez Nicolás y Ortega y Silvestre). Es exceso total, con la represión dentro, no una cifra de hambre. La hambruna se concentró en un arco sur (Andalucía, Extremadura, Murcia, Castilla-La Mancha).
- **La mortalidad en prisión:** unas 7.600 muertes documentadas en 24 provincias y unas 20.000 proyectadas en la inmediata posguerra (Rodríguez Teijeiro, 2015).
- **El exceso de hombres como medida de la violencia:** la idea existe (Kobak y otros, 2025, para Rusia en Ucrania; Hacker, 2011 y 2024, para EE. UU.; Heuveline para Camboya), pero en versión simple: todas las víctimas son hombres, sin contraste con muertes violentas conocidas, y casi siempre nacional. En España no se encontró ningún uso de la razón de sexos de las defunciones como estimador: lo que se sabe de Díez Nicolás (1985) apunta al método clásico de exceso, aunque el original no se ha leído.

**Lo que seguía abierto:** cuánto del exceso de 1940–42 fue represión y cuánto hambre (el propio Del Arco escribe que nadie ha dado una cifra de muertes debidas solo al hambre); cómo se repartieron por edad y sexo; y cuánto pesan los bombardeos, que matan también mujeres.

### 9.2 Hallazgos nuevos

Hasta donde muestra la revisión de literatura (diciembre de 2026), estos resultados no se conocían. Entre corchetes, el veredicto de la revisión.

1. **Una estimación de la violencia de la guerra por provincia y año que no depende de la causa inscrita.** El exceso de hombres de 1936–39 suma 193.000 y ordena las provincias como Salas (correlación 0,93). Sin el hambre y la enfermedad, la violencia del país es de 181.000; ese paso sí usa las causas. Sumando las muertes de guerra inscritas después de 1939, la violencia de la guerra queda en unas 239.000 (225.000–250.000, provisional): hasta donde muestra la revisión, es la primera estimación que corrige a la vez las causas falsas, el hambre y el retraso de la inscripción. Comparte con Salas el punto ciego de las muertes nunca inscritas. [Complementa.]
2. **Qué parte de la violencia registrada se inscribió como violenta, con incertidumbre.** El 88 % en 1936–39, una vez descontada el hambre (82 % sin descontarla), al menos el 64 % en 1940 y al menos cerca de la mitad en 1941–46. No es la cobertura de toda la violencia: los estudios locales dan entre el 17 % y el 51 % de los asesinados inscritos alguna vez. [Choca con la lectura original, que hablaba de "cobertura del registro"; reformulado.]
3. **La separación de hambre y violencia en la posguerra.** De los ~105.000 hombres de más de 1940–42, unos 60.000 (56.000–64.000; 52.000–69.000 con otros supuestos) murieron por violencia (52.000 inscritos en causas violentas y ~8.000 ocultos en enfermedades) y unos 45.000 por hambre y enfermedad, la mayoría en 1941. Antes solo se podía decir que la cifra estaba entre lo inscrito y el exceso de hombres. Las ~8.000 ocultas incluyen el hambre en prisión. [Complementa; sin precedente: Del Arco escribe que nadie ha dado una cifra de muertes debidas solo al hambre.]
4. **La huella por edad del hambre y de la violencia en España.** La violencia inscrita pone siempre el 37–39 % de su exceso de hombres en 25–34 años; el exceso de 1941 en enfermedades crece con la edad. En las causas ligadas al hambre, la mortalidad de los hombres de 15–44 años subió 1,5 veces más que la de las mujeres (1,4–1,8) en 1939–40. A los 45–59 años la desventaja creció en cada episodio: 1,0 en 1939–40, 1,3 en 1941–42 y 2,4 o más en 1946. [Complementa: sin antecedente español, coherente con la síntesis de 25 hambrunas de Spears, Conley y Mazurana (2021) y con Grecia 1941–42.]
5. **El suroeste tuvo otra posguerra.** En Cádiz, Sevilla, Málaga, Badajoz, Huelva y Córdoba la violencia es el 46 % del exceso de hombres de 1940–42, frente al 78 % en el resto del país (porcentajes para comparar regiones, no con el total nacional): ahí pesó más el hambre, aunque la violencia registrada no fuera menor. [Confirma el arco sur de la literatura; la proporción es nueva. Matiz: ahí la represión no inscrita fue mayor.]
6. **Dónde quedó registrada la violencia de la posguerra, y cuánta era de la guerra.** Desde 1941 la violencia que no es homicidio está en "otras muertes violentas o accidentales" (11.400 hombres de más en 1941, unos 6.000 al año después), un rubro que las cifras de homicidio no recogen. El 93 % de ese exceso son muertes de guerra inscritas tarde y ejecuciones judiciales. [Se confirma: las ejecuciones siguen hasta 1945, y "choque con la fuerza pública" se inscribía como eufemismo en 1939–44. El calendario de la inscripción tardía, con un segundo pico en 1944, no se contrastó en la revisión.]
7. **El peso de los bombardeos y los asedios en el recuento.** Tomar del registro las mujeres víctimas sube el total nacional solo un 1,7 %, pero corrige Oviedo (+15 %), Barcelona (+9 %) y Madrid (+5 %). El registro ya contiene a las víctimas de los grandes bombardeos de Barcelona y Madrid. [Complementa: el orden de magnitud cuadra; Badajoz y Oviedo, sin contraste.]
8. **Las crisis de mortalidad, con todas las edades juntas, bajan la razón de sexos.** Pasó en paz, en la guerra y en el hambre de 1941 en Galicia y Canarias. El efecto de un hambre que mata más hombres solo se ve dentro de cada edad: a los 15–44 años, en las provincias con poca violencia, el hambre subió la mortalidad de los hombres unas dos veces más que la de las mujeres. [Complementa: reconcilia a Zarulli y otros (2018), que sitúan la ventaja femenina en la infancia, con Spears y otros (2021), que la sitúan en los adultos.]
9. **Cuándo funciona el método.** Una prueba ciega en cinco países con causas conocidas muestra que acierta (error de 0–25 %) cuando la violencia sube de golpe, pesa mucho y está cerca de la base, y falla con crisis que cambian la composición por sexo de las demás muertes. Ninguna aplicación anterior del método se había puesto a prueba así. [Complementa: sin precedente encontrado; responde a la crítica de Spears y otros (2021) a los estudios de Camboya, según la cual más muertes de hombres no implican necesariamente más violencia.]
10. **Datos abiertos y verificados.** Defunciones por provincia y sexo (1926–46), causas violentas (1933–40), grupos de causas (1933–46), causa por edad (nacional) y edad 15–44 por provincia (leída dos veces a ciegas), todas verificadas contra los totales impresos. No encontramos ninguna base legible por máquina con estos datos. [Se confirma: la HMD solo tiene España a escala nacional y la HCD solo causas modernas; falta revisar las *Estadísticas históricas de España* de Carreras y Tafunell.]
11. **La razón de sexos normal cambió con la guerra.** A los 15–44 años pasó de 107 a 116 hombres por cada 100 mujeres en las muertes no violentas, y en 1951–60 seguía en 113–114. Con una referencia posterior desaparece el exceso sin explicar de 1943–45, y 1946 queda como un segundo año de hambre. [Sin contrastar todavía en la revisión de literatura.]
12. **Dónde se inscribieron tarde las muertes de la guerra.** Diez provincias reúnen el 65 % de las 42.600. En la retaguardia republicana de Jaén, Almería, Murcia y Alicante, las tardías superan a toda la violencia inscrita en 1936–39. [Coincide con lo que se deduce de Salas, correlación 0,85; la revisión de literatura no lo ha contrastado.]
13. **Cuánto pesaron los desplazados en el exceso de cada provincia.** Las muertes por cáncer y los nacimientos, dos series independientes, señalan las mismas provincias llenas y vacías (correlación de 0,83 en 1937). Cerca de un tercio del exceso no violento del sureste republicano era más población, y en Madrid la crisis fue peor de lo que parecía. [Sin contrastar todavía en la revisión de literatura.]
14. **De quién eran los homicidios inscritos en la posguerra.** La zona, los recuentos nominales, el sexo y la edad indican que la mayoría eran víctimas de la zona republicana inscritas tarde, no violencia de posguerra. [Sin contrastar todavía en la revisión de literatura.]

### 9.3 Lo que no puede aportar

- **Las muertes nunca inscritas.** Si una provincia no registró a sus fusilados de ninguna forma, el método tampoco los ve.
- **Los nombres.** Es un método demográfico; complementa los recuentos nominales, no los sustituye.
- **Cuánta violencia de 1943–46 es de posguerra.** De las 29.000 muertes violentas inscritas en esos años, al menos 16.500 son de la guerra inscritas tarde. Las demás no se pueden fechar (sección 6.11).
- **Certeza sobre la novedad.** La [revisión de literatura](revision_literatura_demografia_historica_espana.html) no encontró precedentes para la separación de hambre y violencia, la huella por edad ni la prueba ciega, pero leyó varias fuentes clave solo de segunda mano. Los trabajos recientes más cercanos, de Cebolla-Boado y Manzano (2025, *Demographic Research*; 2026, *Sociological Science*), no compiten: usan como exposición a la guerra las muertes por operaciones militares de Salas por provincia, porque no hay una medida provincial validada. Son usuarios potenciales de estas estimaciones.

### 9.4 Dónde está la contribución, según la literatura

La parte más expuesta es la cifra de la guerra: comparte fuente con Salas y es un piso donde la represión fue más dura. El hueco que la literatura confirma está en la posguerra: nadie ha separado el hambre de la violencia, nadie ha medido la huella por edad del hambre española y nadie ha validado fuera de muestra un estimador de exceso masculino. Por eso el análisis se presenta mejor como una medida de lo que el registro civil del franquismo registró, cómo lo registró y qué parte del exceso de hombres no se explica por el hambre, que como un recuento cerrado de la violencia.

## Anexo: dónde está cada cosa

| Qué | Script | Tablas (`output/tables/`) | Figura (`figures/09_international/`) |
|---|---|---|---|
| Defunciones por provincia y sexo | 79 | — | `spain_deaths_province_sex_1936-1942.png` |
| Estimador básico y exceso | 80 | `intl_spain_excess_male_1936-1946.csv`, `intl_spain_excess_split_1936-1946.csv` | `spain_excess_male_deaths.png`, `spain_excess_split.png` |
| Comparación con la literatura | 81, 81b | `intl_spain_literature_comparison.csv` | `spain_literature_comparison.png` (81), `spain_literature_section_5_1.png` (81b) |
| Prueba ciega en cinco países | 82 | `intl_blind_test_spain_estimator*.csv` | `intl_blind_test_spain_estimator.png` |
| Causas violentas registradas | 83 | `intl_spain_causes_check.csv` | `spain_causes_check.png` |
| Incertidumbre | 84 | `intl_spain_uncertainty*.csv` | `spain_uncertainty.png` |
| Bombardeos y mujeres víctimas | 85 | `intl_spain_bombing_*.csv` | `spain_bombing.png` |
| Modelo de estados ocultos | 87 | `intl_spain_state_space*.csv` | `spain_state_space.png` |
| Mapa | 89 | — | `maps/map_spain_1936-1939.png` |
| Edades 15–44 | 91 | `intl_spain_ages_15_44_*.csv` | `spain_ages_15_44.png` |
| Crisis y razón de sexos | 95 | `intl_spain_crisis_sex_ratio*.csv` | `spain_crisis_sex_ratio.png` |
| Exceso por causa | 93 | `intl_spain_cause_*.csv` | `spain_cause_excess.png`, `spain_cause_male_excess.png` |
| Inscripción tardía, prisiones y provincias por encima de Salas | 113 | `intl_spain_late_registration*.csv`, `intl_spain_provinces_above_salas_causes.csv` | `spain_late_registration.png` |
| Inscripción tardía por provincia y diferencia con Salas | 139 | `intl_spain_late_registration_provinces*.csv`, `intl_spain_late_registration_salas_*.csv` | `spain_late_registration_provinces.png` |
| Desplazados y exceso no violento por provincia | 140 | `intl_spain_displaced_provinces*.csv` | `spain_displaced_provinces.png` |
| Homicidios y ejecuciones de la guerra inscritos en 1940–46 | 141 | `intl_spain_late_homicides*.csv` | `spain_late_homicides.png` |
| Hambre y violencia oculta según la edad, 1939–42 | 142 | `intl_spain_hunger_age_*.csv` | `spain_hunger_age_profile.png` |
| Pico de hombres jóvenes por causa, 1936–40 | 143 | `intl_spain_hidden_war_years_*.csv` | `spain_hidden_war_years.png` |
| Datos disponibles | 94b | — | `spain_data_availability.png` |
| Causa, sexo y edad | 96 | `intl_spain_cause_age_*.csv` | `spain_cause_age_excess.png`, `spain_cause_age_male_excess.png` |
| Hambre y violencia 1940–42 | 97 | `intl_spain_hunger_violence_*.csv` | `spain_hunger_violence_provinces.png` |
| R por provincia, provincias con sus edades, intervalos | 99 | `intl_spain_hunger_ratio.csv`, `intl_spain_hunger_violence_own_ages.csv`, `intl_spain_violence_1940_1942_intervals.csv` | `spain_hunger_ratio.png`, `spain_hunger_violence_own_ages.png` |
| R con las causas de 1939–40 y violencia de 1940–42 | 118 | `intl_spain_hunger_ratio_causes.csv`, `intl_spain_hunger_ratio_transport.csv`, `intl_spain_violence_1940_1942_ratio.csv`, `intl_spain_violence_1940_1942_steps.csv`, `intl_spain_nonviolent_excess_provinces.csv` | `spain_hunger_ratio_causes.png` |
| Muertes en prisión y exceso por provincia | 119 | `intl_spain_prison_national.csv`, `intl_spain_prison_provinces.csv`, `intl_spain_prison_regression.csv` | `spain_prison_provinces.png` |
| Hambre y enfermedad en 1936–39 | 132 | `intl_spain_hunger_ratio_1936_1939.csv`, `intl_spain_violence_1936_1939.csv`, `intl_spain_violence_1936_1939_years.csv`, `intl_spain_violence_1936_1939_provinces.csv` | `spain_hunger_war_years.png` |
| Hambre de 1946 y violencia de 1940–42 | 135 | `intl_spain_hunger_ratio_1946.csv`, `intl_spain_violence_1940_1942_hunger_1946.csv`, `intl_spain_violence_1940_1942_main.csv` | `spain_hunger_1946.png` |
| Error del nivel normal a los 15–44 años | 149 | `intl_spain_ratio_15_44_*.csv` | `spain_ratio_15_44_drift.png` |
| Referencia de posguerra y violencia de 1943–46 | 134 | `intl_spain_nonviolent_sex_ratio_1926_1960.csv`, `intl_spain_excess_1943_1950.csv`, `intl_spain_violence_1943_1946.csv`, `intl_spain_excess_1946_causes.csv` | `spain_postwar_reference.png` |
| Transcripción (sesión de datos) | 92, 94, 98, 100–112 | `data_input/reference/spain_*.csv` | — |

*La prueba de las crisis se escribió como 93 en otra rama y se renumeró 95 al fusionar; el gráfico de datos disponibles, como 94, y pasó a 94b.*

Datos de entrada: `data_input/reference/spain_*.csv`, cada uno con sus notas en `_notes.md`.
