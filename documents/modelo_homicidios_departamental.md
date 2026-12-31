---
title: "Modelo de homicidios por departamento, 1915-2019: qué es y cómo funciona"
date: 2026-12-31
lang: es
maxwidth: 62em
header-includes: |
  <style>
  img { max-width: 100%; height: auto; }
  table { font-size: 0.9em; margin: 1em 0; }
  th, td { padding: 0.3em 0.6em; vertical-align: top; }
  math[display="block"] { margin: 1em 0; }
  </style>
---

Estado: prototipo. Describe el modelo tal como está en `code/65_homicide_backcast_dept.R` y los dos pasos que
se apoyan en él: `code/67_homicide_underregistration.R` (de homicidios registrados a totales) y
`code/66_homicide_munic_1958_1960.R` (reparto municipal de 1958-1960). Las cifras son las de las tablas de
`output/tables/` a la fecha del documento.

# 1. Qué hace, en pocas líneas

- Estima cuántos homicidios se registraron cada año, de 1915 a 2019, en cada una de 15 unidades territoriales
  (departamentos, algunos agrupados).
- Lo hace combinando cuatro fuentes que por separado son incompletas: los anuarios estadísticos, la Policía,
  las estadísticas vitales (EEVV) y la razón de sexos de las defunciones, la de todas las edades y la de 15 a 44 años.
- La pregunta de origen era si la razón de sexos de las defunciones por todas las causas permite predecir
  homicidios donde no hay causa de muerte. La respuesta del modelo es: **desde 1985, sí; en 1954-1984, algo; en
  1946-1953, no**. La serie histórica se sostiene sobre todo en los anuarios y en la Policía.
- **Desde el 29 de diciembre de 2026 el modelo principal usa también las defunciones de 15 a 44 años** (la versión que en la
  sección 5.4 se llama SYC). Al ocultarle los homicidios, el error baja de 21 % a 18 % en 1954-1965 y de 20 % a 15 % en
  1979-1984 respecto del modelo anterior.
- **El mismo día se añadieron homicidios recién transcritos y se corrigieron dos errores de los datos** (sección 3). Los totales
  por periodo casi no cambian desde 1923; cambian Valle en 1959, Cundinamarca con Bogotá y los Santanderes en 1945 y 1974-1975.
- El modelo estima homicidios **registrados**. Un segundo paso los convierte en homicidios **totales** con la
  regla de subregistro del proyecto (la opción C, sección 6). Se dan además cuatro escenarios para comparar.

# 2. La idea de partida: por qué la razón de sexos habla de homicidios

Cerca de nueve de cada diez víctimas de homicidio son hombres. Las demás causas de muerte se reparten entre
hombres y mujeres de forma mucho más pareja. Por eso, cuando en un lugar aumentan los homicidios, las
defunciones masculinas crecen más que las femeninas y la razón entre unas y otras sube, aunque nadie haya
anotado la causa de muerte.

Esto se puede escribir como una identidad contable. Las defunciones de cada sexo son la suma de las no
violentas y las violentas:

$$D_M = N_M + \pi H \qquad\qquad D_F = N_F + (1-\pi)\,H$$

| Símbolo | Significado |
|---|---|
| $D_M$, $D_F$ | defunciones registradas de hombres (masculinas) y de mujeres (femeninas), por todas las causas |
| $N_M$, $N_F$ | defunciones no violentas de hombres y de mujeres |
| $H$ | homicidios |
| $\pi$ | proporción de los homicidios cuyas víctimas son hombres. Se fija en 0,90; en los datos va de 0,87 a 0,92 |

La razón de sexos de las defunciones es $R = D_M / D_F$. Para ver cómo depende de los homicidios conviene
definir dos cantidades:

- $\rho = N_M / N_F$, la **razón de sexos no violenta**: la que habría si no hubiera homicidios.
- $h = H / (D_M + D_F)$, la **proporción de homicidios** dentro de todas las defunciones.

Con ellas, la identidad de arriba se convierte en:

$$R \;=\; \frac{(1-h)\,\rho \;+\; h\,\pi\,(1+\rho)}{(1-h) \;+\; h\,(1-\pi)\,(1+\rho)}$$

Esta fórmula no es un supuesto estadístico: es aritmética. Dice cuánto vale la razón de sexos observada si se
conocen la razón no violenta y la proporción de homicidios. El modelo la usa al revés: observa $R$ y trata de
deducir $h$.

**Ejemplo.** Con una razón no violenta de 1,05:

| Homicidios como % de las defunciones | Razón de sexos resultante |
|---|---|
| 0 % | 1,05 |
| 1 % | 1,07 |
| 3 % | 1,10 |
| 15 % | 1,33 |

El ejemplo muestra el límite de la idea. En la Colombia de 1985-1997 los homicidios eran cerca del 15 % de las
defunciones y movían la razón de sexos de 1,05 a 1,33: una señal enorme. En 1923-1965 eran entre 0,4 % y 3 %, y
la movían de 1,05 a 1,10 como mucho. La razón de sexos de un departamento cambia de un año a otro entre 2 % y
5 % por motivos que nada tienen que ver con la violencia, así que una señal de ese tamaño queda tapada por el
ruido.

**Por qué ayuda la edad.** Entre los 15 y los 44 años muere poca gente por otras causas, y ahí se concentran las víctimas. A
esas edades los homicidios eran de 13 % a 20 % de las muertes en 1958-1969, frente a 2 % a 4 % en todas las edades. La misma
identidad, aplicada solo a esas muertes, da una señal bastante mayor.

# 3. Unidades y datos

## Las 15 unidades

Varios departamentos se crearon después de 1950 a partir de otros. Para que las series no se rompan, se
agrupan con su departamento de origen:

- Antioquia, Atlántico, Boyacá, Cauca, Huila, Nariño, Norte de Santander, Santander, Tolima y Valle del Cauca
  quedan solos.
- Bolívar + Córdoba + Sucre.
- Caldas + Quindío + Risaralda.
- Cundinamarca + Bogotá.
- Magdalena + Cesar.
- Territorios: las antiguas intendencias y comisarías, más Chocó, Meta, Caquetá y La Guajira, que aparecen
  dentro de ese renglón de los anuarios antes de ser departamentos.

## Las fuentes

| Fuente | Años | Qué aporta | Celdas unidad-año |
|---|---|---|---|
| Defunciones por sexo: anuarios hasta 1978, EEVV desde 1979 | 1915-2019 | la razón de sexos | 1.525 |
| Defunciones de 15 a 44 años por sexo: anuarios hasta 1978, EEVV desde 1979 | 1923-1931 (con huecos), 1943-1944 y 1957-2019 | la razón de sexos a esas edades | 1.097 |
| Homicidios de los anuarios estadísticos | 1923-1965, con huecos; Santander y Norte de Santander 1974-1975 | conteo de homicidios en las estadísticas vitales | 423 |
| Homicidios de una parte de la unidad: Bogotá y Risaralda, anuarios propios | Bogotá 1934-1935, 1937, 1941-1945, 1950 y 1966-1971; Risaralda 1972 | conteo parcial, en años sin dato de la unidad | 16 |
| Homicidios de la Policía Nacional | 1962-1997 | conteo independiente del registro de defunciones | 540 |
| Muertes violentas de EEVV (microdatos) | 1979-2019 | conteo de homicidios en las estadísticas vitales | 612 |
| Total nacional: anuario en 1950, OMS después | la OMS, disponible en 1953-1977 (sin 1970, 1971 ni 1973), se usa en 1966-1977 | solo el total del país, no por departamento | 10 años usados |

Siete precisiones:

- **La serie de la OMS existe desde 1953, pero el modelo solo la usa desde 1966.** En 1953-1965 es la misma
  estadística vital que los anuarios: en once de esos trece años el total de la OMS coincide con la suma de los
  anuarios por departamento, así que no añade información. Las dos excepciones eran 1959 y 1961, por una celda
  departamental mal impresa (Valle del Cauca, 52 en lugar de 995) y otra que falta (Tolima, 420). Ya están corregidas
  (`code/121_dane_homicides_1925_1961_check.R`).
- **Los conteos de una parte de la unidad se amplían a la unidad entera.** Se dividen por la parte que Bogotá o Risaralda
  representan en los homicidios de su unidad, conocida en otros años (en Bogotá, 27 % en 1951 y más de 70 % desde 1979). En los años sin
  dato esa parte se interpola, y su incertidumbre entra en el error de la celda. No se usan para juzgar el modelo. Bogotá
  1948 queda fuera del cálculo, porque ese año 343 muertes por arma de fuego figuran como accidentes.
- **Las defunciones de 1945 de los dos Santanderes** estaban intercambiadas en el anuario: son 12.300 en Santander y 7.799 en
  Norte de Santander.

- **La edad por unidad no existe en todos los años.** Falta en 1915-1922, 1932-1942 y 1945-1956; ahí el modelo solo tiene la
  razón de sexos de todas las edades. En 1957 la edad de 13 % de las muertes es estimada; se usa porque baja el error al
  ocultar 1954-1965 de 19 % a 18 % y mejora 10 de las 15 unidades (sección 5.4). El panel
  (`code/114_deaths_15_44_unit_panel.R`) difiere en una muerte como mucho de los totales nacionales impresos y en menos de
  0,3 % de las cifras de la OMS.
- **"Homicidio" en EEVV** incluye homicidio, lesiones de intención no determinada e intervención legal. Es la
  convención del resto del proyecto.
- **La Policía cuenta otra cosa.** No depende del certificado de defunción, y su relación con las estadísticas
  vitales cambia de un departamento a otro. Por eso entra al modelo con un sesgo propio, no como una medición
  directa.
- **1966-1978 no tiene un cuadro de homicidios para todos los departamentos en las estadísticas vitales.** Los
  anuarios nacionales dejan de publicarlo en 1965 y los microdatos empiezan en 1979. En esos años el modelo usa
  la Policía, el total nacional de la OMS y las dos razones de sexos. Algunos anuarios departamentales sí traen
  homicidios de las defunciones registradas (Bogotá, Santander, Norte de Santander, Risaralda y Valle, en años
  sueltos). El modelo los usa, menos Valle 1977, que no trae las muertes de intención ignorada (sección 5.3).

# 4. El modelo

## 4.1 Qué tipo de modelo es

Es un **modelo de espacio de estados**, también llamado modelo de estados latentes. La idea es sencilla:

1. Hay cantidades que interesan pero no se observan directamente. Se llaman **estados**. Aquí la principal es
   la proporción de homicidios en las defunciones de cada unidad y año.
2. Los estados cambian poco a poco de un año al siguiente. Esa regla de cambio lento es lo que permite
   estimar un año sin datos a partir de sus vecinos.
3. Cada fuente es una **medición imperfecta** de los estados, con su propio margen de error.
4. El modelo combina todas las mediciones y la regla de cambio lento, y da para cada año la estimación más
   compatible con todo, junto con su incertidumbre.

Es la misma familia de modelos que se usa para seguir la posición de un vehículo con un GPS impreciso: se sabe
que el vehículo no salta de un sitio a otro, y cada lectura del GPS corrige un poco la posición estimada.

## 4.2 Las cantidades ocultas

Para cada unidad $d$ y cada año $t$ el modelo lleva seis estados. Los cuatro primeros son:

| Estado | Qué es |
|---|---|
| $\eta_{d,t}$ | logit de la proporción de homicidios en las defunciones registradas: $\eta = \log\big(h/(1-h)\big)$, el logaritmo de los homicidios sobre las demás defunciones. Es lo que se quiere estimar |
| $u_{d,t}$ | cuánto se aparta la razón de sexos no violenta de la unidad de la nacional, en logaritmos |
| $u^{y}_{d,t}$ | lo mismo que $u$, para las defunciones de 15 a 44 años |
| $\beta_{d,t}$ | sesgo de la Policía: cuánto se aparta el logit de la proporción que da la Policía del que dan las estadísticas vitales |

Se trabaja en esta escala porque un cambio de 0,10 significa "cerca de 10 %" cuando la proporción es pequeña,
sea cual sea el nivel, y porque la proporción queda siempre entre 0 y 1. Cuando los homicidios son unos pocos
por ciento de las defunciones, el logit es casi igual al logaritmo de la proporción, $\log h$, que era la
escala de la primera versión del modelo. Se cambió al logit después de probar las dos en Colombia y en otros
cuatro países (script 78, y el [informe de la validación internacional](reporte_validacion_internacional.html)):
el error es el mismo y los intervalos cubren mejor. En Colombia las estimaciones cambiaron menos de 1 %.

Los cuatro evolucionan como una **caminata aleatoria**: el valor de un año es el del año anterior más un cambio
pequeño e impredecible.

$$\eta_{d,t} = \eta_{d,t-1} + \varepsilon^{\eta}_{d,t} \qquad
u_{d,t} = u_{d,t-1} + \varepsilon^{u}_{d,t} \qquad
\beta_{d,t} = \beta_{d,t-1} + \varepsilon^{\beta}_{d,t}$$

Cada $\varepsilon$ es un número al azar con media cero y una desviación estándar propia: $\sigma_\eta$,
$\sigma_u$ y $\sigma_\beta$. Esas desviaciones dicen cuánto puede moverse cada estado en un año. Por ejemplo,
$\sigma_\eta = 0{,}20$ significa que la proporción de homicidios cambia típicamente un 20 % de un año al
siguiente. El modelo las estima a partir de los datos.

La razón de sexos no violenta de la unidad se arma con dos piezas:

$$\log \rho_{d,t} = \rho^{\text{nac}}_t + u_{d,t}$$

$\rho^{\text{nac}}_t$ es el logaritmo de la razón de sexos no violenta del país en el año $t$. No es un estado:
se calcula antes, a partir de las defunciones nacionales por sexo y de la proporción nacional de muertes
violentas (anuarios, OMS y EEVV según el año). Recoge la tendencia común a todo el país, que es fuerte: la
razón de sexos de las defunciones pasa de 1,04 en los años veinte a 1,29 en los ochenta por razones ajenas a la
violencia. Al estado $u$ le queda solo lo propio de cada unidad. Para las muertes de 15 a 44 años hay otra serie nacional,
calculada igual con las muertes y las víctimas de esas edades, y otro desvío propio, $u^{y}$. Los cambios anuales de $u$ y de
$u^{y}$ están correlacionados: lo que altera una razón no violenta suele alterar también la otra.

**Los otros dos estados describen a las víctimas de cada unidad:** cuánto se apartan de las nacionales la parte que tenía de 15
a 44 años ($a_{d,t}$, en logaritmos) y la proporción de hombres ($m_{d,t}$, en escala logit). Hacen falta para pasar de los
homicidios de todas las edades a los de 15 a 44 años. No son caminatas aleatorias: oscilan alrededor de cero, el valor
nacional. Su tamaño y su persistencia no se estiman con el modelo; se midieron en los microdatos de 1980-2019 (sección 4.6).

## 4.3 Cómo se relaciona cada fuente con lo oculto

En lo que sigue, $D_{d,t}$ son las defunciones registradas de la unidad en el año, y cada $e$ es el error de
medición de esa fuente.

**Anuarios.** Si $A_{d,t}$ es el número de homicidios que publica el anuario:

$$\operatorname{logit}\!\left(\frac{A_{d,t}}{D_{d,t}}\right) = \eta_{d,t} + e^{A}_{d,t}$$

El anuario mide directamente la proporción de homicidios, con un error de desviación estándar $\sigma_A$.

**EEVV.** Igual, con las muertes violentas $E_{d,t}$ de los microdatos:

$$\operatorname{logit}\!\left(\frac{E_{d,t}}{D_{d,t}}\right) = \eta_{d,t} + e^{E}_{d,t}$$

Aquí el error se fija en un valor muy pequeño (0,03): las EEVV *son* la definición de lo que se quiere medir,
así que la estimación en esos años coincide casi exactamente con el dato.

**Policía.** Con $P_{d,t}$ homicidios de la Policía:

$$\operatorname{logit}\!\left(\frac{P_{d,t}}{D_{d,t}}\right) = \eta_{d,t} + \beta_{d,t} + e^{P}_{d,t}$$

La Policía mide la misma proporción, desplazada por su sesgo $\beta$. El sesgo se aprende en los años en que
la Policía coincide con los anuarios (1962-1965) o con EEVV (1979-1997), y se proyecta a los años intermedios.

**Razón de sexos.** Es la identidad contable de la sección 2, escrita con los estados:

$$\log\!\left(\frac{D_{M,d,t}}{D_{F,d,t}}\right) = g\!\left(\rho^{\text{nac}}_t + u_{d,t},\; \eta_{d,t}\right) + e^{R}_{d,t}$$

$g$ es el logaritmo de la fórmula de $R$ de la sección 2, con $\rho = \exp(\rho^{\text{nac}}_t + u_{d,t})$ y
$h = \operatorname{logit}^{-1}(\eta_{d,t}) = 1/(1 + e^{-\eta_{d,t}})$. La proporción de hombres entre las víctimas, $\pi = 0{,}90$, se
desplaza en cada unidad según el estado $m_{d,t}$.

**Razón de sexos de 15 a 44 años.** Es la misma identidad, escrita solo para esas muertes:

$$\log\!\left(\frac{D^{y}_{M,d,t}}{D^{y}_{F,d,t}}\right) = g\!\left(\rho^{y,\text{nac}}_t + u^{y}_{d,t},\; \operatorname{logit}(k_{d,t}\, h_{d,t})\right) + e^{Y}_{d,t}
\qquad k_{d,t} = \alpha_t\, e^{a_{d,t}}\, \frac{D_{d,t}}{D^{y}_{d,t}}$$

El factor $k_{d,t}$ convierte la proporción de homicidios en todas las muertes en la que tienen entre las de 15 a 44 años.
$\alpha_t$ es la parte de las víctimas del país que tenía esas edades en el año, y $D_{d,t}/D^{y}_{d,t}$, cuántas muertes hay en
total por cada una de esas edades. Aquí la proporción de hombres es la nacional de las víctimas de 15 a 44 años, desplazada
también según $m_{d,t}$.

**Las dos razones no son independientes.** Las muertes de 15 a 44 años están dentro de las de todas las edades, así que sus
errores de muestreo tienen covarianza $1/D_M + 1/D_F$. El modelo las lee juntas, con esa covarianza. Sin ella contaría dos
veces parte de la misma información y sus intervalos saldrían demasiado estrechos.

Estas dos son las relaciones del modelo que no son una simple suma.

**Total nacional de la OMS.** Si $V_t$ son las muertes violentas del país según la OMS y $D_t$ las defunciones
nacionales:

$$\operatorname{logit}\!\left(\frac{V_t}{D_t}\right) = \operatorname{logit}\!\left(\sum_{d} w_{d,t}\, \operatorname{logit}^{-1}(\eta_{d,t})\right) + e^{V}_t$$

$w_{d,t}$ es el peso de la unidad en las defunciones del país. La ecuación dice que la proporción nacional es
el promedio ponderado de las proporciones de las unidades. Es lo único que liga unas unidades con otras, y solo
se usa en 1966-1977: en 1953-1965 la serie de la OMS es la suma de los mismos anuarios que ya están en el
modelo.

**El tamaño de los errores.** Cada error tiene dos partes. Una es propia de la fuente ($\sigma_A$ para los
anuarios, $\sigma_P$ para la Policía, $\sigma_R$ y $\sigma_{R^y}$ para las dos razones de sexos) y el modelo la estima. La otra es el
azar de contar pocos casos: con 20 homicidios, uno más o uno menos cambia el resultado un 5 %; con 2.000, no se
nota. Esa segunda parte se calcula con el propio conteo (vale $1/A + 1/(D-A)$ para un conteo $A$ entre $D$
defunciones, y $1/D_M + 1/D_F$ para la razón de sexos, con las muertes de cada grupo de edad), de modo que las unidades pequeñas pesan menos.

## 4.4 Celdas erróneas en los anuarios

Algunas celdas de los anuarios están mal. Valle del Cauca en 1959 aparecía con 52 homicidios, entre 1.479 el
año anterior y 855 el siguiente (ya corregida); Antioquia en 1923 aparece con 3. Si el modelo tratara todas las celdas igual, esas
pocas lo obligarían a suponer que *todos* los anuarios son muy imprecisos, y entonces suavizaría los picos de
La Violencia como si fueran ruido. Eso ocurría en la primera versión.

Para evitarlo, cada celda de anuario puede ser de tres tipos:

| Tipo | Qué supone el modelo | Probabilidad estimada |
|---|---|---|
| Regular | la celda mide bien, con el error normal $\sigma_A$ | 95,9 % |
| Error grosero | la celda está mal: su error es mucho mayor (desviación estándar adicional de 1,5 en la escala de $\eta$) | 3,5 % |
| Salto | la celda está bien y fue el nivel de homicidios el que cambió bruscamente respecto del año anterior | 0,6 % |

El modelo no decide a mano cuál es cuál. Para cada celda calcula qué tan compatible es con cada tipo, dado lo
que ya sabe de ese año por las demás fuentes y por los años vecinos, y pondera las tres lecturas. De las 439
celdas, once quedan leídas como error grosero con probabilidad mayor de 50 %:

| Unidad | Año | Anuario | Estimación del modelo |
|---|---|---|---|
| Antioquia | 1923 | 3 | 142 |
| Tolima | 1930 | 11 | 41 |
| Huila | 1953 | 182 | 154 |
| Valle del Cauca | 1949 | 670 | 538 |
| Antioquia | 1924 | 52 | 122 |
| Territorios | 1940 | 36 | 26 |
| Tolima | 1951 | 365 | 455 |
| Santander | 1949 | 643 | 397 |
| Nariño | 1930 | 26 | 17 |
| Antioquia | 1952 | 705 | 501 |
| Huila | 1959 | 77 | 110 |

La primera es un error evidente. Santander y Valle en 1949 y Antioquia en 1952 probablemente no lo son: son años de La
Violencia, y el modelo suaviza la subida. Antioquia 1924 es dudosa: sin la edad de 1957 el modelo la leía como regular. Solo
influye en los años anteriores a 1926.

## 4.5 Cómo se estima

El procedimiento se llama **filtro de Kalman** y tiene dos pasadas:

1. **Hacia adelante.** Recorre los años de 1915 a 2019. En cada año parte de lo que estimó el año anterior,
   lo deja evolucionar según la caminata aleatoria (con lo que la incertidumbre crece un poco) y luego lo
   corrige con cada dato disponible de ese año. Una fuente precisa corrige mucho; una imprecisa, poco.
2. **Hacia atrás.** Recorre los años de 2019 a 1915 y revisa cada estimación con lo que se supo después. Así
   un año sin datos queda informado por los años anteriores y por los posteriores.

Se le dice filtro de Kalman *extendido* porque la relación de las razones de sexos ($g$) no es una suma simple y
hay que aproximarla en cada paso por una recta.

Las 15 unidades se estiman a la vez, porque el total de la OMS las liga. Son 90 estados por año (seis por
unidad).

Las desviaciones estándar, la correlación entre los cambios de $u$ y $u^{y}$ y las dos probabilidades se eligen por **máxima verosimilitud**: se toman los valores
con los que los datos observados resultan más probables. Con esos valores fijos se hacen las dos pasadas.

## 4.6 Los parámetros estimados

Las desviaciones de $\eta$, de $u$, de $u^{y}$ y de las razones de sexos tienen un valor antes de 1979 y otro desde 1979,
porque con los microdatos de EEVV el comportamiento cambia.

| Parámetro | Valor | Lectura |
|---|---|---|
| $\sigma_\eta$, antes de 1979 | 0,214 | la proporción de homicidios cambia típicamente 21 % por año |
| $\sigma_\eta$, desde 1979 | 0,160 | 16 % por año |
| $\sigma_u$, antes de 1979 | 0,012 | la razón de sexos no violenta de una unidad deriva cerca de 1 % por año respecto de la nacional |
| $\sigma_u$, desde 1979 | 0,008 | algo menos |
| $\sigma_{u^y}$, antes de 1979 | 0,026 | la de 15 a 44 años deriva cerca de 3 % por año |
| $\sigma_{u^y}$, desde 1979 | 0,025 | algo menos |
| Correlación entre los cambios de $u$ y $u^{y}$ | 0,72 | las dos razones no violentas se mueven en buena parte juntas |
| $\sigma_R$, antes de 1979 | 0,018 | la razón de sexos de todas las edades tiene un ruido propio de 2 % que la violencia no explica |
| $\sigma_{R^y}$, antes de 1979 | 0,018 | lo mismo para la de 15 a 44 años |
| $\sigma_R$ y $\sigma_{R^y}$, desde 1979 | menos de 0,0001 | prácticamente ninguno: con buenos datos la identidad contable se cumple casi exacta |
| $\sigma_A$ | 0,068 | una celda regular de anuario se aparta 7 % del valor estimado |
| $\sigma_P$ | 0,068 | ruido de la Policía de un año a otro, una vez descontado su sesgo |
| $\sigma_\beta$ | 0,122 | el sesgo de la Policía cambia hasta 12 % por año: es inestable |
| Probabilidad de error grosero | 0,035 | una de cada 29 celdas de anuario |
| Probabilidad de salto | 0,006 | una de cada 161 |

Valores fijados, no estimados: $\pi = 0{,}90$ en todas las edades; error de EEVV 0,03; error del total nacional 0,05;
desviación adicional de un error grosero 1,5 y de un salto 1,0.

**Víctimas de cada unidad, medidas en los microdatos de 1980-2019.** La parte de 15 a 44 años se aparta de la nacional 8 %
(desviación estándar), y la proporción de hombres, 0,20 en escala logit. Las dos diferencias van juntas (correlación de 0,73) y
duran: la correlación de un año al siguiente es 0,96. Antes de 1979 no hay microdatos, así que se supone que las víctimas
variaban entre unidades tanto como después.

Dos de estos números resumen el resultado. El ruido de la razón de sexos de todas las edades antes de 1979 (0,018) es del
mismo tamaño que la señal que producen homicidios de 1 % a 3 % de las defunciones, y por eso esa razón sola informa poco en ese
periodo. Y la inestabilidad del sesgo de la Policía (0,122 por año) es la razón de que el tramo 1966-1978 tenga intervalos
anchos aunque haya dato policial todos los años.

Tratar las celdas de anuario como posibles errores mejora el ajuste: en el modelo de todas las edades, donde se hizo la
prueba, la log-verosimilitud pasa de 3.027,1 a 3.038,0 con dos parámetros más. La mejora era mucho mayor (de 2.974,5 a 3.032,6)
cuando Valle 1959 tenía la errata.

## 4.7 Qué produce

Para cada unidad y año:

- la proporción estimada de homicidios, $\operatorname{logit}^{-1}(\eta_{d,t})$, con su intervalo de 90 %;
- el número de homicidios registrados, que es esa proporción por las defunciones registradas;
- la tasa por 100.000 habitantes, con la población de los censos interpolada.

La incertidumbre depende de qué fuentes hay cada año:

| Periodo | Fuentes de homicidio | Desviación estándar típica de $\eta$ |
|---|---|---|
| 1915-1922 | ninguna | 0,59 |
| 1923-1945 | anuarios, con huecos | 0,27 |
| 1946-1965 | anuarios (y Policía desde 1962) | 0,11 |
| 1966-1978 | Policía, total de la OMS y algunos anuarios | 0,23 |
| 1979-1984 | EEVV y Policía | 0,05 |
| 1985-2019 | EEVV | 0,04 |

Una desviación de 0,23 equivale a un intervalo de 90 % de cerca de 32 % hacia abajo y 46 % hacia arriba.

**Los intervalos están ampliados en los años sin conteo.** El modelo da por conocida la velocidad a la que cambian los homicidios,
y por eso confía demasiado en lo que estima lejos de un dato. Desde el 29 de diciembre se suma a la varianza de $\eta$ una parte que
crece con la distancia a los años con conteo de la misma unidad:

$$\text{varianza ampliada} = \text{varianza del modelo} + b^2\, k \qquad\qquad \frac{1}{k} = \frac{1}{k_{\text{antes}}} + \frac{1}{k_{\text{después}}}$$

- $k_{\text{antes}}$ y $k_{\text{después}}$ son los años que faltan hasta el conteo anterior y el siguiente. El valor $b = 0{,}104$ viene de la
  [validación en cinco países](reporte_validacion_internacional.md) (sección 6.10), no de estos datos.
- **Se aplica a 551 de las 1.575 unidades-año:** todas las que no tienen un conteo de la unidad completa. Incluye las que solo tienen
  Policía, total nacional o el conteo de una parte (Bogotá, Risaralda). En las otras 1.024 nada cambia.
- **Las estimaciones son las mismas.** En 1966-1978 la desviación típica pasa de 0,15 a 0,23.
- **Los límites son de cada unidad y año, y no se pueden sumar** para tener los del país, porque los errores de las unidades
  están relacionados.

La prueba está en `code/123_backcast_interval_test.R` y sus resultados, en la sección 5.

![Estimación del modelo e insumos por unidad](../figures/08_backcast/backcast_rate_by_unit.png)

# 5. Qué tan bien predice

Que el modelo siga los datos que ve no prueba nada. La prueba es ocultarle los homicidios de un bloque de años
y pedirle que los prediga con lo que le queda. Se hizo con cinco bloques y tres conjuntos de insumos dentro del
bloque: ninguno (el modelo solo interpola entre los años vecinos), las dos razones de sexos, y las dos razones más
la Policía.

Error absoluto mediano de la predicción, en las 15 unidades:

| Bloque oculto | Sin insumos | Razones de sexos | Razones de sexos + Policía |
|---|---|---|---|
| 1946-1953 | 39 % | 38 % | no hay Policía |
| 1954-1965 | 24 % | 18 % | 16 % |
| 1979-1984 | 18 % | 15 % | 13 % |
| 1985-1997 | 19 % | 8 % | 8 % |
| 1998-2010 | 16 % | 5 % | no se usa Policía |

Las cifras no cuentan las celdas que el modelo lee como error grosero (sección 4.4).

- **Desde 1985 las razones de sexos reducen el error a menos de la mitad.** Siguen la subida de los ochenta y el
  pico de 1991 sin ver un solo homicidio de esos años.
- **En 1954-1965 y en 1979-1984 mejoran algo la interpolación.** Antes de usar la edad no la mejoraban.
- **En 1946-1953 no ayudan.** No hay edad por unidad, y el arranque de La Violencia no es predecible desde los años
  anteriores: la cobertura del intervalo de 90 % es de 79 %.
- **Con los intervalos ampliados, la cobertura de 1979-1984 es de 94 %** (87 % si se usa además la Policía). Sin ampliar era de
  84 % y 71 %.

Aquí los parámetros se estiman con todos los años. La sección 5.4 repite la prueba sin que los homicidios del bloque
intervengan en nada.

## 5.1 Resumen por unidad

La tabla repite la prueba unidad por unidad. Cada celda de error trae dos números: el error absoluto mediano
sin insumos en el bloque y con las dos razones de sexos. La cobertura es el porcentaje de valores observados que cae
dentro del intervalo de 90 % de la predicción con razones de sexos, en los cinco bloques; lo esperable es 90 %.

| Unidad | Homicidios como % de las defunciones, 1946-1965 | Error 1946-1965: sin insumos / razones de sexos | Error 1979-1984: sin insumos / razones de sexos | Homicidios como % de las defunciones, 1985-2010 | Error 1985-2010: sin insumos / razones de sexos | Cobertura del intervalo de 90 % |
|---|---|---|---|---|---|---|
| Antioquia | 1,9 % | 18 % / 17 % | 9 % / 8 % | 23,2 % | 29 % / 2 % | 94 % |
| Atlántico | 0,7 % | 82 % / 76 % | 37 % / 21 % | 7,0 % | 14 % / 12 % | 88 % |
| Bolívar + Córdoba + Sucre | 0,9 % | 24 % / 10 % | 14 % / 14 % | 8,2 % | 15 % / 15 % | 100 % |
| Boyacá | 2,0 % | 23 % / 23 % | 13 % / 6 % | 7,0 % | 20 % / 8 % | 96 % |
| Caldas + Quindío + Risaralda | 3,3 % | 36 % / 16 % | 31 % / 21 % | 14,4 % | 21 % / 4 % | 94 % |
| Cauca | 1,5 % | 34 % / 36 % | 36 % / 21 % | 15,5 % | 11 % / 8 % | 96 % |
| Cundinamarca + Bogotá | 1,7 % | 8 % / 15 % | 31 % / 36 % | 9,6 % | 14 % / 7 % | 92 % |
| Huila | 2,5 % | 60 % / 57 % | 21 % / 20 % | 10,2 % | 18 % / 8 % | 84 % |
| Magdalena + Cesar | 1,8 % | 39 % / 30 % | 14 % / 13 % | 15,8 % | 11 % / 8 % | 98 % |
| Nariño | 0,6 % | 15 % / 20 % | 42 % / 49 % | 9,5 % | 17 % / 14 % | 96 % |
| Norte de Santander | 3,6 % | 11 % / 18 % | 21 % / 12 % | 15,3 % | 20 % / 6 % | 98 % |
| Santander | 3,2 % | 16 % / 13 % | 11 % / 15 % | 9,4 % | 20 % / 9 % | 100 % |
| Territorios | 2,5 % | 30 % / 13 % | 16 % / 4 % | 23,4 % | 16 % / 4 % | 94 % |
| Tolima | 4,8 % | 47 % / 20 % | 14 % / 23 % | 9,2 % | 26 % / 11 % | 88 % |
| Valle del Cauca | 4,3 % | 37 % / 17 % | 18 % / 17 % | 17,1 % | 17 % / 3 % | 98 % |
| **Las 15 unidades** | | **27 % / 20 %** | **18 % / 15 %** | | **18 % / 7 %** | |

Qué se lee en la tabla:

- **En 1985-2010 las razones de sexos mejoran la predicción en 14 de las 15 unidades.** Las mejoras mayores están
  donde los homicidios pesan más: Antioquia (de 29 % a 2 %), Caldas (de 21 % a 4 %), Valle (de 17 % a 3 %) y Territorios
  (de 16 % a 4 %). No mejora en Bolívar + Córdoba + Sucre, una de las dos unidades con peor registro de defunciones.
- **En 1946-1965 ayudan sobre todo donde la violencia fue alta.** Tolima (de 47 % a 20 %), Caldas (de 36 % a 16 %) y Valle
  (de 37 % a 17 %). También en Territorios (de 30 % a 13 %) y Bolívar (de 24 % a 10 %). Empeoran Norte de Santander (de 11 % a 18 %),
  Cundinamarca (de 8 % a 15 %) y Nariño (de 15 % a 20 %).
- **Huila es la unidad peor cubierta:** 84 % de sus valores observados cae dentro del intervalo. Le siguen Tolima, donde los cambios
  fueron más bruscos (el pico de 1956-1958 y la caída posterior), y Atlántico, los dos con 88 %.
- **Atlántico tiene el error más alto de 1946-1965** (cerca de 80 %) porque sus conteos son muy pequeños: los
  homicidios eran 0,7 % de las defunciones.

La tabla se calcula con `output/tables/homicide_backcast_validation_predictions.csv`, que trae cada predicción
por bloque, insumo, unidad y año.

## 5.2 Observado y predicho en todas las unidades

Las cuatro figuras siguientes muestran la prueba para las 15 unidades. En cada panel:

- **Negro:** los datos originales, sin ajuste por subregistro. Círculos huecos para los anuarios, puntos
  llenos para EEVV y triángulos para la Policía.
- **Franjas grises:** los cinco bloques ocultos. Dentro de cada uno, la línea gris punteada es la predicción
  sin pistas del bloque (solo une lo que el modelo sabe de antes y de después), la azul la que usa las dos razones
  de sexos y la naranja la que usa además la Policía. La banda azul es el intervalo de 90 % de la predicción
  con razones de sexos.
- **Franja crema, 1966-1978:** no hay un cuadro de homicidios de las estadísticas vitales para todas las
  unidades. Se muestran las mismas tres lecturas, y el único conteo dibujado es el de la Policía. Los pocos datos
  departamentales que permiten un contraste están en la sección 5.3. En ese tramo la línea naranja es el modelo
  completo, que además usa el total nacional de la OMS.

![Observado y predicho, unidades 1 a 4](../figures/08_backcast/backcast_predictive_check_all_1.png)

![Observado y predicho, unidades 5 a 8](../figures/08_backcast/backcast_predictive_check_all_2.png)

![Observado y predicho, unidades 9 a 12](../figures/08_backcast/backcast_predictive_check_all_3.png)

![Observado y predicho, unidades 13 a 15](../figures/08_backcast/backcast_predictive_check_all_4.png)

## 5.3 Otras comprobaciones

Seis más:

- **Picos.** En 1958 la suma de las unidades es 95 % del conteo de los anuarios, y en 1949, 85 %. Con el modelo anterior (S) son
  88 % y 86 %.
- **Tramo 1966-1978 frente a la OMS.** La suma queda 7 % a 10 % por encima de la OMS en 1966-1968 y entre
  1 % y 4 % por debajo en 1972-1977. La Policía tiene una caída de 37 % en 1969 que la OMS no muestra, y el
  modelo solo la corrige en parte: ese año queda 8 % por debajo.
- **Reparto en 1966-1978.** Solo se puede contrastar en unas pocas unidades (punto siguiente). La incertidumbre
  de cada unidad baja de 0,35 sin insumos a 0,19 con la Policía; añadir las razones de sexos y la OMS la deja en
  0,16, y los anuarios de algunos departamentos, en 0,15.
- **Contraste con los homicidios añadidos en diciembre.** Se ocultó cada dato nuevo (los años seguidos de una unidad, juntos) y
  se miró qué predecía el modelo con todo lo demás. Los parámetros se estimaron con todos los datos. En las unidades completas, los
  seis valores caen dentro del intervalo de 90 %:

  | Unidad | Año | Dato | Predicción sin verlo (intervalo de 90 %) | Diferencia | Estimación final |
  |---|---|---|---|---|---|
  | Valle del Cauca | 1959 | 995 | 1.091 (922-1.290) | +10 % | 1.041 |
  | Tolima | 1961 | 420 | 487 (397-596) | +16 % | 445 |
  | Santander | 1974 | 482 | 503 (341-734) | +4 % | 483 |
  | Santander | 1975 | 463 | 497 (342-716) | +7 % | 470 |
  | Norte de Santander | 1974 | 301 | 251 (165-379) | −17 % | 289 |
  | Norte de Santander | 1975 | 241 | 218 (145-324) | −10 % | 241 |

- **El total nacional de 1950 se predice casi exacto:** 3.237 homicidios sin verlo, frente a 3.227 impresos. Con el dato, y
  también con los de Bogotá, la suma de las unidades da 3.327.
- **Bogotá muestra dónde fallaba el modelo.** Sin sus datos daba 83 homicidios en 1934 para toda la unidad (Cundinamarca con
  Bogotá), cuando solo en Bogotá hubo 90. En 1969-1971 se quedaba cerca de 30 % por debajo de lo que sugiere Bogotá, porque
  seguía la caída de la Policía. En 1937, 1942, 1944, 1967 y 1968 acertaba con menos de 10 % de diferencia. La estimación final queda
  entre las dos lecturas (804 en 1970; antes, 693), porque la parte de Bogotá en la unidad tampoco se conoce con exactitud.
- **Límite inferior.** Valle 1977 (551, sin las muertes de intención ignorada) no entra en el modelo y es menor que la
  estimación, 650, como debe ser. Todo está en `output/tables/homicide_backcast_new_counts.csv`.

## 5.4 Qué aporta la edad de las defunciones

El modelo principal lee la razón de sexos de todas las edades y la de 15 a 44 años. Se eligió después de comparar cuatro
versiones:

| Versión | Razón de sexos que usa |
|---|---|
| S | solo todas las edades (el modelo principal hasta diciembre de 2026) |
| SY | todas las edades y, además, 15-44 años donde hay edad, como si fueran independientes |
| **SYC** | **lo mismo que SY, teniendo en cuenta que las dos razones no son independientes: el modelo principal** |
| Y | 15-44 años donde hay edad; todas las edades donde no |

### Qué añade SYC

Esta corrección es distinta de la ampliación de la sección 4.7, que se aplica por igual a las cuatro versiones. Sin ampliar, los
intervalos de 90 % de SY cubrían 79 % de los casos en 1985-1997, y los de SYC, 86 %. SYC tiene en
cuenta tres cosas que SY dejaba fuera, descritas en las secciones 4.2 y 4.3:

1. **Las dos razones comparten muertes**, así que sus errores de muestreo no son independientes. La covarianza es exacta y no
   añade parámetros.
2. **Las dos razones no violentas se mueven juntas.** Su correlación es el único parámetro nuevo que se estima.
3. **Las víctimas no son iguales en todas las unidades.** SY aplicaba a todas la edad y el sexo de las víctimas del país.

El tamaño de estas correcciones no se ajustó para mejorar la cobertura. Con los mismos datos, la log-verosimilitud sube de 4.302 a 4.391.

### Error y cobertura por bloque

Homicidios ocultos, predichos con las razones de sexos y sin la Policía. El error es el absoluto mediano; la cobertura es la
del intervalo de 90 %. En las columnas «fuera de muestra», los parámetros y las series nacionales se calculan sin los
homicidios del bloque. En las otras se usan los de todo el periodo.

| Bloque oculto | Celdas | Error: S / SY / SYC | Cobertura: S / SY / SYC | Error fuera de muestra: S / SY / SYC | Cobertura fuera de muestra: S / SY / SYC |
|---|---|---|---|---|---|
| 1946-1953, sin edad | 100 | 37 % / 38 % / 38 % | 78 % / 78 % / 79 % | 36 % / 37 % / 37 % | 68 % / 73 % / 73 % |
| 1954-1965, edad desde 1957 | 179 | 21 % / 15 % / 18 % | 94 % / 96 % / 94 % | 22 % / 15 % / 16 % | 93 % / 98 % / 97 % |
| — solo 1957-1965 | 134 | 19 % / 13 % / 16 % | 94 % / 96 % / 95 % | 19 % / 14 % / 15 % | 94 % / 99 % / 97 % |
| — solo 1954-1956 | 45 | 26 % / 22 % / 21 % | 96 % / 96 % / 91 % | 26 % / 25 % / 28 % | 91 % / 98 % / 98 % |
| 1979-1984 | 87 | 20 % / 14 % / 15 % | 92 % / 95 % / 94 % | 20 % / 15 % / 15 % | 86 % / 89 % / 93 % |
| 1985-1997 | 195 | 9 % / 8 % / 8 % | 97 % / 96 % / 99 % | 8 % / 7 % / 7 % | 98 % / 95 % / 96 % |
| 1998-2010 | 195 | 7 % / 6 % / 5 % | 98 % / 99 % / 98 % | 6 % / 5 % / 5 % | 98 % / 99 % / 98 % |

- **La ampliación arregla 1979-1984.** Fuera de muestra, SYC pasa de cubrir 80 % a cubrir 93 %.
- **Solo 1946-1953 sigue corto:** 73 % fuera de muestra (antes 65 %), y 53 % en 1946 y 1947. Ahí el modelo adelanta la subida de La
  Violencia y estima de más; un intervalo más ancho no corrige ese sesgo.
- **Desde 1985 los intervalos ampliados quedan anchos** (96 % a 99 %). Solo pasa en la prueba: esos años tienen conteo, y en las
  estimaciones no se amplían.
- **El error de SYC y el de SY no se distinguen fuera de muestra.** En 1954-1965 el de SYC es 1 punto mayor (de −1 a 4).
- **Frente al modelo anterior, SYC baja el error** 6 puntos en 1954-1965 (de −11 a 0, fuera de muestra) y 5 en 1979-1984 (de −8 a −1).
  La primera mejora queda en el límite de lo que se distingue del azar.
- **Con la Policía además**, el error de SYC es 16 % en 1954-1965 y 13 % en 1979-1984, frente a 21 % y 19 % del modelo anterior.
- **La versión Y** queda cerca: 15 %, 14 %, 9 % y 5 % de error en los cuatro bloques desde 1954, y una cobertura
  parecida a la de SYC.
- **La edad de 1957 ayuda.** Sin ella, y con los mismos homicidios, el error de SYC en 1954-1965 era de 19 % y no de 18 %. Con las
  series nacionales calculadas sin el bloque baja 2,9 puntos (de 0,5 a 4,2 al remuestrear unidades) y mejora en 10 de 15 unidades.

**Corrección de la prueba fuera de muestra (29 de diciembre).** Se hizo antes de añadir los datos nuevos y de ampliar los intervalos, y sus cifras son las de entonces. La primera versión de esta tabla usaba en parte los
homicidios que debía ocultar. En los años sin conteo propio de víctimas, como 1943, 1944 y 1978, la razón nacional no violenta
se calculaba con la proporción de homicidios de años vecinos, que podían estar en el bloque oculto. Ahora las series
nacionales se recalculan sin ellos. El error de SY fuera de muestra pasa de 17 % a 16 % en 1954-1965 y de 14 % a 15 % en
1979-1984, y su cobertura en 1979-1984, de 75 % a 68 %. Las estimaciones y las columnas que no son fuera de muestra no
cambian.

### Por unidad

Cada celda da S, SY y SYC, en ese orden.

| Unidad | Error 1957-1965 (años con edad) | Error 1979-1984 | Error 1985-2010 | Cobertura, los cinco bloques |
|---|---|---|---|---|
| Antioquia | 28 % / 12 % / 13 % | 12 % / 9 % / 8 % | 3 % / 5 % / 2 % | 96 % / 94 % / 94 % |
| Atlántico | 105 % / 109 % / 108 % | 28 % / 12 % / 21 % | 11 % / 13 % / 12 % | 88 % / 88 % / 88 % |
| Bolívar + Córdoba + Sucre | 24 % / 9 % / 9 % | 12 % / 12 % / 14 % | 16 % / 16 % / 15 % | 98 % / 98 % / 100 % |
| Boyacá | 14 % / 27 % / 23 % | 15 % / 6 % / 6 % | 13 % / 9 % / 8 % | 94 % / 96 % / 96 % |
| Caldas + Quindío + Risaralda | 26 % / 11 % / 15 % | 25 % / 17 % / 21 % | 5 % / 5 % / 4 % | 94 % / 96 % / 94 % |
| Cauca | 25 % / 25 % / 24 % | 50 % / 27 % / 21 % | 8 % / 8 % / 8 % | 94 % / 92 % / 96 % |
| Cundinamarca + Bogotá | 8 % / 16 % / 12 % | 41 % / 38 % / 36 % | 6 % / 6 % / 7 % | 90 % / 90 % / 92 % |
| Huila | 23 % / 22 % / 30 % | 26 % / 19 % / 20 % | 9 % / 10 % / 8 % | 84 % / 90 % / 84 % |
| Magdalena + Cesar | 35 % / 24 % / 30 % | 11 % / 11 % / 13 % | 10 % / 6 % / 8 % | 98 % / 100 % / 98 % |
| Nariño | 12 % / 18 % / 20 % | 39 % / 48 % / 49 % | 11 % / 13 % / 14 % | 100 % / 96 % / 96 % |
| Norte de Santander | 8 % / 16 % / 21 % | 13 % / 11 % / 12 % | 9 % / 6 % / 6 % | 96 % / 98 % / 98 % |
| Santander | 21 % / 8 % / 12 % | 12 % / 16 % / 15 % | 7 % / 9 % / 9 % | 100 % / 100 % / 100 % |
| Territorios | 16 % / 7 % / 8 % | 7 % / 4 % / 4 % | 4 % / 5 % / 4 % | 96 % / 94 % / 94 % |
| Tolima | 37 % / 8 % / 9 % | 23 % / 24 % / 23 % | 18 % / 10 % / 11 % | 78 % / 84 % / 88 % |
| Valle del Cauca | 13 % / 5 % / 14 % | 26 % / 14 % / 17 % | 3 % / 3 % / 3 % | 96 % / 98 % / 98 % |

![Error por unidad, con y sin la edad](../figures/08_backcast/backcast_age_error_by_unit.png)

La figura compara el modelo anterior con SYC.

- **En 1957-1965 mejoran sobre todo** Tolima (de 37 % a 9 % con SYC), Antioquia (de 28 % a 13 %), Bolívar (de 24 % a 9 %) y
  Caldas (de 26 % a 15 %).
- **Empeoran** Norte de Santander (de 8 % a 21 %), Boyacá (de 14 % a 23 %), Nariño (de 12 % a 20 %) y Huila (de 23 % a 30 %). En
  1979-1984 empeora Nariño (de 39 % a 49 %).
- **Cundinamarca empeora poco** (de 8 % a 12 %). Su razón de 15-44 años sin homicidios es alta de por sí. Una regresión
  exploratoria entre departamentos lo leía como violencia; este modelo aprende el nivel propio de cada unidad.
- **Cundinamarca en 1979-1984 falla con todas las versiones** (41 % con S y 36 % con SYC): predicen de más.
- **Atlántico en 1957-1965 no tiene arreglo:** sus homicidios eran menos de 1 % de las muertes.

### 1966-1978: la Policía y las estadísticas vitales

![Estimaciones, Policía y estadísticas vitales, 1966-1978](../figures/08_backcast/backcast_age_1966-1978.png)

- **El salto de la Policía en 1969 no es una caída de los homicidios.** La Policía baja 37 % ese año. Si los homicidios
  hubieran bajado así, la razón de hombres a mujeres de 15 a 44 años habría pasado de 1,18 a 1,10, con la misma razón no
  violenta. Subió a 1,22. Para que la Policía tuviera razón, la razón no violenta tendría que haber subido 12 % en un año.
- **Pasa en casi todo el país.** Entre 1966-1968 y 1969-1971, la Policía cae respecto del modelo sin Policía en 14 de las
  15 unidades. Las caídas mayores están en Atlántico y Cundinamarca (más de la mitad) y Tolima (45 %).
- **Bogotá lo confirma con datos directos:** de 1968 a 1969 la Policía pasa de 770 a 285 homicidios, y las estadísticas
  vitales, de 402 a 484 (*Anuario Estadístico de Bogotá 1970-1971*, p. 49).
- **Santander y Norte de Santander no deciden entre versiones.** En esta comparación ninguna versión lee sus anuarios. Los
  cuatro valores caen en el intervalo de todas:

  | Unidad y año | Estadísticas vitales | Modelo anterior | SYC | SYC sin Policía |
  |---|---|---|---|---|
  | Santander 1974 | 482 | 467 (−3 %) | 512 (+6 %) | 535 (+11 %) |
  | Santander 1975 | 463 | 484 (+5 %) | 505 (+9 %) | 512 (+11 %) |
  | Norte de Santander 1974 | 301 | 246 (−18 %) | 253 (−16 %) | 280 (−7 %) |
  | Norte de Santander 1975 | 241 | 216 (−10 %) | 219 (−9 %) | 246 (+2 %) |

  La diferencia media es de 9 % con el modelo anterior, 10 % con SYC y 8 % con SYC sin Policía. Es de 5 % si solo se
  interpola, así que esta prueba no demuestra que la edad mejore.
- **El total del país en 1973**, que el modelo no usa, queda 4 % por debajo de las estadísticas vitales con las dos
  versiones.

### Por qué SYC es la versión principal

Baja el error antes de 1985 y no lo aumenta después. En una puntuación que premia a la vez el acierto y la anchura justa (la densidad
logarítmica del error), supera al modelo anterior en los cinco bloques.

Frente a SY la ventaja es menor. Con los intervalos ampliados las dos cubren casi lo mismo, y fuera de muestra cada una puntúa mejor
en unos bloques: SYC en 1946-1953 y 1979-1984, y SY en los otros tres, por poco. Se mantiene SYC porque no supone que las dos razones
son independientes, algo que se sabe falso.

El cambio en las estimaciones es pequeño:

| | Modelo anterior (S) | Modelo principal (SYC) |
|---|---|---|
| Homicidios estimados, 1946-1965 | 81.597 | 82.005 |
| Homicidios estimados, 1966-1978 | 73.790 | 73.427 |
| Homicidios estimados en 1958 (OMS: 6.966) | 6.125 | 6.649 |
| Cambio por unidad, total de 1966-1978 | | de −4 % (Cauca) a +5 % (Santander) |
| Desviación estándar típica de $\eta$, 1966-1978 | 0,240 | 0,227 |

En la misma revisión se corrigió un denominador: con anuarios incompletos, la proporción nacional de homicidios se dividía por
las muertes de todo el país y no por las de las unidades con dato. Afectaba a la razón nacional no violenta en 0,007 o menos.
Ninguna estimación por unidad y año cambia más de 0,8 % por esa causa.

# 6. De homicidios registrados a totales

El modelo estima homicidios entre las defunciones registradas. Cuántos no se registraron lo aborda
`code/67_homicide_underregistration.R`. Desde el 30 de diciembre hay **una sola regla en todo el proyecto**, la opción C, y sus
totales son los de referencia. Los escenarios de esta sección explican de dónde sale una de sus partes y sirven para comparar.

## La regla del proyecto: la opción C

Está escrita en `code/48_violent_rule.R` y explicada paso a paso en el
[informe del criterio de subregistro](criterio_subregistro_violentas.md) (sección 8). En resumen:

1. Hasta 1997, los homicidios registrados de cada unidad se corrigen según la calidad de su registro (el escenario central de abajo).
2. En 1985-2018 se comparan con los homicidios del conflicto estimados por sistemas múltiples, y se toma el mayor de los dos.
3. En los mismos años se suman las desapariciones forzadas.
4. Si el total del país queda por debajo del de la Policía o del de Romero-Prieto y Meisel-Roca (sin suicidios), sube hasta ese total.
   Esto solo ocurre antes de 1985.

| Periodo | Registrados (modelo 65) | Totales con la opción C | Factor |
|---|---|---|---|
| 1950-1961 | 55.341 | 69.970 | 1,26 |
| 1962-1968 | 32.961 | 43.094 | 1,31 |
| 1969-1977 | 52.660 | 54.891 | 1,04 |
| 1978-1984 | 63.309 | 68.554 | 1,08 |
| 1985-1997 | 317.379 | 370.990 | 1,17 |
| 1998-2019 | 475.585 | 588.362 | 1,24 |

- **La corrección es muy desigual.** En 1985-1997 va de 1,03 en Cundinamarca + Bogotá a 1,78 en Bolívar + Córdoba + Sucre, 1,76 en
  Magdalena + Cesar y 1,71 en los Territorios.
- **Antes de 1969 el total del país lo fija un conteo externo.** Se reparte entre las unidades subiendo todas en la misma proporción,
  así que en esos años la opción C dice más del país que de cada unidad.
- **La caída del factor de 1968 a 1969 es en buena parte un artefacto:** en 1964-1968 el total sale de la Policía, y en 1969 deja de hacerlo.

## La prueba

La Policía cuenta homicidios sin depender del registro de defunciones. Si los homicidios se registraran
siempre, la razón Policía/EEVV no dependería de qué tan bueno es el registro general de un departamento. Si se
perdieran como cualquier otra muerte, se movería uno a uno con él. Entre departamentos:

- **1985-1997:** la razón sube con el subregistro general a un 47 % del ritmo uno a uno (pendientes de 0,43 a
  0,49 con tres medidas de completitud; error estándar cerca de 0,1). Era un 41 % hasta el 31 de diciembre, cuando se
  corrigió la población con que se mide la completitud.
- **1998-2002:** la pendiente cae a entre 0,09 y 0,27. Con el certificado de defunción de 1998, el registro de
  homicidios deja de depender de la completitud general.

![Prueba contra la Policía](../figures/08_backcast/underreg_theta.png)

## La corrección

$$T_{d,t} = H_{d,t} \times C_{d,t}^{-\theta}$$

| Símbolo | Significado |
|---|---|
| $T_{d,t}$ | homicidios totales de la unidad en el año |
| $H_{d,t}$ | homicidios registrados, estimados por el modelo de la sección 4 |
| $C_{d,t}$ | completitud del registro de defunciones no violentas de la unidad: fracción de esas muertes que llega a registrarse (entre 0 y 1) |
| $\theta$ | elasticidad: qué tanto del subregistro general afecta también a los homicidios |

Con $\theta = 0$ los homicidios no se corrigen; con $\theta = 1$ se corrigen igual que las demás muertes. Hay
tres escenarios con esta fórmula (más abajo hay un cuarto, que no usa el índice). Ninguno incluye el conflicto ni las desapariciones:

| Escenario | $\theta$ | Factor nacional, 1950-1997 | Bolívar + Córdoba + Sucre | Magdalena + Cesar |
|---|---|---|---|---|
| Sin corrección | 0 | 1,00 | 1,00 | 1,00 |
| Central (paso 1 de la opción C) | 0,47 | 1,03 a 1,10 | 1,47 | 1,46 |
| Como cualquier defunción | 1 | 1,08 a 1,27 | 2,28 | 2,23 |

Desde 1998 estos escenarios son el conteo registrado; la opción C no, porque suma el conflicto y las desapariciones hasta 2018.

La completitud $C$ por departamento no existía antes de 1985. Se construyó un índice para 1950-1997 comparando
las defunciones no violentas registradas en cada unidad con las que cabría esperar dadas las tasas nacionales
ajustadas (script 42), la estructura por edad de los censos de 1938, 1951 y 1964, y el nivel de mortalidad de
cada unidad según las tablas de vida de DANE de 1985-1990.

Dos señales respaldan el escenario central:

- La pendiente de la prueba es parecida en otros periodos: 0,36 en 1962-1965 y 0,46 en 1979-1984, aunque con
  errores estándar grandes (0,21 a 0,22).
- En las cinco unidades con completitud menor de 0,7, los homicidios registrados saltan 51 % entre 1995-1997 y
  1998-2000. Con el escenario central el salto es de 6 %, y con el escenario alto la serie cae 29 %. En las otras
  diez unidades el salto es de 27 % en los registrados y de 23 % en el central. El central corrige quizá algo de más, pero queda mucho
  más cerca que el alto. Son medianas entre unidades.

## Un cuarto escenario: la Policía donde supera a las estadísticas vitales

Los tres escenarios anteriores dependen del índice de completitud. El cuarto no lo usa: toma directamente la
diferencia entre las dos fuentes. Donde la Policía cuenta más homicidios que las estadísticas vitales de forma
sostenida, los homicidios suben al nivel de la Policía; donde cuenta menos, no se corrige.

$$T_{d,t} = H_{d,t} \times \exp\!\big(\max(\beta_{d,t},\, 0)\big)$$

$\beta_{d,t}$ es el logaritmo de la razón entre la Policía y las estadísticas vitales, ya suavizado, que sale
del estado del mismo nombre del modelo de la sección 4 (convertido de la escala logit a una razón de conteos). Usar la razón suavizada y no la de cada año evita contar como homicidios
faltantes lo que es solo ruido: año a año esa razón oscila mucho (en Nariño va de 0,79 a 3,27), y tomar
siempre el mayor de los dos conteos añadiría cerca de 5 % incluso donde las dos fuentes coinciden en promedio.

Este escenario solo existe para 1962-1997, los años en que el modelo usa la Policía.

| Periodo | Factor nacional, escenario Policía | Factor nacional, escenario central |
|---|---|---|
| 1962-1965 | 1,19 | 1,05 |
| 1966-1978 | 1,12 | 1,05 |
| 1979-1984 | 1,10 | 1,07 |
| 1985-1997 | 1,05 | 1,07 |

- **Los dos caminos coinciden en dónde faltan homicidios.** La correlación entre unidades de las dos
  correcciones es 0,87. En 1962-1997, Magdalena + Cesar sube 51 % con la Policía y 45 % con el central;
  Bolívar + Córdoba + Sucre, 40 % y 46 %. En 1985-1997 el factor nacional es casi el mismo.
- **Difieren donde el índice y la Policía dicen cosas distintas.** En Cauca el índice da mal registro (el
  central sube 19 %) pero la Policía cuenta menos que las vitales (sube 4 %). En Tolima y Nariño pasa lo
  contrario: 25 % y 41 % con la Policía, 11 % y 29 % con el central.
- **Hereda los quiebres de la Policía.** El factor nacional es de 1,27 a 1,33 en 1964-1968, cae a 1,11 en
  1969 y queda entre 1,06 y 1,08 en 1970-1972. Esa caída está en la serie policial y no en la de la OMS, así que el escalón de
  1969 es en buena parte un artefacto.
- **Empalma peor en 1998.** En las unidades con completitud menor de 0,7 deja un salto de 33 % entre
  1995-1997 y 1998-2000, frente a 6 % del escenario central.
- **No cubre antes de 1962**, que es cuando el registro era peor.

Sirve como contraste independiente del escenario central más que como reemplazo: confirma su tamaño donde se
pueden comparar y señala las unidades donde conviene desconfiar del índice.

![Homicidios registrados y totales por escenario](../figures/08_backcast/underreg_totals.png)

## Por qué se entrena con registrados y se corrige al final

La razón de sexos de las defunciones registradas solo informa sobre los homicidios que están dentro de esas
mismas defunciones. Se comprobó qué pasa si se ajusta todo antes de estimar: el total nacional de 1950-1997
cambia 0,1 %, y cada unidad menos de 1 %. Los dos caminos son equivalentes; el actual es más simple.

# 7. Reparto municipal, 1958-1960

No hay homicidios por municipio antes de 1979. `code/66_homicide_munic_1958_1960.R` reparte los homicidios de
cada unidad entre sus municipios para 1958-1960, los únicos años de ese periodo con defunciones municipales por
sexo, con los tres años juntos.

Para cada municipio $i$ se calcula el exceso de muertes masculinas sobre lo que daría la razón de sexos no
violenta:

$$\text{exceso}_i = \frac{A_{M,i} - \rho_i\, A_{F,i}}{\pi - \rho_i\,(1-\pi)}$$

$A_{M,i}$ y $A_{F,i}$ son las defunciones de hombres y mujeres de un año de edad o más (las de menores de un
año se descuentan porque no llevan señal de homicidio). $\rho_i$ es la razón de sexos no violenta esperada en
el municipio. Es la misma identidad contable de la sección 2, despejada para los homicidios.

Ese exceso es muy ruidoso en municipios pequeños, así que se combina con un reparto simple por población:

$$\text{estimación}_i = \text{reparto}_i + w_i \times (\text{exceso}_i - \text{reparto}_i)$$

El peso $w_i$ va de 0 a 1 y es mayor cuanto más grande es el municipio y más violenta su unidad. En promedio
es 0,42 en Tolima, 0,31 en Valle, 0,28 en Caldas y menos de 0,15 en el resto. Al corregir Valle 1959, los homicidios que se
reparten allí suben de 2.386 a 3.329.

Como no hay dato de la época para validarlo, el método se calibró en EEVV, reduciendo artificialmente los
homicidios modernos al nivel de 1958-1960. En esas condiciones, la proporción de homicidios asignada al
municipio equivocado baja de 20,5 % a 18,6 %.

# 8. Límites

- **1915-1922 no se debe usar.** No hay ningún dato fiable de homicidios ni de edad, y la estimación descansa solo en la razón de
  sexos de todas las edades. Es inestable: da 5.292 homicidios en esos ocho años con la edad de 1957 y 3.781 sin ella, aunque ese dato
  es de 35 años después. Buena parte del cambio viene de Antioquia. El anuario de 1915 trae homicidios de algunos departamentos (34 en total), muy
  incompletos, que no se usan.
- **Antes de 1946 la serie depende de anuarios con huecos**, y la incertidumbre es alta (0,27).
- **El arranque de La Violencia queda aplanado:** en 1949 la suma es 15 % menor que la de los anuarios, y Santander y Valle se
  leen en parte como errores. El total nacional de 1950 no lo resuelve. El pico de 1958 pierde poca altura: 2 % en Caldas, 4 % en
  Valle y 6 % en Tolima.
- **Faltan los homicidios por departamento de 1950.** Solo se conocen el total del país y los de Bogotá.
- **Los intervalos cubren de menos en 1946-1953,** sobre todo en 1946 y 1947 (sección 5.4), cuando no se conocen los homicidios. En
  las estimaciones esos años sí tienen anuario, salvo 1950.
- **En 1966-1978 el reparto entre departamentos descansa sobre todo en la Policía**, cuyo sesgo es inestable.
  La OMS fija el total del país en nueve de esos años, pero no dice nada de cómo se distribuye. Solo se ha
  podido contrastar en Santander, Norte de Santander (1974-1975) y, en parte, en Bogotá (1966-1971). Los intervalos de ese
  tramo ya están ampliados. En 1979-1984, cuando el modelo tampoco ve las estadísticas vitales y sí la Policía, los de 90 % cubren 87 %.
- **Las tasas usan población de censos sin corregir por omisión**, que va de 4 % a 12 % según el censo.
- **La serie de totales empieza en 1950.** El conflicto y las desapariciones solo están en 1985-2018, los años de las estimaciones de
  sistemas múltiples, y solo en la opción C.
- **El índice de completitud anterior a 1985 es una aproximación.** Ordena bien las unidades frente al método
  de balance de crecimiento de 1985-1995 (correlación 0,91), pero da valores más bajos (0,79 frente a 0,86 en
  promedio).
- **Los totales no tienen intervalo.** Los de la sección 5 son de los homicidios registrados y no incluyen la incertidumbre de la
  corrección por subregistro.

# 9. Dónde está cada cosa

| Qué | Archivo |
|---|---|
| Modelo departamental | `code/65_homicide_backcast_dept.R` |
| Reparto municipal 1958-1960 | `code/66_homicide_munic_1958_1960.R` |
| De registrados a totales | `code/67_homicide_underregistration.R` |
| Estimaciones por unidad y año | `output/tables/homicide_backcast_dept_1915-2019.csv` |
| Parámetros | `output/tables/homicide_backcast_parameters.csv` |
| Validación por bloques | `output/tables/homicide_backcast_validation.csv` y `homicide_backcast_validation_predictions.csv` |
| Muertes de 15 a 44 años por unidad (panel) | `code/114_deaths_15_44_unit_panel.R`, `output/tables/deaths_15_44_unit_year_1923-2019.csv` |
| Cada dato añadido en diciembre, oculto y predicho | `output/tables/homicide_backcast_new_counts.csv` |
| Comparación con y sin edad | `code/115_backcast_age_comparison.R`, `output/tables/backcast_age_scores_block.csv` y `backcast_age_scores_unit.csv` |
| Víctimas por unidad, para las diferencias entre unidades | `output/tables/homicide_victims_unit_1979-2019.csv` |
| Estimaciones de las cuatro versiones | `output/tables/homicide_backcast_age_dept_1915-2019.csv` |
| Homicidios totales: opción C (`hom_total_combined`) y escenarios | `output/tables/homicide_total_dept_1950-2019.csv` |
| Índice de completitud | `output/tables/homicide_underreg_completeness_index.csv` |
| Escenario Policía frente al central, por unidad | `output/tables/homicide_underreg_police_scenario.csv` |
| Reparto municipal | `output/tables/homicide_munic_1958-1960.csv` |
| Figuras | `figures/08_backcast/` |

# Glosario de símbolos

| Símbolo | Significado |
|---|---|
| $d$, $t$ | unidad territorial y año |
| $D$, $D_M$, $D_F$ | defunciones registradas: total, de hombres y de mujeres |
| $N_M$, $N_F$ | defunciones no violentas de hombres y de mujeres |
| $H$ | homicidios registrados |
| $h$ | proporción de homicidios en las defunciones, $H / D$ |
| $\pi$ | proporción de víctimas de homicidio que son hombres (0,90) |
| $R$ | razón de sexos de las defunciones, $D_M / D_F$ |
| $\rho$ | razón de sexos no violenta, $N_M / N_F$ |
| $\rho^{\text{nac}}_t$ | logaritmo de la razón de sexos no violenta del país |
| $\eta$ | estado: $\operatorname{logit} h = \log\big(h/(1-h)\big)$ |
| $u$ | estado: desvío de la unidad respecto de $\rho^{\text{nac}}_t$ |
| $D^{y}$, $\rho^{y}$, $u^{y}$ | lo mismo que $D$, $\rho$ y $u$, solo con las defunciones de 15 a 44 años |
| $a$, $m$ | estados: diferencia entre las víctimas de la unidad y las del país, en la parte de 15 a 44 años y en la proporción de hombres |
| $\alpha_t$ | parte de las víctimas del país que tenía de 15 a 44 años |
| $k$ | factor que pasa la proporción de homicidios de todas las edades a la de 15 a 44 años |
| $\beta$ | estado: sesgo de la Policía, en la escala de $\eta$ |
| $g$ | función que da el logaritmo de una razón de sexos a partir de $\log \rho$ y $\eta$ |
| $A$, $E$, $P$ | homicidios según los anuarios, EEVV y la Policía |
| $V_t$ | muertes violentas del país según la OMS (1950: anuario) |
| $w_{d,t}$ | peso de la unidad en las defunciones del país |
| $\sigma$ | desviación estándar de un cambio anual o de un error de medición |
| $C$ | completitud del registro de defunciones no violentas |
| $\theta$ | elasticidad del subregistro de homicidios respecto del general |
| $T$ | homicidios totales |
