# Homicidios en los anuarios de Justicia, 1970-1975. NO SON MUERTES

`dane_justicia_homicidios_1970_1975_sumarios_no_son_muertes.csv`: personas sumariadas (1970) o delitos en sumarios iniciados
(1971-1975) por departamento. Sirve, como mucho, para comparar el reparto entre departamentos, no el nivel de mortalidad.
Comprobado por `code/120_dane_dept_homicide_yearbooks_check.R`.

## Fuente

PDF en `D:/data/colombia/dane_pdfs/anuarios/justicia`, leídos en la imagen de la página.

| Año | PDF y página | `unidad_contada` | `corte` |
|---|---|---|---|
| 1970 | `LD_70184_1969_1970_EJ_4` p. 39 (cuadro 14); control, pp. 21-22 (cuadro 8) | personas sumariadas | total |
| 1971 | `LD_70184_1971_EJ_4` pp. 15-16 (1.4.B) | delitos | rural, urbana |
| 1972 | `LD_70184_1972_EJ_4` p. 15 | delitos | día, noche (hora del hecho) |
| 1973 | `LD_70184_1973_EJ_4` p. 58 (calificación provisional) | delitos | total |
| 1974 | `LD_70184_1974_EJ_4` p. 36 | delitos | total |
| 1975 | `LD_70184_1975_EJ_4` p. 51 (cuadro 12) | delitos | día, noche |

- `homicidio`: en 1970 es homicidio + homicidio imperfecto (tentativa) + asesinato. En 1970,
  `homicidio_y_homicidio_imperfecto` y `asesinato` van también por separado.
- `total`: todos los delitos contra la vida e integridad personal del cuadro (en 1970, la suma de las columnas de personas;
  `numero_sumarios_1970` es otra cuenta, la de sumarios).
- Las demás columnas cambian de nombre según el cuadro (`lesiones` / `lesiones_personales`, `abortos` / `aborto`).

## Total nacional

| 1970 | 1971 | 1972 | 1973 | 1974 | 1975 |
|---|---|---|---|---|---|
| 14.811 | 9.777 | 11.906 | 11.110 | 11.820 | 11.750 |

`documents/pendientes.md` daba 14.527 para 1970: es la columna «homicidio y homicidio imperfecto», sin los 284 asesinatos.
Las otras cinco cifras coinciden.

## Por qué baja de 1970 a 1971: cambian las tres cosas a la vez

1. **Unidad.** 1970 cuenta personas sumariadas. El mismo cuadro 8 da 12.716 *sumarios* por homicidio. 1971 cuenta delitos.
2. **Encuesta.** El anuario de 1971 (notas, p. 3 del PDF) dice que la nueva investigación de criminalidad, con registro
   por sumario y formulario J-130, «se inició el 1o. de abril de 1971». Lo que cuenta es «criminalidad aparente».
3. **Tentativas.** 1970 las incluye expresamente («homicidio imperfecto»). Los cuadros de 1971 dicen solo «homicidio» y no
   se encontró una definición que diga si las incluye.

No se sabe si las cifras de 1971 cubren el año completo o solo abril-diciembre: el anuario no lo dice, y el boletín 380
(1983) presenta 1971 como un año más de la serie 1971-1980. No hay que comparar 1970 con 1971 ni usar 1971 sin esa duda.

## Comprobaciones

- Todas las filas suman su total y todas las columnas suman la fila TOTAL, en los seis años y en cada corte.
- 1970: los dos cuadros del anuario coinciden en las 23 secciones (homicidio + asesinato = cuadro 8).

## Correcciones

- 1972, Boyacá, noche, «otros»: impreso 27; la fila (920) y la columna (576) indican 37. Se usa 37. No afecta al homicidio.

## Incoherencias de la fuente

- 1971: el cuadro 1.2 (p. 11 impresa) da 9.774 homicidios y el 1.4.B, 9.777. Se usa 1.4.B, el que va por departamento.
- Boletín 380, cuadro 2.9: en 1973, 1974 y 1975 la fila «homicidio» repite la de lesiones. No usar esas tres cifras.

## 1969 y 1976-1980: no hay cuadro departamental utilizable

- **1969:** el anuario 1969-1970 cruza delito con ocupación (cuadro 3; 13.524 homicidios en el país) y departamento con
  ocupación (cuadro 2), pero no delito con departamento.
- **1976-1980:** el boletín 380 (`BOL_380_1983-207`) da homicidios solo para el país (cuadro 2.9: 11.959, 13.109, 13.388,
  14.132 y 15.427). Por departamento da sumarios y delitos de todo tipo, o de todos los delitos contra la vida.
- 1968: el cuadro 17 da personas según su estado alcohólico; no sirve.

## Límites

- Departamento donde se abrió el sumario o se cometió el hecho, según el cuadro; no la residencia de la víctima.
- 1971-1975 cuenta sumarios iniciados: depende de la denuncia y de la actividad de los juzgados.
- Las secciones cambian: Casanare aparece en 1974.
