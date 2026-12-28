# Estimación de las defunciones de 1957 por departamento, sexo y edad (año completo)

**No es un dato publicado.** Las filas `status = estimated` combinan las muertes publicadas de enero-septiembre con 22.305 muertes de 5 años y más (o de edad no especificada) cuya edad por departamento se estimó; las columnas `*_estimated` dicen cuántas son en cada celda. Las filas `published` (totales, menores de 1 año, 1-4 y Total nacional) son del año completo publicado.

- **Método:** por sexo, el patrón de edad de cada departamento en enero-septiembre se ajustó (ajuste proporcional iterativo) a lo que falta de cada departamento y a lo que falta de cada edad en el país, y se redondeó sin alterar ninguno de los dos totales.
- **Supuesto:** el patrón de edad de cada departamento no cambió en el último trimestre, salvo el cambio nacional. Un cambio propio de un departamento (por ejemplo, de la violencia) no se ve.
- **Prueba:** `test_under_five.csv` aplica el mismo método a los menores de 5 años, cuyo dato real se conoce. Es una prueba indirecta: no hay dato con el que comprobar las edades adultas.
- `age_structure_vs_1958.csv` compara la estructura por edad con la de 1958 (índice de disimilitud, en %).
- Script: `R/dane_defunciones_1957_estimacion.R` de `dane_biblioteca`.
