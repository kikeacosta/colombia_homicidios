# ¿Qué tan nueva es la contribución? Literatura sobre estimar mortalidad violenta a partir de la mortalidad por sexo

Revisión rápida, 2026-11-25. Pregunta: ¿hay trabajos o métodos que estimen la mortalidad violenta cuando solo se tiene la mortalidad total por sexo, a nivel nacional y subnacional? Se leyeron resúmenes y fichas, no los textos completos (ver "Límites" al final).

## Conclusión

La idea de fondo —que el exceso de muertes masculinas aproxima las muertes violentas— ya existe. Lo que no encontré es un **estimador calibrado y validado** que traduzca el cociente de sexo en tasas de mortalidad violenta para violencia **endémica**, a nivel subnacional y para muchos años. Ese es el espacio para la contribución.

## Trabajos parecidos, de más a menos cercanos

### 1. Sobremortalidad masculina como estimador de muertes de guerra

El antecedente más directo; es lo que citarán quienes revisen el trabajo.

- **Kobak et al. (2025, *Demography* 62(2)), Rusia 2022–23.** Proyectan la tendencia 2015–19 del cociente hombre/mujer de las defunciones y toman el exceso masculino como muertes de guerra: 58.500 ± 2.500. Casi la misma idea, pero para un choque nacional con un periodo base de "paz". El resultado es sensible a cómo se construye la base.
- **Hacker (2011) y la revisión en PNAS (2024), Guerra Civil de EE. UU.** Cocientes de supervivencia por sexo entre censos de la década de la guerra frente a las vecinas. La versión de 2024 ajusta por migración para dar estimaciones por estado.
- **Karlinsky y Torrisi (2023, *Population Research and Policy Review* 42:41), Nagorno-Karabaj 2020.** Exceso de muertes por edad y sexo con el registro civil, frente a la tendencia 2015–19.
- **España, Guerra Civil.** Ortega y Silvestre: sobremortalidad por sexo y provincia a partir del MNP y los censos de 1930 y 1940; unas tres de cada cuatro muertes en exceso fueron masculinas. Díez Nicolás estimó unos 300.000 varones muertos violentamente en 1936–41 a partir de las tasas de las defunciones inscritas (cifra vista solo citada de segunda mano en una web partidista; verificar en la obra original).
- **México, Revolución.** McCaa (2003): proyección inversa, 2,1 millones de pérdida demográfica 1910–21, con el exceso de muertes separado por sexo (unos 900 mil hombres y 500 mil mujeres).
- **Colombia, La Violencia.** Oquist (1978), unas 190–200 mil muertes 1946–66; Romero-Prieto y Meisel-Roca (2019, Banco de la República) a partir de los censos.

Rasgos comunes: un episodio puntual medido contra un periodo de paz; se supone que todo el exceso masculino es violento; no hay calibración contra muertes violentas observadas ni validación fuera de muestra; casi siempre a nivel nacional.

### 2. Modelos de composición de causas

- **Salomon y Murray (2002, *Population and Development Review* 28(2):205–228).** Predicen la proporción de lesiones (Grupo 3) por edad y sexo a partir del nivel de la mortalidad general y del ingreso, con 1.576 país-años de la OMS.
- **CODEm (GBD) y GHE (OMS)** siguen esa línea con covariables.

Diferencia: usan el **nivel** de la mortalidad, no el **cociente de sexo**, como señal, y suavizan, así que no capturan picos de violencia. El GBD modela los conflictos aparte, con bases de eventos ("fatal discontinuities").

### 3. Reclasificación de causas mal definidas

- **"Homicídios ocultos" de Cerqueira (IPEA, Brasil).** Reclasifican las muertes violentas de intención indeterminada con modelos multinomiales y aprendizaje automático (por ejemplo, 43,6 % de ellas serían homicidios en 1996–2021). Es otro problema: requiere microdatos con causa codificada.

### 4. Patrones por edad y sexo de las muertes en crisis

- **UN IGME (2023), *Age-sex patterns of crisis deaths*.** Perfiles por edad y sexo de muertes en crisis; sirven para repartir un total conocido, no para inferirlo.

### 5. Descomposiciones

- **Aburto y Beltrán-Sánchez (2016, *Health Affairs*; 2019, *AJPH*), México; Canudas-Romo.** Miden el efecto de los homicidios sobre la esperanza de vida y la brecha entre sexos, por estado. Descriptivos; requieren conocer la causa.

## Qué parece nuevo

1. **No necesita un periodo de paz de referencia.** El método clásico mide el exceso contra una base limpia que Colombia, México o Brasil no tienen. Un modelo cociente → tasa violenta, calibrado donde hay causa y aplicado donde no la hay, resuelve eso.
2. **Subnacional y jerárquico**, con validación de que los niveles municipales y departamentales coinciden. La literatura es casi toda nacional (solo la revisión de PNAS 2024 baja a estados).
3. **Validación contra muertes violentas observadas**, con error fuera de muestra. Ningún trabajo del grupo 1 lo hace.
4. **Tratamiento de los factores que confunden la señal:** completitud del registro por sexo, residencia frente a ocurrencia, cociente de las causas no violentas, placebo con las edades 50–79.
5. **Uso histórico:** reconstruir la violencia donde solo hay defunciones por sexo (anuarios 1915–1965).

## Riesgos para la novedad y cómo enfrentarlos

- **Alcance.** La calibración contra el MSE (`notas_calibracion_cociente_sexo_mse.md`) muestra que el cociente solo detecta la violencia **registrada**. El método imputa la causa; no corrige el subregistro. Presentarlo así.
- **Comparar con alternativas sencillas:** (a) sobremortalidad masculina contra una tendencia base, como Kobak et al.; (b) un modelo de composición tipo Salomon y Murray; (c) las estimaciones del GBD. Si el modelo no les gana, la contribución se debilita.
- **Probar que funciona fuera de Colombia.** La base de mortalidad de la OMS trae sexo y causa por país: prueba transnacional sin datos nuevos. España 1936–39 (datos de la sesión de España) como prueba histórica; México y Brasil para el nivel subnacional.
- **Prioridad.** El repositorio es público y está indexado: una búsqueda web lo devolvió como "precedente" del método. Considerar una prepublicación para fijar la prioridad.

## Reproducir Kobak et al. como referencia de comparación

Método (según el artículo y la reseña de Meduza; no se encontró el código): por grupo de edad 15-49, ajustar una tendencia lineal al cociente defunciones masculinas / femeninas en el periodo base (2015-19), extrapolarla al año de interés, multiplicar por las defunciones femeninas observadas para obtener las masculinas esperadas y restar de las masculinas observadas. Excluyen el VIH.

Con `output/mortalidad_colombia/mortalidad_colombia_edad.csv.gz` (defunciones por sexo y edad, nacional, departamental y municipal) es trivial de implementar. El problema es conceptual: en Colombia no hay periodo base sin violencia, así que la versión literal mide el **cambio** de la violencia respecto de la base, no su nivel. Variantes para usarlo como referencia: (a) bases móviles y comparar el exceso con el cambio observado en muertes violentas; (b) cociente de referencia de las causas no violentas o de departamentos poco violentos, para estimar niveles.

## Separar causas violentas y no violentas en shocks superpuestos

**No es novedoso por sí solo.** Kobak et al. usaron el cociente hombre/mujer justamente para separar las muertes de guerra del exceso por covid en Rusia 2022-23. La literatura sobre la Guerra Civil española lo hace de forma implícita (represión y frente frente a hambre e infecciones), y UN IGME se apoya en que guerras, epidemias y hambrunas tienen perfiles de edad y sexo distintos.

**Lo que sí se puede aportar es hacerlo explícito y validado.** Si en un periodo de shock hay V muertes violentas en exceso y N no violentas, con proporciones masculinas p_v y p_n:

- exceso masculino = V·p_v + N·p_n
- exceso femenino = V·(1−p_v) + N·(1−p_n)

Dos ecuaciones, dos incógnitas. La separación funciona porque el contraste es grande (cociente cercano a 12 en homicidio frente a 1,1-2 en los shocks no violentos: covid 1,5-2, hambre y gripe de 1918 también con más hombres adultos), pero la incertidumbre sobre p_n pasa directo a V.

**Kobak como caso particular.** Su estimador es M_obs − r·F_obs, con r el cociente hombre/mujer esperado. En términos de la descomposición:

**Kobak = V·[p_v − r(1−p_v)] + N·[p_n − r(1−p_n)]**

1. **Subestima cuando la violencia también mata mujeres.** Las violentas femeninas inflan F_obs y las masculinas esperadas. En Rusia p_v ≈ 1 y no importa. En la Guerra Civil (Ortega y Silvestre: ~81 mil mujeres en exceso frente a ~264 mil hombres), con p_v ≈ 0,85 y r ≈ 1,3, Kobak recupera ~65 % de V y ~77 % de las violentas masculinas (valores ilustrativos; calcular con los r reales por edad). En Colombia, con p_v ≈ 0,92, recuperaría ~82 % de V.
2. **Confunde violencia con hambre** salvo que el shock no violento mantenga el cociente normal (p_n/(1−p_n) = r). Hambre y tifus en 1939-42 cargaron más a los hombres adultos: Kobak atribuiría parte a la violencia. Restringir a 15-49 reduce el sesgo pero no lo elimina.
3. **Ruido en unidades pequeñas.** Kobak estima cada unidad por separado; un modelo jerárquico combina información entre provincias o municipios.

La descomposición contiene a Kobak como el caso p_v = 1 y shock no violento con cociente igual al normal. **Planteamiento para el artículo:** "generalizamos la separación de Kobak et al., hacemos explícitos sus supuestos y los relajamos, y validamos con causas conocidas", no "proponemos distinguir causas violentas y no violentas".

**Validación posible en Colombia:** 2020-21 (covid y violencia superpuestos, con causa registrada). Ahí se conocen V, p_v y p_n, y se puede medir el sesgo de Kobak y la ganancia de la descomposición.

## ¿Qué aporta al caso español?

Menos de lo que parece. Ya existen la sobremortalidad por sexo y provincia (Ortega y Silvestre), las violentas registradas por provincia con correcciones (Salas Larrazábal), la estimación de Díez Nicolás y los recuentos nominales de la represión (historiografía local; Juliá, Casanova, Preston). España tiene un periodo base de paz (1926-35), así que para los años de guerra Kobak por provincia daría resultados parecidos, salvo los sesgos 1 y 3 de arriba.

Aportes posibles:

1. **Posguerra 1939-42:** ejecuciones superpuestas con hambre y tifus; caso de libro para la descomposición y donde las cifras están más discutidas.
2. **Estimación independiente por provincia y año con incertidumbre**, para contrastar con Salas y con los recuentos nominales.
3. **España como prueba fuera de muestra del método** (otro país, otro siglo, otro tipo de violencia). Probablemente el aporte más valioso, pero para el artículo metodológico.

Lo que no puede aportar: las muertes nunca inscritas (desaparecidos, fosas), porque el cociente solo ve las muertes registradas; y los soldados muertos en el frente pueden estar en registros militares, inscritos en otra provincia o tarde. Revisar cómo trata el MNP las inscripciones fuera de plazo y el lugar de inscripción antes de prometer cifras provinciales. Pendiente: búsqueda dedicada en la literatura demográfica española reciente.

## Límites de esta revisión

Solo resúmenes y fichas, no textos completos. Falta cubrir bien trabajos subnacionales en Brasil o México que usen el cociente de sexo, y la historia demográfica de otros países (Finlandia 1918, por ejemplo). Antes de afirmar que el método es "el primero", hacer una búsqueda sistemática en Scopus o Google Scholar.

## Fuentes

- Kobak et al., *War Fatalities in Russia in 2022–2023 Estimated Via Excess Male Mortality*: https://read.dukeupress.edu/demography/article/62/2/335/398920/War-Fatalities-in-Russia-in-2022-2023-Estimated
- *New estimates of US Civil War mortality from full-census records* (PNAS 2024): https://www.pnas.org/doi/10.1073/pnas.2414919121
- Hacker, *A Census-Based Count of the Civil War Dead* (reseña): https://journals.publishing.umich.edu/jala/article/2299/galley/591/download/
- Karlinsky y Torrisi, *The Casualties of War* (Nagorno-Karabaj): https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10171164/
- Ortega y Silvestre, *Las consecuencias demográficas de la Guerra Civil*: https://www.usc.es/estaticos/congresos/histec05/a2_ortega_silvestre.pdf
- Díez Nicolás, citado de segunda mano (web partidista): https://fnff.es/memoria-historica/victimas-de-la-guerra-civil-la-izquierda-historiografica-y-la-necesidad-de-un-genocidio/
- McCaa, *Missing millions*: https://users.pop.umn.edu/~rmccaa/missmill/mxrev.htm
- Salomon y Murray 2002: https://ideas.repec.org/a/bla/popdev/v28y2002i2p205-228.html
- UN IGME, *Age-sex patterns of crisis deaths*: https://data.unicef.org/wp-content/uploads/2023/09/UN-IGME-Working-Paper.-Age-sex-Patterns-of-Crisis-Deaths.pdf
- GBD, métodos de lesiones: https://pmc.ncbi.nlm.nih.gov/articles/PMC5973968
- IPEA, homicídios ocultos (TD 3015): https://repositorio.ipea.gov.br/bitstream/11058/14016/13/TD_3015_Web.pdf
- Aburto y Beltrán-Sánchez, México 2005–2015: https://pmc.ncbi.nlm.nih.gov/articles/PMC6366518
- Romero-Prieto y Meisel-Roca / Oquist (resumen): https://www.politicaelectoral.com/es/colombia/conceptos-politicos/historia-politica-de-colombia/bogotazo-y-la-violencia
- Repositorio del proyecto: https://github.com/kikeacosta/colombia_homicidios
