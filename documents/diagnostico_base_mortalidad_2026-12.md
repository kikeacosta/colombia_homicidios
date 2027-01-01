---
title: "Diagnóstico de la base de mortalidad subnacional de Colombia"
subtitle: "Estado, actualización y gráficos descriptivos"
date: "2026-12-31, actualizado el 2027-01-01"
lang: es
---

# 1. En breve

- **La base está al día.** Llega a 2025, el último año definitivo del DANE. El 1 de enero de 2027 se añadieron 2024 (275.778 defunciones) y 2025 (284.254).
- **Los totales son correctos.** Los años 2016 a 2025 coinciden uno a uno con las cifras definitivas del DANE.
- **Caquetá 1979-1981 está corregido.** Estaba con el código antiguo 83, con ceros falsos de homicidio, y en algunos totales se contaba dos veces.
- **La serie ajustada y los modelos siguen en 2023**, porque sus insumos de Naciones Unidas (WPP 2024) se usan hasta ese año.
- **Hay una trampa de uso: los homicidios de Bogotá en 1983-1989 y 1995-1997.** Gran parte está en «intención no determinada». Usar solo la causa `homicidio` los subestima mucho.
- **Los gráficos descriptivos se cortaban en 2017.** Ahora llegan a 2025.

# 2. ¿Está actualizada?

| Fuente | En la base | Disponible | Estado |
|---|---|---|---|
| Defunciones DANE (EEVV), microdatos | 1979-2025 | igual | Al día |
| Defunciones DANE, preliminares | no se usan | enero a julio de 2026 | Esperar a la cifra definitiva |
| Población municipal DANE | 1985-2025 en la base; el archivo llega a 2042 | igual | Al día |
| Homicidios de la Policía | 1962-2002 | hay datos abiertos posteriores | Pendiente, ya anotado en el inventario |
| Conflicto armado (MSE) | 1985-2018 | no se buscó una versión nueva | Sin comprobar |

Total de defunciones, base frente al [boletín del DANE del 24 de septiembre de 2026](https://www.dane.gov.co/files/operaciones/EEVV/2026/24-sep-2026/bol-EEVV-Isem2026pr.pdf):

| Año | Base | DANE | Diferencia |
|---|---:|---:|---:|
| 2016 | 223.078 | 223.078 | 0 |
| 2017 | 227.624 | 227.624 | 0 |
| 2018 | 236.932 | 236.932 | 0 |
| 2019 | 244.355 | 244.355 | 0 |
| 2020 | 300.853 | 300.853 | 0 |
| 2021 | 363.089 | 363.089 | 0 |
| 2022 | 287.251 | 287.251 | 0 |
| 2023 | 268.411 | 268.411 | 0 |
| 2024 | 275.778 | 275.778 | 0 |
| 2025 | 284.254 | 284.254 | 0 |

Microdatos: [2024](https://microdatos.dane.gov.co/index.php/catalog/878) (ZIP de 30,59 MB) y [2025](https://microdatos.dane.gov.co/index.php/catalog/915) (ZIP de 31,32 MB). Traen los mismos códigos de edad, sexo, lugar y causa que los de 2023.

# 3. Qué contiene

| Nivel | Todas las causas | Homicidio |
|---|---|---|
| Nacional | 1915-2025, sin huecos | 1915-2025, faltan 19 años antes de 1946 |
| Departamental | 1915-2025, sin huecos | 1915-2025, faltan 11 años antes de 1934; parcial en 1966-1978 |
| Municipal | 1924-2025, faltan 31 años (sobre todo 1937-1950, 1954-1957 y 1968-1978) | 1979-2025 |

- La serie ajustada por subregistro cubre 1950-2023 en el país y 1985-2023 en 29 unidades. No hay versión municipal ajustada.
- La tabla principal tiene 438.004 filas, sin claves repetidas.

![Información disponible por año y nivel (figura actualizada: añade 2024, 2025 y los homicidios de 1950)](../figures/inventory/data_availability_information.png)

# 4. Problemas encontrados

## 4.1 Corregido: Caquetá 1979-1981

Hasta 1981 los microdatos usan el código 83 para Caquetá, y la base no lo pasaba al 18. Ahora lo hace el script 02. Los códigos de municipio son los mismos.

| Año | Homicidios, antes (18) | Homicidios, ahora (18) | Defunciones, antes (18) | Defunciones, ahora (18) |
|---|---:|---:|---:|---:|
| 1979 | 0 (Policía) | 65 | no había | dentro de «Intendencias y comisarías» |
| 1980 | 0 (Policía) | 76 | no había | 1.282 |
| 1981 | 154 (Policía) | 137 | no había | 1.478 |

- La suma de departamentos ya no supera al total nacional por esta causa: sobraban 1.361 defunciones en 1979 y 154 homicidios en 1981.
- Las muertes municipales de esos años ya están en los municipios de Caquetá (Florencia, 18001).
- En 1979 las defunciones de Caquetá no tienen fila departamental: ya están en el total publicado de «Intendencias y comisarías».

## 4.2 Trampa de uso: homicidios de Bogotá

| Periodo | Homicidios sobre el total de muertes violentas en Bogotá |
|---|---:|
| 1985-1989 | 23 % |
| 1995-1997 | 42 % |
| 1998-2004 | 84 % |

En 1988 la base da 239 homicidios en Bogotá y la Policía 1.853. Con las muertes de intención no determinada y de intervención legal son 1.850. En otros años esa suma queda por encima de la Policía (2.473 frente a 1.287 en 1985), así que parte no serán homicidios. Los modelos y los gráficos ya usan la suma. El diccionario de la base no lo advierte.

## 4.3 Años y lugares poco fiables que la base no marca

| Dónde | Qué pasa |
|---|---|
| Antioquia, Atlántico, Cauca, Córdoba, Nariño y Valle, 1980-1984 | El DANE marca subregistro; la base dice «completa» (30 casos) |
| Caldas, Quindío y Risaralda, 1980 | Cerca de la mitad de las muertes de 1981 (Caldas, 2.741 frente a 5.698) |
| Costa Caribe, 1983 | Suben 37 % en un año (16.251 a 22.297) y vuelven a 15.882, sobre todo en Barranquilla y Cartagena; causa sin comprobar |
| Nariño, 2005 | Faltan unas 1.800 muertes; Pasto baja de 2.595 a 1.553 |
| Guainía y Vaupés, 1994 | Sin ningún registro |
| Caquetá, Arauca, Putumayo, San Andrés y Amazonas, 1966-1979 | La serie de la Policía da cero homicidios todos los años (66 casos); la base dice «completa». Son ceros dudosos |
| Bogotá municipal, 1979-1984 | 3.455 muertes están en códigos de municipios anexados y no en 11001 |
| Riosucio (Chocó), 2024 | Se separa Nuevo Belén de Bajirá (27493), y Riosucio pierde la mitad de la población. Para series, sumar los dos |

## 4.4 Límites ya conocidos

- El registro del Caribe es muy bajo antes de 1998. En 1985-1991 la tasa bruta era de 1,6 a 2,8 por mil en La Guajira, Córdoba, Sucre, Magdalena, Cesar y Bolívar, frente a 6,8 en Antioquia.
- 1978 no existe en los microdatos y 1979 está incompleto (110.400 de 135.925).
- La completitud nacional de los años setenta puede ser demasiado alta (punto 3 de los pendientes).

# 5. Gráficos descriptivos, hasta 2025

En estos gráficos «homicide» son las muertes violentas: homicidio, intención no determinada e intervención legal. Las series estandarizadas van de 0 (mínimo) a 1 (máximo).

## 5.1 País

![Muertes violentas](../figures/01_descriptives/homicide_counts.png)

![Tasa bruta de muertes violentas](../figures/01_descriptives/homicide_cdr.png)

![Razón de sexo de la mortalidad general](../figures/01_descriptives/sex_ratios_all_cause_cdr.png)

![Razón de sexo y tasa de muertes violentas, estandarizadas](../figures/01_descriptives/sex_ratios_and_cdr_homics_plus.png)

**2024 y 2025:** la tasa de muertes violentas fue de 31,3 y 32,4 por 100.000, frente a 31,6 en 2023. Está casi estancada desde 2015, entre 29 y 32. La de homicidio subió de 26,8 a 28,3.

**2020 y 2021:** la razón de sexo sube sin que suban las muertes violentas. Coincide con la pandemia, y en 2023 ya había vuelto a su nivel. En esos dos años la razón de sexo no sirve por sí sola para estimar homicidios.

![Razón de sexo donde casi no hay muertes violentas](../figures/01_descriptives/sex_ratio_low_violence_munics.png)

## 5.2 Departamentos

![Departamentos con más de 500.000 habitantes](../figures/01_descriptives/sex_ratios_and_cdr_dptos_large.png)

![Todos los departamentos](../figures/01_descriptives/sex_ratios_and_cdr_dptos.png)

![Cuatro departamentos](../figures/01_descriptives/sex_ratios_and_cdr_dptos_sel.png)

![Razón de sexo menos muertes violentas, estandarizadas](../figures/01_descriptives/sex_ratio_minus_homicide_std.png)

![Antioquia](../figures/01_descriptives/sex_ratio_all_cause_antioquia.png)

Cambios entre 2023 y 2025 en la tasa de muertes violentas por 100.000 (lugar de ocurrencia):

| Suben | 2023 | 2025 | Bajan | 2023 | 2025 |
|---|---:|---:|---|---:|---:|
| Guaviare | 71,2 | 124,0 | Putumayo | 69,8 | 27,9 |
| Norte de Santander | 38,0 | 52,5 | Sucre | 36,2 | 21,2 |
| Risaralda | 33,9 | 44,4 | Arauca | 64,4 | 51,2 |
| La Guajira | 19,8 | 29,2 | Caquetá | 38,6 | 30,5 |

Bolívar, Atlántico y Magdalena siguen muy por encima de su nivel de 2019. En departamentos pequeños, como Guaviare, pocas muertes mueven mucho la tasa.

![Muertes violentas por departamento, 1923-2023, serie ajustada (sin cambios: ya llegaba a 2023)](../figures/07_departments/dept_violent_series.png)

## 5.3 Municipios

![Todos los municipios](../figures/01_descriptives/cdr_all_munics.png)

![Cuatro municipios](../figures/01_descriptives/cdr_few_munics.png)

![Razón de sexo y muertes violentas, todos los municipios](../figures/01_descriptives/cdr_sex_r_cloud_reg.png)

![Lo mismo, municipios de 100.000 habitantes o más](../figures/01_descriptives/cdr_sex_r_cloud_reg_100Kplus.png)

![Lo mismo, con tasas estandarizadas por edad](../figures/01_descriptives/sex_ratios_vs_homicide_asdr_100Kplus.png)

# 6. Qué se cambió y cómo se comprobó

- **Scripts 01, 02, 11, 11b, 60 y 61:** llegan a 2025. El 02, el 11 y el 11b escriben además un corte hasta 2023, el que leen los modelos.
- **Hasta 2023, la base solo cambia en Caquetá 1979-1981.** Se comparó fila por fila con la versión anterior. Los archivos que leen los modelos son iguales, salvo ese cambio de código, que los scripts 53, 65 y 82 ya tenían en cuenta.
- **Script 04:** los gráficos llegan a 2025 (antes, 2017). La tabla de tasas municipales 1985-2017 que escribe queda idéntica. El eje de los paneles ya no se solapa, y Vaupés y Vichada ya no salen planos por una división por cero.
- **Script 05:** su único gráfico pasó al 04. Los insumos del modelo no cambian.
- **Script 32:** llega a 2025 y añade los homicidios de 1950 y los de Bogotá 1925-1961.
- **Serie ajustada (62):** se volvió a calcular con la base nueva y da las mismas 325.350 filas y las mismas cifras, salvo redondeo. Se dejan los archivos anteriores.
- **Sin corregir:** lo de las secciones 4.2 y 4.3.
