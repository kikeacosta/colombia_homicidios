# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 94b. Spain 1926-1979: which data exist, which we have, which are in progress
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# A status chart for the Spain report: one row per data source, one segment
# per run of years with the same status. The status table is written by hand
# from the state of the repository on 2026-12-24, after merging the Spain
# data branches (claude/spain-mortality-data-2ef66c, claude/spain-mortality-2d8c03):
#   - data_input/reference/spain_*.csv, used by scripts 79-99
#   (written as 94 on another branch; renamed 94b because the data session's
#   94_spain_national_cause_age.R has the number)
#   - data_input/spain_mortality: INE volumes 1933-1950 (whole), 1951-1953 (part II), 1926-1932 (only
#     the summary page of deaths by province), INE historical series to 1974, HMD
#   - work/spain_ages/existing_datasets.md in that folder: sources found online, not downloaded
# Update the table when a branch is merged or a transcription ends.
# Output: figures/09_international/spain_data_availability.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

library(ggplot2)

status_levels <- c(
  used     = "En el repositorio y usado en el análisis",
  csv      = "Descargado, usado como control",
  down     = "Descargado, sin usar",
  branch   = "En el repositorio, aún sin usar en el análisis",
  queued   = "En proceso: PDF listo, lectura programada",
  todo     = "Por descargar: bloqueado por ahora",
  skip     = "Disponible, sin intención de leerlo",
  offline  = "Existe, pero no está en línea"
)
status_short <- c(used = "usado", csv = "control", down = "sin usar", branch = "transcrito", queued = "programado", todo = "por descargar",
                  skip = "sin intención de leer", offline = "no en línea")
# blues for our own work (darker = further along), green for the control series, amber for what we want
# and cannot get yet, gray and dashed white for what stays outside
status_fill <- c(used = "#0e3d7e", csv = "#1f7a6d", down = "#a9d8cc", branch = "#1b64be", queued = "#84b9f3",
                 todo = "#f2b84b", skip = "#dedede", offline = "#ffffff")
status_ink  <- c(used = "#ffffff", csv = "#ffffff", down = "#0b0b0b", branch = "#ffffff", queued = "#0b0b0b",
                 todo = "#0b0b0b", skip = "#444444", offline = "#555555")

rows <- tibble::tribble(
  ~group, ~source, ~from, ~to, ~status,
  "INE, por provincia", "Defunciones por sexo", 1926, 1946, "used",
  "INE, por provincia", "Defunciones por sexo", 1947, 1950, "branch",
  "INE, por provincia", "Causas violentas por sexo\n(homicidio, guerra, ejecuciones)", 1933, 1942, "used",
  "INE, por provincia", "Grupos de causas por sexo\n(tifus, nutrición, corazón, mal definidas)", 1933, 1935, "used",
  "INE, por provincia", "Grupos de causas por sexo\n(tifus, nutrición, corazón, mal definidas)", 1936, 1938, "branch",
  "INE, por provincia", "Grupos de causas por sexo\n(tifus, nutrición, corazón, mal definidas)", 1939, 1946, "used",
  "INE, por provincia", "Edad simple 15–44 por sexo\n(leída dos veces a ciegas)", 1933, 1946, "used",
  "INE, por provincia", "Todas las edades por sexo", 1933, 1950, "branch",
  "INE, por provincia", "Causa × edad × sexo: las 43 causas\n(suman todas las muertes de cada edad)", 1933, 1940, "branch",
  "INE, por provincia", "Causa × sexo: las 44 causas\n(sin edad)", 1941, 1950, "branch",
  "INE, por provincia", "Serie histórica INE (tabla 6553): total\n(= nuestro total + muertos < 24 h)", 1930, 1950, "csv",
  "INE, por provincia", "Serie histórica INE (tabla 6553): total\n(= nuestro total + muertos < 24 h)", 1951, 1974, "down",
  "INE, por provincia", "Serie histórica INE: edad y sexo\n(tablas 6555 y 6557)", 1960, 1974, "down",
  "INE, por provincia", "Muertos < 24 h por sexo (6559)\ny muertes por mes (6563)", 1941, 1950, "csv",
  "INE, por provincia", "Muertos < 24 h por sexo (6559)\ny muertes por mes (6563)", 1951, 1974, "down",
  "INE, por provincia", "Nacimientos por sexo\n(por mes desde 1941)", 1933, 1946, "branch",
  "INE, por provincia", "Muertes en prisión\n(por sexo hasta 1940)", 1933, 1950, "branch",
  "INE, por provincia", "Profesión del fallecido", 1933, 1946, "skip",
  "INE, por provincia", "Matrimonios; nacimientos por edad\nde los padres (nacional y capitales)", 1933, 1946, "skip",
  "INE, nacional", "Causas × edad × sexo", 1926, 1932, "branch",
  "INE, nacional", "Causas × edad × sexo", 1933, 1933, "used",
  "INE, nacional", "Causas × edad × sexo", 1934, 1934, "branch",
  "INE, nacional", "Causas × edad × sexo", 1935, 1946, "used",
  "INE, nacional", "Causas × edad × sexo", 1947, 1950, "branch",
  "INE, nacional", "Lista detallada de 200 causas por sexo\n(escorbuto, pelagra, hambre, guerra)", 1941, 1946, "branch",
  "INE, nacional", "Causas violentas detalladas por sexo\n(guerra, ejecuciones; con edad desde 1951)", 1941, 1950, "branch",
  "INE, nacional", "Causas violentas detalladas por sexo\n(guerra, ejecuciones; con edad desde 1951)", 1951, 1953, "branch",
  "INE, nacional", "Defunciones por mes y sexo", 1926, 1940, "branch",
  "Otras fuentes", "OMS: causas violentas × edad × sexo\n(nacional; guerra aparte)", 1951, 1979, "branch",
  "Otras fuentes", "Human Mortality Database\n(nacional, sexo y edad)", 1926, 1932, "down",
  "Otras fuentes", "Human Mortality Database\n(nacional, sexo y edad)", 1933, 1946, "csv",
  "Otras fuentes", "Human Mortality Database\n(nacional, sexo y edad)", 1947, 1979, "down",
  "Otras fuentes", "Censo de 1930, población por provincia,\nsexo y edad (50 provincias)", 1930, 1930, "branch",
  "Otras fuentes", "Censo de 1940, lo mismo\n(50 provincias; tabla del INE y 19 leídas)", 1940, 1940, "branch",
  "Otras fuentes", "Cifras publicadas por provincia\n(Salas, Espinosa, Ortega y Silvestre)", 1936, 1942, "used",
  "Otras fuentes", "Muertos por bombardeo por provincia\n(suma de ciudades, de segunda mano)", 1936, 1939, "used",
  "Otras fuentes", "España en llamas (2003): bombardeos\npor provincia y año", 1936, 1939, "offline",
  "Otras fuentes", "Salas (1977): ejecuciones en la\nzona republicana por provincia", 1936, 1939, "offline"
)

rows$group  <- factor(rows$group, levels = unique(rows$group))
rows$source <- factor(rows$source, levels = rev(unique(rows$source)))
status_levels <- status_levels[names(status_levels) %in% rows$status]  # the legend only shows statuses in use
rows$status <- factor(rows$status, levels = names(status_levels))
status_fill <- status_fill[names(status_levels)]; status_ink <- status_ink[names(status_levels)]
# a label only where the bar is wide enough for the word
short <- status_short[as.character(rows$status)]
rows$label  <- ifelse((rows$to - rows$from + 1) * 2.9 > nchar(short), short, "")
rows$ink    <- status_ink[as.character(rows$status)]
# one-year bars standing alone take their label on the right
alone <- rows$from == rows$to & rows$group == "Otras fuentes"

fig <- ggplot(rows) +
  # war and postwar, behind the data
  annotate("rect", xmin = 1935.5, xmax = 1939.5, ymin = -Inf, ymax = Inf, fill = "#f3f3f3") +
  annotate("rect", xmin = 1939.5, xmax = 1942.5, ymin = -Inf, ymax = Inf, fill = "#f9f9f9") +
  geom_rect(aes(xmin = from - 0.5 + 0.06, xmax = to + 0.5 - 0.06,
                ymin = as.numeric(source) - 0.36, ymax = as.numeric(source) + 0.36,
                fill = status),
            colour = ifelse(rows$status %in% c("skip", "offline"), "#8a8a8a", NA),
            linetype = ifelse(rows$status == "offline", "22", "solid"), linewidth = 0.35) +
  geom_text(aes(x = (from + to) / 2, y = as.numeric(source), label = label),
            colour = rows$ink, size = 2.9) +
  geom_text(data = rows[alone, ], aes(x = to + 0.6, y = as.numeric(source), label = status_short[as.character(status)]), hjust = 0, colour = "#444444", size = 2.9) +
  scale_fill_manual(values = setNames(status_fill, names(status_levels)),
                    labels = status_levels, drop = FALSE, name = NULL) +
  scale_x_continuous(breaks = seq(1926, 1979, 4), expand = expansion(add = 0.3),
                     sec.axis = dup_axis(breaks = c(1937.5, 1941), labels = c("Guerra", "Posguerra"), name = NULL)) +
  scale_y_continuous(breaks = seq_along(levels(rows$source)), labels = levels(rows$source),
                     expand = expansion(add = 0.5)) +
  facet_grid(group ~ ., scales = "free_y", space = "free_y", switch = "y") +
  labs(x = NULL, y = NULL,
       title = "España 1926–1979: qué datos existen, cuáles tenemos y cuáles no vamos a leer",
       subtitle = "Estado al 24 de diciembre de 2026. Cada barra es un tramo de años con el mismo estado.",
       caption = "\"Usado\": en data_input/reference, usado por los scripts 79–99. \"Transcrito\": en data_input/reference, todavía sin usar.\nEl archivo del INE no tiene edades por provincia para 1926–1932. En 1941–1946 las causas por edad solo se publicaron para el total nacional.\nDe los volúmenes de 1947–1953 solo se han leído las tablas marcadas. En 1951 cambia la clasificación de causas: las series no se pueden unir causa por causa.\nLa HMD descargada llega a 2023; aquí se corta en 1979.") +
  guides(fill = guide_legend(nrow = 3, byrow = TRUE,
                             override.aes = list(colour = ifelse(names(status_levels) %in% c("skip", "offline"), "#8a8a8a", NA),
                                                 linetype = ifelse(names(status_levels) == "offline", 2, 1)))) +
  theme_minimal(base_size = 10) +
  theme(legend.position = "bottom", legend.justification = "left",
        panel.grid = element_blank(),
        axis.ticks.x = element_line(colour = "#bdbdbd"),
        axis.text.x.top = element_text(colour = "#555555", face = "italic"),
        strip.placement = "outside",
        strip.text.y.left = element_text(angle = 0, face = "bold", hjust = 1, vjust = 1),
        plot.title = element_text(face = "bold"),
        plot.title.position = "plot", plot.caption.position = "plot",
        plot.caption = element_text(hjust = 0, colour = "#555555"))

ggsave("figures/09_international/spain_data_availability.png", fig,
       width = 14, height = 12, bg = "white", dpi = 160)
