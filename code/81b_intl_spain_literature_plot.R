# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 81b. Spain: figure for section 5.1 of the report (our figures against the
#      literature)
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# A. national totals: total excess 1936-39, 1936-42 and 1936-43, and violent
#    deaths 1936-39, ours and the published figures. Only the rows of the
#    table of section 5.1 that cover the same years in both.
# B. provinces: H 1936-39 against Salas (military operations + executions in
#    the Nationalist zone), the pair behind the correlation of 0.93 (81).
#    81's own figure uses H 1936-46 instead.
# The published national totals are typed from the table of section 5.1.
#
# input    output/tables/intl_spain_literature_comparison.csv (81)
#          output/tables/intl_spain_excess_split_1936-1946.csv (80)
#          output/tables/intl_spain_uncertainty_national.csv (84)
# output   figures/09_international/spain_literature_section_5_1.png
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
rm(list = ls()); gc(); source("code/00_setup.R")
ours_col <- "#257de0"; lit_col <- "#8a8a8a"; ink <- "#191919"; ink2 <- "#666666"
es <- function(v) format(round(v), big.mark = ".", decimal.mark = ",", scientific = FALSE, trim = TRUE)

cmp <- read_csv("output/tables/intl_spain_literature_comparison.csv", show_col_types = FALSE)
spl <- read_csv("output/tables/intl_spain_excess_split_1936-1946.csv", show_col_types = FALSE)
unc <- read_csv("output/tables/intl_spain_uncertainty_national.csv", show_col_types = FALSE)
ex <- spl |> summarise(x = sum(excess), .by = period)
e39 <- ex$x[ex$period == "1936-1939"]; e42 <- e39 + ex$x[ex$period == "1940-1942"]
H39 <- sum(cmp$H_3639); S39 <- sum(cmp$salas_total)
cat("excess 1936-39", e39, "| 1936-42", e42, "| H 1936-39", H39, "| Salas", S39, "\n"); print(as.data.frame(unc))

# A. national totals ------------------------------------------------------------
rows <- c("Exceso total\n1936–39", "Exceso total\n1936–42", "Exceso total\n1936–43", "Muertes violentas\n1936–39")
lit <- tribble(~row, ~src, ~v,
  1, "Salas", 343500, 1, "Díez Nicolás", 345000, 1, "Ortega y Silvestre", 346000,
  2, "Ortega y Silvestre", 540000, 2, "Díez Nicolás", 559000, 2, "Salas", 567000,
  3, "Maluquer", 572500,
  4, "Salas", S39)
# 1936-43: the report rounds to 590,000 (588,000 to 1942)
our <- tibble(row = 1:4, v = c(e39, e42, 590000, H39), lab = c(es(round(e39, -3)), es(round(e42, -3)), "~590.000", es(round(H39, -2))))
txt <- lit |> summarise(lab = paste(paste(src, es(round(v, -2))), collapse = "  ·  "), x = mean(range(v)), .by = row) |>
  mutate(lab = ifelse(row == 4, paste0(lab, "  (no miden lo mismo: ver nota)"), lab))
gA <- ggplot() +
  geom_point(data = lit, aes(v / 1000, 5 - row, fill = "cifras publicadas"), colour = "white", shape = 21, size = 4, stroke = 0.7) +
  geom_point(data = our, aes(v / 1000, 5 - row + 0.2, fill = "este análisis"), colour = "white", shape = 21, size = 4.6, stroke = 0.7) +
  geom_text(data = our, aes(v / 1000, 5 - row + 0.2, label = lab), hjust = 0, nudge_x = 11, size = 3.5, fontface = "bold", colour = ink) +
  geom_text(data = txt, aes(x / 1000, 5 - row - 0.23, label = lab), size = 3, colour = ink2) +
  scale_y_continuous(breaks = 4:1, labels = rows, limits = c(0.55, 4.5)) +
  scale_x_continuous(limits = c(60, 740), breaks = seq(100, 700, 100)) +
  scale_fill_manual(values = c("este análisis" = ours_col, "cifras publicadas" = lit_col), breaks = c("este análisis", "cifras publicadas"), name = NULL) +
  labs(title = "A. Totales nacionales", x = "miles de muertes", y = NULL) +
  theme_minimal(base_size = 11) +
  theme(legend.position = "top", legend.justification = "left", legend.text = element_text(colour = ink2, size = 10),
        panel.grid.minor = element_blank(), panel.grid.major.y = element_blank(), axis.text.y = element_text(colour = ink, hjust = 1))

# B. provinces ------------------------------------------------------------------
b <- cmp |> filter(H_3639 > 0, salas_total > 0)
out <- cmp |> filter(H_3639 <= 0)
r <- cor(log(b$H_3639), log(b$salas_total))
cat("correlation (log) over", nrow(b), "provinces:", round(r, 3), "| left out (H below 0):", paste(out$province, collapse = ", "), "\n")
b <- b |> mutate(ratio = H_3639 / salas_total, lb = rank(-salas_total) <= 6 | ratio > 1.4 | ratio < 0.62)
print(as.data.frame(b |> arrange(-ratio) |> select(province, H_3639, salas_total, ratio, lb) |> filter(lb | province == "Jaén")))
gB <- ggplot(b, aes(salas_total, H_3639)) +
  geom_abline(slope = 1, intercept = 0, colour = "#9c9c9c", linewidth = 0.5) +
  geom_point(shape = 21, fill = ours_col, colour = "white", size = 3, stroke = 0.7) +
  ggrepel::geom_text_repel(aes(label = ifelse(lb, province, "")), size = 3, colour = ink, seed = 1, max.overlaps = Inf,
                           min.segment.length = 0.3, segment.colour = "#bbbbbb", box.padding = 0.45, point.padding = 0.25) +
  annotate("text", x = 230, y = 285, label = "iguales", size = 3, colour = ink2, angle = 45, vjust = -0.3) +
  scale_x_log10(limits = c(180, 32000), breaks = c(300, 1000, 3000, 10000, 30000), labels = es) +
  scale_y_log10(limits = c(180, 32000), breaks = c(300, 1000, 3000, 10000, 30000), labels = es) +
  coord_equal() +
  labs(title = "B. Muertes violentas por provincia, 1936–39",
       subtitle = paste0(nrow(b), " provincias, escala logarítmica; correlación ", sub(".", ",", sprintf("%.2f", r), fixed = TRUE)),
       x = "Salas (1977)", y = "este análisis (H)") +
  theme_minimal(base_size = 11) + theme(panel.grid.minor = element_blank())

tt <- theme(plot.title = element_text(face = "bold", colour = ink, size = 12), axis.title = element_text(colour = ink2),
            axis.text.x = element_text(colour = ink2), plot.title.position = "plot")
gA <- gA + tt; gB <- gB + tt + theme(plot.subtitle = element_text(colour = ink2))
fig <- ggpubr::ggarrange(gA, gB, ncol = 2, widths = c(1.15, 1))
fig <- ggpubr::annotate_figure(fig,
  top = ggpubr::text_grob("España: nuestras cifras frente a la literatura", face = "bold", size = 15, x = 0.01, hjust = 0, color = ink),
  bottom = ggpubr::text_grob(paste0(
    "Nota: Salas cuenta las muertes violentas por año de ocurrencia, con las inscritas tarde y sin las de causa falsa; H cuenta por año de registro, sin las tardías y con las de causa falsa. Que el total coincida es en parte casualidad.\n",
    "Salas: operaciones militares y ejecuciones en zona nacional; sin la zona republicana. Fuera del panel B, por tener H negativo: ", paste(sub("Palmas (Las)", "Las Palmas", out$province, fixed = TRUE), collapse = " y "), "."),
    size = 8.5, x = 0.01, hjust = 0, color = ink2))
ggsave("figures/09_international/spain_literature_section_5_1.png", fig, w = 14, h = 7, bg = "white", dpi = 160)
