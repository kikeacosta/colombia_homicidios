# Homicidios por edad: Bogotá 1966-1967 y Risaralda 1972

`dane_anuarios_dept_homicidios_edad_1966_1972.csv`: defunciones registradas. Bogotá, causa 148 (AE-149 de la VII revisión) por
edad y sexo; Risaralda, causas 148 y 149 por edad y zona urbana o rural.

- **Fuente:** `LD_70123_1966_EJ_2` pp. 68-69, `LD_70123_1967_EJ_3` pp. 52-53 y `LD_70119_1972` p. 35, en
  `D:/data/colombia/dane_pdfs/anuarios/departamentales`.
- **Comprobaciones:** las sumas por sexo y por zona dan los totales de `dane_anuarios_dept_homicidios_1966_1977.csv`
  (`code/120_dane_dept_homicide_yearbooks_check.R`).
- **Correcciones:** ninguna. Las casillas en blanco o con puntos se anotan como 0.
- **Límites:** no se sumaron las columnas de edad contra el total de todas las causas. Los grupos de edad de Bogotá y de
  Risaralda no son los mismos.
