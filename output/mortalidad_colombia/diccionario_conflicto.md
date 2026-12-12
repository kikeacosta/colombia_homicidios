# Causa `homicidio_conflicto`: víctimas del conflicto (CEV-JEP-HRDAG)

Añadida por `code/63_add_conflict_homicides.R` a las tablas de las fases 1 y 2 (`mortalidad_colombia*.csv.gz` y
`mortalidad_colombia_edad*.csv.gz`). Los scripts 60 y 61 la vuelven a añadir cuando reescriben los archivos.

- **Qué es:** víctimas de homicidio del conflicto (`is_conflict`) de las 10 réplicas verdata (versión 2), por municipio
  del hecho, sexo, edad quinquenal y año, 1985-2018; nacional y departamental son su suma.
- **Valor:** promedio de las 10 réplicas (no es entero). Solo se escriben las celdas mayores que cero.
- **No es la estimación MSE:** son víctimas documentadas con los campos faltantes imputados en cada réplica; no incluyen
  el subregistro. No incluyen desapariciones.
- **No sumar con `homicidio`:** se solapa con los homicidios de las estadísticas vitales y de las demás fuentes.
  `todas` ya los contiene en la parte que se registró. Filtrar siempre por `causa`.
- **Lugar:** municipio del hecho (las EEVV de la base son por lugar de ocurrencia de la defunción).
- **Edad:** 0-4 se publica junto (no se separa en 0 y 1-4); 85-89, 90-94 y 95+ se unen en 85+. Los grupos 0-4 (5,5 % del
  total) y 85+ (6,4 %) concentran artefactos de edad desconocida; `code/51_mse_departments.R` los reparte entre 5 y 84,
  aquí se dejan como en la fuente.
- **Marcas:** `calidad = imputada_por_la_fuente`, `cobertura = parcial`, `fuente_id = mse_jep_cev_hrdag`.
- **Comprobaciones:** `verification_conflicto.csv`. Caché: `data_input/conflict/verdata_homicidios_conflicto_municipio_1985-2018.csv.gz`
  (para rehacerla se necesitan las réplicas del Drive, 1,5 GB).
