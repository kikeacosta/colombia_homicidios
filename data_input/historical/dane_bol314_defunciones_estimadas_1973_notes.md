# Defunciones de 1973 registradas y estimadas, Boletín 314 del DANE

Tres archivos, transcritos y comprobados por `code/144_bol314_deaths_estimated_1973.R`:

| Archivo | Cuadro | Página impresa (PDF) |
|---|---|---|
| `dane_bol314_defunciones_estimadas_1973.csv` | 4: registradas de 1973 por zona y cuatro estimaciones, por sección | 56 (54) |
| `dane_bol314_defunciones_infantiles_1973.csv` | 12: menores de un año, registradas y estimadas | 65 (63) |
| `dane_bol314_tablas_vida_bayona_1964_1973.csv` | 14: tablas de vida nacionales de Bayona | 69-70 (67-68) |

Fuente: DANE, *Boletín Mensual de Estadística* 314, septiembre de 1977 (`D:/data/colombia/dane_pdfs/boletines/BOL_314_1977-141.pdf`), leído en la imagen de la página.

## Qué es cada estimación (nota 1 de los cuadros)

- **A:** Pierret, *Evaluación del subregistro*, DANE, 1976. El boletín no explica el método.
- **B:** Pierret, «Nueva evaluación», promedio de 1970-1975, mínimo y máximo. Salen del solo registro, salvo las cifras entre paréntesis, que salen de tasas brutas (`b_from_rate`).
- **C:** nivel de mortalidad de Potter (método de Brass con las defunciones y el censo ajustado) y registros urbanos, suponiendo que la tasa rural es igual o mayor que la urbana.
- **D:** Bayona, *La medida de la mortalidad en Colombia*, 1977 (tablas modelo Sur; regresión con los departamentos de buenos datos).
- **Infantiles:** A, Pierret 1976; B, censo de 1973 (Boletín 305); C, promedio de las dos.

## Correcciones (la columna `note` guarda el valor impreso)

- Cuadro 4: Atlántico urbano 8.053 → 8.058, Caldas rural 2.302 → 2.306, Valle rural 3.443 → 2.443, Norte de Santander total 6.059 → 6.056. El cuadro 3 del mismo boletín da los valores corregidos, y con ellos cuadran filas y columnas.
- Cuadro 12: Cundinamarca C 2.975 → 3.125 (promedio de A y B; la columna cuadra). Huila y La Guajira tienen C cruzada: 1.212 y 1.431 → 1.941 y 702. Tolima registradas 2.048 → 2.028 (cuadro 10 del anuario 1970-1978; la columna cuadra).
- Cuadro 14, 1973: dx de los hombres de 40 años 2.208 → 2.203; qx de las mujeres de 45 años 0,02586 → 0,02536.

## Sin corregir

Los totales nacionales de A (248.881) y de C (230.935) difieren en 3 y en 1 de la suma de las secciones.

## Límites

- Son estimaciones de 1976-1977, no datos. Suponen mucha más mortalidad infantil que UN IGME.
- B y C parten, al menos en parte, de las defunciones registradas, y no son independientes del registro. De A no se conoce el método.
- Las defunciones registradas coinciden con el anuario de 1970-1978.
