# Spain, national deaths by month, sex, marital state and infancy, 1933-1940

Source: INE, *Movimiento natural de la población de España*, volumes 1933-1940, table "Resumen de las defunciones por
meses" (XIX in 1933, XIV after). Transcribed by reading agents on the page images on 2026-12-23; assembled by
`code/102_spain_province_age_cause.R`.

Columns: `year`, `month` (1-12 or `total`), `variable`, `deaths` (use this), `printed`, `note`.
Variables: `both`, `male`, `female`; marital state by sex (`m_single`, ..., `m_unknown`; `m_divorced`, `f_divorced` only
in 1933); deaths under one year and at 1-4 years (`m_under1`, `m_1_4`, ...; not printed in 1933); deaths in charity
establishments (`*_charity_*`) and prisons (`m_prison`, `f_prison`) where the volume prints them.

- Every column adds up over the months, and the year totals by sex equal the provinces in all eight years.
- December 1939, widowed men: set to 3,932; printed 2,932, but the row and the column totals both need 1,000 more.
- June 1935, men: the marital states add up to 10 more than the total, in the month and in the year; left as printed.
- These are deaths by month as the registry counted them in the year; the volumes do not separate late registrations.
