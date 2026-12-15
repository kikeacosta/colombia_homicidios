# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 94. Spain 1926-1946: which data exist, which we have, which are in progress
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# A status chart for the Spain report: one row per data source, one segment
# per run of years with the same status. The status table is written by hand
# from the state of the repository and of the Spain data session on
# 2026-12-13:
#   - main: data_input/reference/spain_*.csv (used by scripts 79-93)
#   - branch claude/spain-mortality-data-2ef66c: violent causes 1933-1935
#   - branch claude/spain-mortality-2d8c03: cause groups 1933-1943 and ages
#     15-44 for 1943-1946; national table of causes by age in progress
#   - D:/data/spain_mortality: INE volumes 1933-1946 (whole), 1926-1932 (only
#     the summary page of deaths by province)
#   - existing_datasets.md in that folder: sources found online, not downloaded
# Update the table when a branch is merged or a transcription ends.
# Output: figures/09_international/spain_data_availability.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

library(ggplot2)

status_levels <- c(
  used     = "En el repositorio y usado en el análisis",
  branch   = "Transcrito, en una rama sin fusionar",
  progress = "En proceso de transcripción",
  pdf      = "PDF descargado, sin transcribir",
  online   = "Existe en línea, no descargado",
  offline  = "Existe, pero no está en línea"
)
status_short <- c(used = "usado", branch = "transcrito", progress = "en curso",
                  pdf = "PDF", online = "en línea", offline = "no en línea")
# Ordinal blue ramp (validated: monotone lightness, light end 2.06:1 on white)
# for the four steps of our own work; gray for what is outside it
status_fill <- c(used = "#0e3d7e", branch = "#1b64be", progress = "#338ced",
                 pdf = "#84b9f3", online = "#e4e4e4", offline = "#ffffff")
status_ink  <- c(used = "#ffffff", branch = "#ffffff", progress = "#ffffff",
                 pdf = "#0b0b0b", online = "#0b0b0b", offline = "#555555")

rows <- tibble::tribble(
  ~group, ~source, ~from, ~to, ~status,
  "INE, por provincia", "Defunciones por sexo", 1926, 1946, "used",
  "INE, por provincia", "Causas violentas por sexo\n(homicidio, guerra, ejecuciones)", 1933, 1935, "branch",
  "INE, por provincia", "Causas violentas por sexo\n(homicidio, guerra, ejecuciones)", 1936, 1942, "used",
  "INE, por provincia", "Grupos de causas por sexo\n(tifus, nutrición, corazón, mal definidas)", 1933, 1935, "branch",
  "INE, por provincia", "Grupos de causas por sexo\n(tifus, nutrición, corazón, mal definidas)", 1936, 1938, "pdf",
  "INE, por provincia", "Grupos de causas por sexo\n(tifus, nutrición, corazón, mal definidas)", 1939, 1943, "branch",
  "INE, por provincia", "Grupos de causas por sexo\n(tifus, nutrición, corazón, mal definidas)", 1944, 1946, "pdf",
  "INE, por provincia", "Edad simple 15–44 por sexo\n(provisional: falta 2.ª lectura)", 1933, 1942, "used",
  "INE, por provincia", "Edad simple 15–44 por sexo\n(provisional: falta 2.ª lectura)", 1943, 1946, "branch",
  "INE, por provincia", "Todas las edades por sexo", 1926, 1932, "online",
  "INE, por provincia", "Todas las edades por sexo", 1933, 1946, "pdf",
  "INE, nacional", "Causas × edad × sexo", 1926, 1932, "online",
  "INE, nacional", "Causas × edad × sexo", 1933, 1946, "progress",
  "INE, nacional", "Serie histórica INE (datos.gob.es)\nprovincia × sexo, por mes desde 1941", 1930, 1946, "online",
  "Otras fuentes", "Human Mortality Database\n(nacional, sexo y edad)", 1926, 1946, "online",
  "Otras fuentes", "Censos 1930 y 1940\n(población por provincia, sexo, edad)", 1930, 1930, "online",
  "Otras fuentes", "Censos 1930 y 1940\n(población por provincia, sexo, edad)", 1940, 1940, "online",
  "Otras fuentes", "Cifras publicadas por provincia\n(Salas, Espinosa, Ortega y Silvestre)", 1936, 1942, "used",
  "Otras fuentes", "Muertos por bombardeo por provincia\n(suma de ciudades, de segunda mano)", 1936, 1939, "used",
  "Otras fuentes", "España en llamas (2003): bombardeos\npor provincia y año", 1936, 1939, "offline",
  "Otras fuentes", "Salas (1977): ejecuciones en la\nzona republicana por provincia", 1936, 1939, "offline"
)

rows$group  <- factor(rows$group, levels = unique(rows$group))
rows$source <- factor(rows$source, levels = rev(unique(rows$source)))
rows$status <- factor(rows$status, levels = names(status_levels))
rows$label  <- ifelse(rows$to - rows$from >= 2, status_short[as.character(rows$status)], "")
rows$ink    <- status_ink[as.character(rows$status)]

fig <- ggplot(rows) +
  # war and postwar, behind the data
  annotate("rect", xmin = 1935.5, xmax = 1939.5, ymin = -Inf, ymax = Inf, fill = "#f3f3f3") +
  annotate("rect", xmin = 1939.5, xmax = 1942.5, ymin = -Inf, ymax = Inf, fill = "#f9f9f9") +
  geom_rect(aes(xmin = from - 0.5 + 0.06, xmax = to + 0.5 - 0.06,
                ymin = as.numeric(source) - 0.36, ymax = as.numeric(source) + 0.36,
                fill = status),
            colour = ifelse(rows$status %in% c("online", "offline"), "#8a8a8a", NA),
            linetype = ifelse(rows$status == "offline", "22", "solid"), linewidth = 0.35) +
  geom_text(aes(x = (from + to) / 2, y = as.numeric(source), label = label),
            colour = rows$ink, size = 2.9) +
  scale_fill_manual(values = setNames(status_fill, names(status_levels)),
                    labels = status_levels, drop = FALSE, name = NULL) +
  scale_x_continuous(breaks = seq(1926, 1946, 2), expand = expansion(add = 0.3),
                     sec.axis = dup_axis(breaks = c(1937.5, 1941), labels = c("Guerra", "Posguerra"), name = NULL)) +
  scale_y_continuous(breaks = seq_along(levels(rows$source)), labels = levels(rows$source),
                     expand = expansion(add = 0.5)) +
  facet_grid(group ~ ., scales = "free_y", space = "free_y", switch = "y") +
  labs(x = NULL, y = NULL,
       title = "España 1926–1946: qué datos de mortalidad existen y cuáles tenemos",
       subtitle = "Estado al 13 de diciembre de 2026. Cada barra es un tramo de años con el mismo estado.",
       caption = "\"Usado\": en data_input/reference de la rama principal, usado por los scripts 79–93. \"Transcrito\": en las ramas de la sesión de datos de España, aún sin fusionar.\nLos volúmenes 1926–1932 descargados solo tienen la hoja resumen de defunciones por provincia y sexo.") +
  guides(fill = guide_legend(nrow = 2, byrow = TRUE,
                             override.aes = list(colour = c(NA, NA, NA, NA, "#8a8a8a", "#8a8a8a"),
                                                 linetype = c(1, 1, 1, 1, 1, 2)))) +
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
       width = 12, height = 7.2, bg = "white", dpi = 160)
