---
title: "Mapa del proyecto y utilidad de cada componente"
lang: es
---

*16 de diciembre de 2026. Basado en los scripts de `code/` y en los informes de `documents/`.*

## 1. Cuatro proyectos en un repositorio

El repositorio reúne cuatro proyectos que comparten código, datos y carpetas de salida:

1. **Reconstrucción demográfica de Colombia**: población y mortalidad desde los censos y los anuarios.
2. **Modelo de homicidios de Colombia a partir de la razón de sexos de las defunciones.**
3. **Aplicación del modelo a las Américas**: Brasil, México, Estados Unidos y Ecuador.
4. **Aplicación a España, 1936–1946.**

Solo los números de los scripts y el prefijo `intl_` los separan.

![Mapa del proyecto: datos, métodos, resultados y comparaciones](../figures/00_proyecto/mapa_proyectos.svg)

### Cómo leer el gráfico

- **Cada columna es un proyecto** y se lee de arriba abajo: datos (gris), métodos (morado) y resultados (verde). Los números son los scripts de `code/`.
- **La flecha de la reconstrucción al modelo de estados ocultos** es la completitud del registro. Esa completitud entra *después* del modelo (script `67`), no en su estimación (sección 3).
- **La flecha del modelo de estados ocultos de Colombia (`65`) a las Américas** es el script `70`, que convierte el núcleo del modelo en funciones aplicables a cualquier país.
- **La flecha de las Américas a España** indica que el modelo de estados ocultos de España (`87`) usa esas mismas funciones.
- **La banda de abajo** compara tres métodos en los países donde se conocen las causas de muerte. De esa comparación salen tres lecciones que vuelven al modelo de Colombia.

## 2. Lo que no cabe en el gráfico

**Una sola ecuación para todos los métodos.** Las muertes violentas son casi todas de hombres. Por eso la razón hombres/mujeres de todas las defunciones depende de tres cantidades:

- *v*, qué parte de las muertes es violenta;
- π, la proporción de hombres entre las víctimas;
- *r*, la razón de sexos de las muertes no violentas.

Los tres métodos (estados ocultos, regresión simple y estimador directo) despejan *v* de esa misma identidad contable. Lo que los distingue es cómo tratan *r*, que no se observa en los años sin causas de muerte:

- **El modelo de estados ocultos** sigue *r* como una cantidad que cambia despacio.
- **El estimador directo** lo fija en un periodo base.
- **La regresión simple** no usa la identidad y aprende una pendiente por unidad.

**El modelo de Colombia tuvo dos generaciones:**

- **El modelo municipal (`07`, 1985–2017)** fue el punto de partida. Su pregunta, por qué solo funciona después de 1998, llevó al análisis de completitud.
- **El modelo departamental de estados ocultos (`65`, 1915–2019)** es el que se lleva a otros países y a España.

El README todavía describe solo el primero.

**La prueba ciega (`82`) va en sentido contrario al resto.** Sale de España hacia las Américas: aplica el estimador directo, tal como se usó en España, donde se conocen las causas de muerte.

**El reparto municipal de 1958–1960 (`66`)** es un cuarto uso de la identidad contable. Reparte los homicidios de cada departamento entre sus municipios.

**España tiene dos partes.** La recolección de datos (OCR de los volúmenes del INE: `92`, `94`, `98`, `code/spain_ocr/`) va en su propia sesión. Todo el modelamiento va en la sesión de modelamiento.

## 3. ¿Qué tanto aporta cada componente?

Hay dos maneras de mejorar el modelo de Colombia:

- **entrenarlo mejor:** mejor ajuste y menor error en la validación;
- **corregir el nivel de lo que estima:** de homicidios registrados a homicidios totales.

Conviene separar las dos. La tabla da un veredicto por componente: alto, medio, bajo o nulo.

| Componente | Scripts | ¿Mejora el ajuste del modelo de Colombia? | ¿Corrige el nivel de sus estimaciones? | Valor como producto propio | Veredicto para el conjunto |
|---|---|---|---|---|---|
| Anuarios y censos transcritos | `historical/` | **Alto.** Son los datos con que `65` aprende antes de 1979 | — | Alto: datos abiertos únicos | **Alto** |
| Completitud del registro | `10`–`19`, `33`, `36` | **Nulo.** Añadirla al modelo municipal mueve la correlación en 0,002 o menos | **Medio.** +3 a 10 % en el país, ~+45 % en el Caribe (`67`) | Alto: explica por qué falla antes de 1998 | **Medio** |
| Reconstrucción y base de mortalidad | `21`–`47`, `60`–`63` | **Nulo.** `65` no la lee | **Indirecto.** Aporta las tasas ajustadas y la mortalidad infantil del índice de `67` | Alto: serie demográfica propia | **Medio** (por su valor propio) |
| Modelo municipal | `07`, `08`, `15` | — (es otro modelo) | — | Medio: municipios 1985–2017 | **Medio** |
| Modelo de estados ocultos | `65`, `67`, `69` | Es el núcleo | Sí, con `67` | Alto | **Alto** |
| Reparto municipal 1958–1960 | `66` | — | — | Bajo: el error de asignación baja de 20,5 % a 18,6 % | **Bajo** |
| Validación en las Américas | `70`–`78` | **Bajo en las cifras.** La versión logit las cambia menos de 1 % | **Alto en la confianza.** Muestra que los intervalos hacia atrás son estrechos y que antes de 1966 la razón de sexos aporta poco | Medio | **Alto** |
| Comparación de tres métodos | `86`, `88`, `90` | Nulo | Nulo | Bajo: confirma lo de `72` | **Bajo** (apéndice) |
| Prueba ciega del estimador | `82` | Nulo | Nulo | Alto para España: es lo que pedirá un revisor | **Medio** |
| España, estimador directo | `80`, `84`, `85` | Nulo | Nulo | Medio: contraste independiente de las causas | **Medio** |
| España, estados ocultos | `87` | Nulo | Nulo | Alto: estimación principal y parte registrada (82 %) | **Alto para España** |
| España, hambre y violencia | `91`–`99` | Nulo | Nulo | Alto: es el hallazgo más nuevo | **Alto para España** |

### Detalles que no caben en la tabla

**La reconstrucción ni entrena el modelo de Colombia ni mejora su ajuste.** El modelo de estados ocultos (`65`) lee los anuarios transcritos, la Policía, la OMS y las estadísticas vitales. No lee la base `mortalidad_colombia` ni la reconstrucción por cohortes. Su único uso es posterior a la estimación:

- `65` estima los homicidios entre las defunciones *registradas*.
- Luego `67` los lleva a homicidios *totales* con la fórmula total = registrados × completitud^(−θ), con θ = 0,47 estimado contra la Policía.
- El índice de completitud anterior a 1985 se construye con las tasas nacionales ajustadas (`42`), la mortalidad infantil por departamento y los censos. Eso sí sale del proyecto de reconstrucción.

Se probó la alternativa de ajustar los datos antes de estimar. El total nacional de 1950–1997 cambia 0,1 % y cada unidad menos de 1 % (`modelo_homicidios_departamental.md`, §6), así que no hay ganancia en ese camino.

**Dónde podría aportar más la reconstrucción.** Las tasas de homicidio de `65` usan la población de los censos sin corregir por omisión, que va de 4 % a 12 % según el censo. Usar la población reconstruida como denominador corregiría ese sesgo. Ese uso no está implementado.

**La completitud no mejora el ajuste, pero sí explica la falla anterior a 1998.** Con la completitud y su interacción con la razón de sexos (`15`), la correlación entre lo observado y lo predicho pasa, por ejemplo, de 0,8687 a 0,8694 en los departamentos con completitud menor de 0,5 en 1985–1997. Su valor es explicativo: la falla de los años noventa en el Caribe es de subregistro, no de mala codificación de las causas. También permite corregir el nivel.

**La validación en las Américas no cambia las cifras de Colombia, pero cambia cuánto confiar en ellas:**
- La razón de sexos ayuda cuando la violencia supera ~10 % de las muertes, como en Colombia en 1979–2019. Antes de 1966 la violencia pesa 2–3 %, así que la serie de La Violencia descansa en los anuarios y no en la razón de sexos.
- Los intervalos del 90 % hacia atrás contienen el valor real solo el 65 % de las veces. Falta ampliarlos en `65`.
- La versión logit, adoptada en `65`, sube la cobertura en 1979–84 de 0,71 a 0,77.

**La comparación de tres métodos se puede reducir.** Todo lo que aporta cabe en una frase: el modelo de estados ocultos gana o empata casi siempre, y el estimador directo solo compite por encima de ~10 % de violencia y sobre totales de varios años. Además, `88` repite el orden de `72`, y `90` aporta sobre todo una figura.

**En España, el estimador directo ya no es la cifra principal.** El modelo de estados ocultos da 192.900 muertes violentas en 1936–39, frente a 193.500 del directo, y no da valores negativos en las provincias con poca violencia. Los dos cuentan como violencia el hambre que mató más hombres; al descontarla quedan 181.000 (`132`). El directo sigue siendo útil por dos razones:
- no usa las causas inscritas, y por eso su coincidencia con Salas valida a las dos fuentes;
- es la base del cálculo por edad y causa con que se separa el hambre de la violencia en 1940–42.

**España aporta poco al modelo de Colombia.** La excepción es una lección de `95` y `82`: las crisis de mortalidad (el COVID, el hambre) pueden mover la razón de sexos de las muertes no violentas, y el modelo leería ese movimiento como violencia.

**Una cautela sobre toda la validación.** Todavía no es del todo fuera de muestra. Los parámetros no se reestiman sin cada bloque, y la razón nacional no violenta se filtra a los bloques ocultos. Los errores reportados son algo optimistas.

## Fuentes en el repositorio

- `documents/reporte_validacion_internacional.md`: los tres métodos y las pruebas.
- `documents/reporte_prueba_ciega_estimador_espana.md`: España y la prueba ciega.
- `documents/modelo_homicidios_departamental.md`: el modelo `65` y la corrección por subregistro.
- `output/tables/model_completeness_fit_by_period.csv`: el modelo municipal con y sin completitud.
