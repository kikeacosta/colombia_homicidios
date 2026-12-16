# Métodos (razón de sexos de las defunciones para separar violencia de hambre/epidemia) y datos abiertos de mortalidad española 1926–1946

Nota de alcance: unas 25 llamadas a herramientas. Lectura de texto completo solo en tres documentos: la documentación de HMD España (Glei et al., act. 2025), la documentación de HCD España (Gómez Redondo et al., 2023) y Spears, Conley y Mazurana (2021). Lo demás viene de resúmenes, fichas o fragmentos de buscador, y se marca como "[resumen/secundaria]". El PDF de Ortega y Silvestre (USC) no respondió (timeout). Lo que sé de memoria y no pude verificar está solo en "Gaps".

## (a) Novedad del estimador H = (M − ρF)/(π − ρ(1−π)): precedentes del exceso masculino / razón de sexos de las defunciones

### Takeaway
Los precedentes encontrados usan la forma simple: el exceso masculino respecto de una razón de sexos o de supervivencia de referencia, casi siempre a escala nacional o estatal. Ninguno tiene un parámetro explícito π (fracción de víctimas que son hombres) que corrija las víctimas femeninas, y ninguno contrasta el resultado provincia-año con muertes violentas registradas. El caso más cercano en "separar causa por sexo" es el de Camboya (Heuveline 1998; de Walque 2004), que una revisión de 2021 critica precisamente por inferir violencia de un exceso masculino. Esto apoya la afirmación de novedad, con la salvedad de que la búsqueda no fue exhaustiva.

### Cited Findings
- **Kobak, D. et al., "War Fatalities in Russia in 2022–2023 Estimated Via Excess Male Mortality: A Research Note", *Demography*, DOI 10.1215/00703370-11862998.** Usa la razón M/F de las defunciones, extrapola la tendencia 2015–19 como línea de base y calcula el exceso masculino sobre lo esperado según la mortalidad femenina observada. Resultado: 58.500 ± 2.500 muertes masculinas en exceso en 2022–23 (20.600 en 2022 y 37.900 en 2023), con exceso en todos los grupos de 15 a 49 años. En la práctica supone que todas las víctimas son hombres (equivale a π = 1) y no hay validación externa por subunidades. [resumen/secundaria] — [Exeter ORE](https://ore.exeter.ac.uk/repository/handle/10871/137603); [DOI](https://doi.org/10.1215/00703370-11862998); [Meduza](https://meduza.io/en/feature/2024/06/28/double-the-dead)
  - Ojo con el año: un resultado de búsqueda lo asigna a *Demography* vol. 62 con publicación en línea en 2024. Hay que confirmar si citar 2024 o 2025 (Crossref: https://api.crossref.org/works/10.1215/00703370-11862998).
- **Hacker, J. D. (2011), "A Census-Based Count of the Civil War Dead", *Civil War History* 57(4).** Compara la razón de supervivencia intercensal hombres/mujeres de 1860–70 con el promedio de 1850–60 y 1870–80, y atribuye a la guerra el exceso de pérdida masculina. Estimación central: 752.000, con un rango de 618.000 a 879.000. El autor advierte que la elección del estándar "normal" de diferencial por sexo "introduce un gran margen de error". El método es nacional y no está validado contra registros. [secundaria: JALA 42(2), 2021] — [JALA](https://journals.publishing.umich.edu/jala/article/id/2299/)
- **Hacker et al. (2024), "New estimates of US Civil War mortality from full-census records", *PNAS*, DOI 10.1073/pnas.2414919121.** Usa censos completos y da 698.000 muertes, más las primeras estimaciones por estado para varones blancos nativos. Es el precedente más cercano a nuestra desagregación subnacional, aunque se basa en supervivencia intercensal y no en defunciones anuales con contraste de muertes violentas. Hay datos de replicación en Harvard Dataverse. [resumen] — [PNAS](https://www.pnas.org/doi/10.1073/pnas.2414919121); [PMC](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11621511/); [Dataverse](https://dataverse.harvard.edu/dataset.xhtml?persistentId=doi%3A10.7910%2FDVN%2FRK7UG3)
- **Karlinsky, A. y Torrisi, O. (2023), "The Casualties of War: An Excess Mortality Estimate of Lives Lost in the 2020 Nagorno-Karabakh Conflict", *Population Research and Policy Review* 42(3), DOI 10.1007/s11113-023-09790-2.** Calcula el esperado 2020 por edad y sexo con la mortalidad 2015–19. Resultado: unas 6.500 muertes en exceso a edades 15–49 (Armenia ≈2.800, Azerbaiyán ≈3.400, Artsaj ≈310), concentradas en varones jóvenes; en Armenia, los hombres de 15–19 años suman ≈38% del exceso. Es exceso por edad y sexo, no un estimador de razón de sexos. [resumen] — [PMC](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10171164/); [LSE](https://researchonline.lse.ac.uk/id/eprint/118719)
- **Camboya.** Heuveline (2015, *Population Studies* 69(2):201–218) estima por reconstrucción estocástica una mediana de 1,9 millones de muertes en exceso (IC95% 1,2–2,8 M), el 21% de la población expuesta. [resumen] — [IDEAS](https://ideas.repec.org/a/taf/rpstxx/v69y2015i2p201-218.html)
  - De Walque (2004, World Bank WPS3446) concluye que la mayor mortalidad de varones adultos indica una gran proporción de muertes violentas. [resumen] — [Banco Mundial](https://documents1.worldbank.org/curated/en/924261468743657099/pdf/wps3446.pdf)
  - Spears, Conley y Mazurana (2021) dicen que Heuveline ("Between One and Three Million", 1998) y de Walque "asumieron que la mayor mortalidad masculina en Camboya implicaba mayor uso de violencia directa". Lo critican porque tomaron como modelo una hambruna (Punjab) con desventaja femenina y añaden que "más hombres muriendo no implica necesariamente más violencia". [texto completo] — [WPF Occasional Paper 36](https://worldpeacefoundation.org/wp-content/uploads/2024/03/Genderfamine-and-mortality-2021120634.pdf)
  - Esta crítica es pertinente para nosotros: es justo el supuesto que nuestro test ciego pone a prueba.
- **Finlandia (Turpeinen 1986), "Mortality in Finland 1808–1809, 1917–1918 and 1939–1945", *Finnish Yearbook of Population Research*.** En las tres crisis juntas, el exceso masculino fue de 164.500 (≈80%) y el femenino de 40.500 (≈20%). En 1917–18 el exceso "ya recaía claramente en los varones", incluidas las ejecuciones y las muertes en campos de prisioneros posteriores a mayo de 1918. Es una descomposición por sexo del exceso, no un estimador de violencia. [fragmento] — [journal.fi](https://journal.fi/fypr/article/view/44810)
- **Irak.** Hagopian et al. (2013, *PLoS Medicine*) encuentran una razón de sexos de 8,5 hombres por mujer en las muertes violentas, frente a 2,1 en todas las causas tras la invasión, y unas 500.000 muertes en exceso entre 2003 y 2011. Es un parámetro empírico útil para π: π ≈ 8,5/9,5 ≈ 0,89 en violencia de conflicto. [resumen] — [PLoS Med](https://journals.plos.org/plosmedicine/article?id=10.1371%2Fjournal.pmed.1001533)
- **España.** Díez Nicolás estima 345.000 muertes en exceso en 1936–39 y 214.000 en 1939–42; Ortega y Silvestre (2006), 346.000 y 194.000; Salas Larrazábal, 343.500 y 223.200 (cifras citadas por del Arco 2021, *Journal of Contemporary History* 56(1), DOI 10.1177/0022009419876004). Ninguna de estas fuentes describe un estimador por razón de sexos con π. [secundaria] — [del Arco 2021](https://digibug.ugr.es/bitstream/handle/10481/65285/DEL%20ARCO%20Famine%20in%20Spain%20During%20Franco's%20Dictatorship%20FINAL.pdf)
  - Un artículo de *Demographic Research* vol. 53, art. 35, cita que unas tres de cada cuatro muertes en exceso españolas fueron masculinas, una proporción más alta que en Francia o Italia durante la Segunda Guerra Mundial. [fragmento] — [Demographic Research 53(35)](https://www.demographic-research.org/volumes/vol53/35/53-35.pdf)
  - Ortega y Silvestre (USC 2005, "Las consecuencias demográficas de la Guerra Civil") señalan que el trabajo provincial de Díez Nicolás compara la mortalidad provincial con el nivel de 1935. [fragmento] — [USC](https://www.usc.es/estaticos/congresos/histec05/a2_ortega_silvestre.pdf)
  - Existe un trabajo reciente de Manzano y Cebolla-Boado (2026, *Sociological Science* 13:1354–1381) sobre la violencia de la guerra civil, con suplemento. No revisé su contenido. — [suplemento](https://sociologicalscience.com/download/volume-13/november/supplemental_materials/SocSci_v13_1354to1381_supp.pdf)
- **Datos desagregados por género.** Ormhaug, Meier y Hernes (PRIO 2009), "Armed Conflict Deaths Disaggregated by Gender", es una revisión de la desagregación por sexo de muertes de conflicto. El fragmento sugiere que las mujeres serían cerca de un cuarto de la mortalidad de conflicto en algún estudio citado, pero el texto estaba fragmentado y no lo verifiqué. — [PRIO/ETH](https://www.files.ethz.ch/isn/109997/Armed%20Conflict%20Deaths%20Disaggregated%20by%20Gender.pdf)

### Inferences
- El diferencial formal de nuestro estimador frente a la literatura encontrada es triple: (i) el término π, que reconoce víctimas femeninas y corrige el denominador; (ii) la aplicación provincia × año; (iii) la validación contra muertes violentas observadas, más el test ciego multipaís. El único precedente subnacional hallado (PNAS 2024, por estado) no tiene contraste con registros de violencia.
- La crítica de Spears et al. a Heuveline y de Walque ("más hombres muriendo ≠ violencia") puede citarse como motivación: nuestro test ciego mide empíricamente cuándo falla ese supuesto (COVID, envejecimiento, opioides).
- El valor de Irak (8,5:1) y el reparto finlandés (80/20) dan rangos plausibles para π: alrededor de 0,8–0,9 en conflicto con víctimas civiles.

### Gaps
- No verifiqué McCaa (2003, "Missing millions: the demographic costs of the Mexican Revolution", *Mexican Studies/Estudios Mexicanos* 19(2)) ni Díez Nicolás (1985, *REIS*), los dos citados por el usuario. Tampoco sé si Díez Nicolás usa la razón de sexos explícitamente.
- Precedentes probables que no pude verificar en esta ronda (son de memoria, hay que comprobarlos):
  - Bosnia: Tabeau y Bijak (2005, *European Journal of Population*, "War-related deaths in the 1992–1995 armed conflicts in Bosnia and Herzegovina"). Encontré la ficha Springer s10680-005-6854-3 en los resultados pero no la abrí.
  - Guerra civil y hambrunas rusas y soviéticas: Andreev, Darsky y Kharkova; Adamets.
  - Pérdidas de la Primera y la Segunda Guerra Mundial: Vallin y Meslé (Francia, Ucrania); Vallin, Meslé, Adamets y Pyrozhkov (2002, *Population Studies*, crisis ucranianas).
  - Bangladés 1971 (Matlab).
  - Guatemala y Perú (CVR, Ball et al., sistemas múltiples, no razón de sexos).
  - La Violencia en Colombia.
  - Siria: Guha-Sapir et al. (*Lancet Global Health* 2018) sobre la razón de sexos de civiles muertos.
- No encontré ningún enfoque bayesiano o de espacio de estados con la razón de sexos como señal. Lo más cercano es la reconstrucción estocástica de Heuveline (2015).
- No encontré trabajos sobre Irlanda (1916–23) ni sobre la guerra civil griega con este método.

## (b) Validación de un estimador de exceso masculino en contextos con datos conocidos (test ciego)

### Takeaway
No encontré ningún trabajo que valide de forma sistemática un estimador de exceso masculino o razón de sexos frente a muertes violentas conocidas en varios países, ni que delimite cuándo falla. La literatura reconoce cualitativamente la sensibilidad a la línea de base (Hacker) y a la confusión por COVID (Kobak), sin medirla empíricamente.

### Cited Findings
- Hacker (2011) declara que la elección del estándar comparativo del diferencial de supervivencia "tiene un gran impacto en la estimación final" y da un rango de 618.000 a 879.000 (±17% respecto de 752.000). Es un análisis de sensibilidad, no una validación. — [JALA](https://journals.publishing.umich.edu/jala/article/id/2299/)
- Kobak et al. separan la guerra del COVID-19 extrapolando la tendencia 2015–19 de la razón M/F. Es decir, tratan el cambio de composición por sexo de la mortalidad no violenta como un problema de tendencia, sin validarlo externamente. Según Meduza, la razón M/F venía cayendo antes de 2022. [secundaria] — [Exeter ORE](https://ore.exeter.ac.uk/repository/handle/10871/137603); [Meduza](https://meduza.io/en/feature/2024/09/10/russia-had-one-of-the-world-s-highest-life-expectancy-gender-gaps-then-putin-sent-hundreds-of-thousands-of-men-to-war)
- Un preprint de 2024 (arXiv 2409.08779) señala que los estudios previos sobre muertes de conflicto identifican fuentes de sesgo "pero no apuntan en general a estimar la magnitud de estas incertidumbres". Propone una elicitación de expertos, que no es una validación empírica. [resumen] — [arXiv](https://arxiv.org/pdf/2409.08779)
- Spears et al. (2021) advierten que los patrones por sexo de un caso no se pueden extrapolar a otro, con Camboya y Punjab como ejemplo. Eso es un argumento cualitativo a favor de validar fuera de muestra. — [WPF](https://worldpeacefoundation.org/wp-content/uploads/2024/03/Genderfamine-and-mortality-2021120634.pdf)

### Inferences
- Nuestro test ciego en cinco países (error de 0–25% cuando la violencia sube bruscamente cerca de la base; fallos con COVID, envejecimiento y opioides) parece no tener equivalente publicado. Los fallos que encontramos coinciden con las dos debilidades que la literatura solo menciona: la línea de base (Hacker) y el cambio de composición no violenta (Kobak/COVID).

### Gaps
- No revisé si Karlinsky y Torrisi, o el *World Mortality Dataset* (Karlinsky y Kobak 2021, *eLife*), hacen algún contraste con conteos oficiales de bajas. Tampoco busqué validaciones de este tipo en México o Colombia con datos de homicidios del registro civil.

## (c) Diferenciales por sexo y edad en hambrunas y epidemias

### Takeaway
La literatura coincide con nuestro patrón dentro de cada edad: la ventaja femenina en hambruna (FMA) es mayor en adultos en edad plena y crece con la severidad cuando la causa dominante es la inanición. Zarulli et al. (2018), en cambio, atribuyen la mayor parte de la brecha de e0 a la infancia. Nuestro resultado de que las crisis bajan la razón de sexos agregada por la composición etaria, pero triplican el riesgo relativo masculino en adultos y apenas lo mueven en viejos, es coherente con Hionidou (Grecia), Valaoras (Atenas) y la síntesis de Spears et al. Ninguno lo cuantifica como "multiplicador de 2–3 en adultos frente a 1,0–1,5 en viejos".

### Cited Findings
- **Zarulli, V. et al. (2018), "Women live longer than men even during severe famines and epidemics", *PNAS* 115(4):E832–E840, DOI 10.1073/pnas.1701535115.** Estudia siete poblaciones: esclavos de Trinidad (s. XIX), Ucrania 1933, Suecia 1772–73, Islandia 1846 y 1882, Irlanda 1845–50, y otra. Las mujeres tienen menor mortalidad en casi todas las edades y una e0 entre 6 meses y casi 4 años mayor; la excepción parcial son los esclavos de Trinidad. La mayor parte de la ventaja viene de la mortalidad infantil. [resumen + PMC] — [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC5789901); [MPIDR](https://www.demogr.mpg.de/en/publications_databases_6118/publications_1904/journal_articles/women_live_longer_than_men_even_during_severe_famines_and_epidemics_5989/)
- **Macintyre, K. (2002), "Famine and the female mortality advantage", en T. Dyson y C. Ó Gráda (eds.), *Famine Demography: Perspectives from the Past and Present*, Oxford UP, pp. 240–259** (Spears et al. dan p. 240; las páginas exactas del capítulo deben verificarse). Revisa la literatura y concluye que "en la mayoría de los casos hay FMA", pero que rara vez se analiza por qué. [secundaria vía Spears et al.] — [WPF](https://worldpeacefoundation.org/wp-content/uploads/2024/03/Genderfamine-and-mortality-2021120634.pdf)
- **Spears, K., Conley, B. y Mazurana, D. (2021), "Gender, Famine and the Female Mortality Advantage", World Peace Foundation / Feinstein Center, Occasional Paper 36 (25 hambrunas). [texto completo]** — [WPF](https://worldpeacefoundation.org/wp-content/uploads/2024/03/Genderfamine-and-mortality-2021120634.pdf)
  - La FMA es más pronunciada cuanto más severa es la crisis, sobre todo cuando domina el hambre y no la enfermedad.
  - Donde aparece, la FMA es proporcionalmente mayor en adultos en edad plena, sea cual sea la causa.
  - La mortalidad infantil en hambruna es más sensible a normas sociales y al perfil de enfermedades.
  - En Grecia (Hionidou), tanto en adultos como en ancianos las mujeres murieron en menor número y más tarde en la crisis.
  - El tifus afecta más severamente a los hombres, al igual que la tuberculosis y la neumonía.
  - Dyson, en cinco hambrunas del sudeste asiático (1896–1975) con malaria o cólera, encontró que la mortalidad aumentó sobre todo en la infancia tardía y la adultez, en especial entre varones.
  - Ó Gráda encuentra FMA en Irlanda aun con enfermedades infecciosas como causa principal.
  - Pitkänen encontró FMA en una de tres hambrunas finlandesas.
  - No hay FMA en Finlandia 1808–09 (soldados excluidos de los datos), Bangladés 1971 ni Etiopía 1984–85.
  - En Países Bajos, las muertes de guerra fueron el 70% del exceso en septiembre–diciembre de 1944; de enero a mayo de 1945 dominó el hambre, con la guerra todavía en el 30%. Los varones tuvieron mayor mortalidad durante todo el periodo.
  - Punjab 1896–97 (Sami 2002, *EPW* 37(26)) es un caso raro de desventaja femenina, explicado por discriminación.
- **Ekamper, P., Bijwaard, G., van Poppel, F. y Lumey, L. H. (2017), "War-related excess mortality in The Netherlands, 1944–45: New estimates of famine- and non-famine-related deaths from national death records", *Historical Methods* 50(2):113–128.** Es un precedente directo de separar hambre y violencia con registros de causa de muerte en una crisis mixta. [citado en Spears et al.; no lo leí]
- **Hionidou, V. (2006), *Famine and Death in Occupied Greece, 1941–1944*, Cambridge UP.** Incluye razones de defunciones H/M por edad en Siros (tabla 9.3b), muertes de hambruna por edad en Siros (agosto 1941–diciembre 1942) frente a 1936–39 (tabla 9.4b) y el porcentaje mensual de defunciones masculinas. Es el comparador más directo para nuestro "multiplicador por edad". [índice del libro] — [CUP front matter](https://assets.cambridge.org/052182/9321/frontmatter/0521829321_frontmatter.htm)
  - Hionidou (1995), "The demography of a Greek famine: Mykonos 1941–42", *Continuity and Change*. — [CUP](https://resolve.cambridge.org/core/journals/continuity-and-change/article/demography-of-a-greek-famine-mykonos-19411942/2CFF99D2F3971CA786CD4EEDF702E0AC)
- **Valaoras, V. G. (1946), "Some effects of famine on the population of Greece", *Milbank Memorial Fund Quarterly* 24(3).** Da defunciones por edad y sexo en Atenas y El Pireo entre 1940 y 1944. En algunos meses de la hambruna, la mortalidad femenina fue solo la mitad de la masculina, y el aumento entre los jóvenes fue pequeño comparado con las fuertes pérdidas entre adultos mayores. [fragmento] — [Milbank PDF](https://www.milbank.org/wp-content/uploads/mq/volume-24/issue-03/24-3-Some-Effects-of-Famine-on-the-Population-of-Greece.pdf)
- **Hipótesis de la grasa corporal (*Journal of Biosocial Science*, 2013, "Sex- and age-related mortality profiles during famine: testing the 'body fat' hypothesis").** La FMA observada en varias hambrunas abarca un rango mucho mayor que el que predice el modelo, y el patrón por edad es "completamente opuesto" al predicho. [resumen] — [CUP](https://www.cambridge.org/core/journals/journal-of-biosocial-science/article/sex-and-agerelated-mortality-profiles-during-famine-testing-the-body-fat-hypothesis/A409DECD25516115F91DCF7115ADDE62)
- **Pitkänen, K. J. y Mielke, J. H. (1993), "Age and sex differentials in mortality during two nineteenth century population crises", *European Journal of Population* 9(1):1–32** (Finlandia). [citado en Spears et al.]
- **Ucrania 1932–34: Rudnytskyi, Levchuk, Wolowyna, Shevchuk y Kovbasiuk (2015), *Canadian Studies in Population*.** Estiman 3,9 M de muertes en exceso y 0,6 M de nacimientos perdidos, con un exceso rural del 16,5% y urbano del 4,0% de la población de 1933. Se basan en reconstrucciones por edad y sexo (censos de 1926, 1937 y 1939). [resumen] — [CSP](https://journals.library.ualberta.ca/csp/index.php/csp/article/view/21772)
  - Levchuk y Wolowyna (2020, Cambridge) comparan las estructuras por edad del exceso relativo urbano y rural. [resumen] — [CUP](https://www.cambridge.org/core/product/F5C798BC03F12BB0D08CB24DE3D13F00)
  - Spears et al. mencionan que las autoridades soviéticas prohibieron referirse al tifus, probablemente la principal causa de muerte.
- **España: del Arco López, M. Á. (2021), "Famine in Spain During Franco's Dictatorship, 1939–52", *Journal of Contemporary History* 56(1), DOI 10.1177/0022009419876004.** Es el marco histórico del hambre de 1939–42. [texto en Digibug, solo leí fragmento] — [Digibug](https://digibug.ugr.es/bitstream/handle/10481/65285/DEL%20ARCO%20Famine%20in%20Spain%20During%20Franco's%20Dictatorship%20FINAL.pdf)

### Inferences
- Nuestra distinción entre la razón de sexos agregada (que baja en crisis por la mayor letalidad en niños y viejos, donde la razón es cercana a 1) y el riesgo relativo dentro de cada edad (que sube en adultos) reconcilia a Zarulli, para quien la ventaja femenina está sobre todo en la infancia, con Spears, Hionidou y Valaoras, para quienes la FMA es máxima en adultos. Puede presentarse como un efecto de composición tipo Simpson que la literatura no explicita.
- El tifus (1941 en España) afecta más a los hombres según Spears et al. Por eso, que el hambre y el tifus suban el riesgo relativo masculino adulto amenaza la identificación de H en 1940–42: el exceso masculino no violento sube. Es coherente con nuestros fallos del test ciego cuando cambia la composición no violenta.

### Gaps
- No obtuve cifras de multiplicadores por edad de Hionidou (Siros), Leningrado, Países Bajos, Bengala 1943, China 1959–61, la URSS 1946–47 ni Finlandia 1868. Tampoco revisé las tablas por sexo de Rudnytskyi et al. (2015).
- No encontré el documento de UN IGME (2023) sobre patrones de edad y sexo de las muertes de crisis.
- No revisé Mokyr y Ó Gráda (2002, "What do people die of during famines: the Great Irish Famine in comparative perspective", *European Review of Economic History* 6(3), de memoria) ni Ó Gráda (2009), *Famine: A Short History*.

## (d) Bases de datos abiertas de defunciones españolas por provincia, sexo, edad y causa, 1926–1946

### Takeaway
Confirmamos que no hay una base legible por máquina provincia × sexo × edad × causa para 1926–46. La HMD tiene España nacional por sexo y edad simple desde 1908, sin dimensión provincial ni causa. La HCD (causas) para España cubre solo el periodo moderno. INEbase Historia ofrece los anuarios y volúmenes del MNP solo como PDF escaneado. La propia documentación de HCD/HMD confirma que las tablas provinciales por causa y sexo se publicaron en papel en 1900–07 y 1919–39, y que los datos de 1936–39 son "los más dudosos del siglo XX", con registro tardío hasta 1941. Esto valida nuestra transcripción como contribución.

### Cited Findings
- **HMD España (Glei, Gómez Redondo, Argüeso y Canudas-Romo; últ. rev. Lonstrup, 5 feb 2025, "About mortality data for Spain"). [texto completo]** — [HMD ESPcom](https://mortality.org/File/GetDocument/hmd.v6/ESP/Public/InputDB/ESPcom.pdf)
  - Defunciones anuales de la población de hecho por sexo y edad simple: 1908–1930 (0…100, 101+), 1931–1940 (0…110, 111+) y 1941–1950 (0…104 y grupos quinquenales hasta 119), solo a nivel nacional.
  - Las defunciones incluyen las muertes militares ocurridas en territorio español (por ejemplo, en la guerra civil) y excluyen las de españoles residentes fuera.
  - Durante la guerra, el registro de algunas defunciones se retrasó hasta 1941. Los datos son razonablemente buenos salvo durante la guerra y justo después, y hay amontonamiento de edades (peor en mujeres) antes de los sesenta.
  - Las muertes infantiles desde 1930 están corregidas por "falsos nacidos muertos".
- **HCD España (Gómez Redondo, Faus-Bertomeu, Poniakina y Cámara Izquierdo, act. 16/04/2023, "About Spain Data on Causes of Death"). [texto completo]** — [HCD ESP_bd](https://www.mortality.org/File/GetDocument/hcd/data/ESP/docs/ESP_bd.pdf)
  - Las estadísticas de defunción por causa y sexo se publicaron con el mismo detalle para España y para cada provincia en 1900–1907 y 1919–1939. En 1908–1918 solo hay clasificaciones abreviadas para las capitales de provincia.
  - Desde 1930 hay dos listas: 189 causas por sexo y 38 causas por sexo y edad (cita a Blanes 2007).
  - La CIE-4 rige de 1931 a 1950, porque la quinta revisión (1938) nunca se aplicó por la guerra.
  - Cita textual: "The numbers of deaths corresponding to 1936–1939 MNP are the most doubtful of the 20th century, as violent deaths are not properly registered" (Gómez Redondo 1992; Mirón et al. 2002).
  - La serie de causas que publica la HCD para España es moderna: el documento de fuentes cita al INE para 1980–2012.
- **INEbase Historia (INE).** Los volúmenes anuales del MNP están disponibles como PDF (por ejemplo 1938, 1939 [ed. 1943], 1941, 1942, 1949) y hay un índice de publicaciones del MNP y de anuarios. Según Ortega y Silvestre, los datos definitivos de 1936–1939 solo se publicaron en el Anuario Estadístico de 1943. No hay tablas descargables (CSV o PC-Axis) para estos años. — [INEbase Historia](https://www.ine.es/inebaseweb/welcome.do?language=0); [MNP 1939](https://www.ine.es/inebase_historia/1939.pdf); [índice MNP](https://ine.es/inebase_historia/mnp.htm); [Ortega y Silvestre, USC](https://www.usc.es/estaticos/congresos/histec05/a2_ortega_silvestre.pdf)
- **Diego Ramiro Fariñas (CSIC).** No encontré ninguna base provincial de mortalidad por causa 1900–1950 descargable atribuible a él. Sus trabajos relacionados son: la metodología de clasificación de causas (*Revista de Demografía Histórica* 2003, once localidades de Alicante, Madrid y Toledo); la mortalidad infantil provincial de 1900 (con Sanz Gimeno, 1997); la tesis "La evolución de la mortalidad en la España interior 1785–1960" (1998); y la base individual de causas de muerte de Madrid 1905–1927 (*HLCS*). — [Dialnet RDH 2003](https://dialnet.unirioja.es/descarga/articulo/778743.pdf); [HLCS Madrid 1905–1927](https://hlcs.nl/article/view/25002); [perfil Digital.CSIC](https://digital.csic.es/cris/rp/rp10561)
- **Otros recursos relacionados (ninguno es una base provincia × sexo × edad × causa 1926–46).**
  - Clasificación CCHM (Classification of Causes of Historical Mortality), propuesta de codificación de registros históricos. — [PMC](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7156050/)
  - "Provincial health inequalities in Spain since 1860" (UPNA) construye series provinciales de tasas brutas de mortalidad. — [UPNA](https://academica-e.unavarra.es/server/api/core/bitstreams/85eaab04-732e-41c2-ad40-194e72401fa1/content)
  - "Regional development and mortality decline in Spain (1860–1950)", EPC 2006. — [EPC](https://epc2006.eaps.nl/papers/60091)
  - Mortalidad infantil y temperatura en la España rural 1920–1950 (*Scientific Reports* 2026), con datos locales. — [Nature](https://www.nature.com/articles/s41598-026-61393-x)
  - La mortalidad en la infancia durante la guerra civil (*REIS*): empeoró en casi todas las provincias, sobre todo en Andalucía y Levante. — [REIS](https://reis.cis.es/index.php/reis/article/download/306/483)

### Inferences
- Nuestras series transcritas superan lo disponible en cuatro dimensiones: (1) defunciones por provincia y sexo 1926–46; (2) causas violentas por provincia 1933–40; (3) 18 grupos de causa 1933–46 y causa × edad nacional; (4) edades simples 15–44 por provincia. La HMD solo da el total nacional por edad y sexo, útil para comprobar la consistencia de nuestras sumas nacionales.
- La advertencia de HCD sobre el registro de muertes violentas en 1936–39 y el registro tardío hasta 1941 (HMD) justifica usar H como estimador independiente del registro de causa violenta. También avisa de que el contraste "H frente a violentas observadas" mide en parte el subregistro y no solo el error de H.

### Gaps
- No pude verificar estos recursos:
  - Nicolau, "Población, salud y actividad", en Carreras y Tafunell (eds.), *Estadísticas históricas de España* (2ª ed. 2005), probablemente con series nacionales y algunas provinciales en CD o Excel.
  - Proyectos de Blanes ("La mortalidad en la España del siglo XX", tesis 2007) y de Dopico y Reher.
  - Proyectos de Cabré y de Gómez Redondo (1992, *La mortalidad infantil española en el siglo XX*).
  - Un posible "Mapa de la mortalidad provincial" y HISDBAS.
  - La serie de causas del MPIDR para España (Vallin/Meslé, Kirk).
  - Repositorios en Zenodo o Digital.CSIC con el MNP provincial 1936–46. Busqué en general y no hallé ninguno.
- No confirmé si la cobertura de INEbase Historia para 1936, 1937, 1940 y 1943–46 está completa.

## Addendum 2026-12-16: Manzano y Cebolla-Boado

- Cebolla-Boado y Manzano (2025), *Demographic Research* 53(35): 1113-1144, DOI 10.4054/DemRes.2025.53.35 [texto completo]. Efectos de la guerra en fratría, trabajo infantil y mortalidad infantil (ES-91, regresión en discontinuidad). Intensidad de la guerra: provincias por encima/debajo de la mediana del % de población muerta en operaciones militares según Salas (1977). No estiman violencia.
- Manzano y Cebolla-Boado (2026), "Violent Conflict and Family Investment in Education", *Sociological Science* 13: 1354-1381 [solo resumen; el PDF y el suplemento dan 404]. Inversión educativa; diseño parecido.
- Conclusión: no compiten; son usuarios potenciales de una medida provincial de violencia.
