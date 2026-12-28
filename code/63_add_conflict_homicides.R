# 63_add_conflict_homicides.R
# Adds to the mortality database the conflict homicide victims of the JEP - Comision de la Verdad - HRDAG
# verdata replicates (version 2), by municipality of the event, sex, five-year age group and year 1985-2018,
# as a separate cause, causa = "homicidio_conflicto".
#
# These are DOCUMENTED victims with the missing fields imputed in each replicate, NOT the multiple-systems
# estimate of under-registration. They OVERLAP with the homicides of the vital statistics (causa =
# "homicidio") and must never be added to them. Selection: is_conflict, as in code/51_mse_departments.R.
# Disappearances are not included. Each cell is the mean over the 10 replicates (a victim absent from a
# replicate counts as zero), so counts are not integers; only cells above zero are written.
#
# input : the replicates on the Drive (1.5 GB), read once and cached in
#         data_input/conflict/verdata_homicidios_conflicto_municipio_1985-2018.csv.gz
# output: appends the cause to output/mortalidad_colombia/mortalidad_colombia{,_fuentes,_edad,_edad_fuentes}.csv.gz
#         (rows of this cause are replaced, so the script can be run again), and verification_conflicto.csv.
#         Each table is read, checked against the number of lines of the file, written to a temporary file and
#         checked again before it replaces the original: read_csv once lost a block of ~2,200 rows without an error.
# Run from the project root, AFTER code/60 and code/61, which rewrite those files.

suppressPackageStartupMessages({ library(dplyr); library(tidyr); library(readr); library(data.table) })
od <- "output/mortalidad_colombia"
cache <- "data_input/conflict/verdata_homicidios_conflicto_municipio_1985-2018.csv.gz"
drive <- "I:/My Drive/gits_drive/colombia_bereavement_pdr"

if (!file.exists(cache)) {
  reps <- read_csv(file.path(drive, "data_inter/selected-replicates.csv"), show_col_types = FALSE)$rep[1:10]
  raw <- lapply(reps, function(r) {
    cat("replica", r, "\n")
    d <- data.table::fread(file.path(drive, "data_input/verdata", sprintf("verdata-homicidio-R%d.csv", r)),
                           select = c("is_conflict", "muni_code_hecho", "yy_hecho", "sexo", "edad_categoria"))
    d <- d[is_conflict == TRUE & yy_hecho >= 1985 & yy_hecho <= 2018]
    d[, .N, by = .(cod = sprintf("%05d", as.integer(muni_code_hecho)), anio = yy_hecho, sexo, edad_original = edad_categoria)][, replica := r]
  })
  raw <- rbindlist(raw)
  muni <- raw[, .(victimas = sum(N) / length(reps)), by = .(cod, anio, sexo, edad_original)]
  setorder(muni, cod, anio, sexo, edad_original)
  tot <- raw[, .(n = sum(N)), by = replica]
  attr_tot <- tot$n
  write_csv(as.data.frame(muni), gzfile(cache))
  write_csv(as.data.frame(tot), "data_input/conflict/verdata_homicidios_conflicto_totales_replica.csv")
}
muni <- read_csv(cache, col_types = cols(cod = "c", sexo = "c", edad_original = "c"))
tot_rep <- read_csv("data_input/conflict/verdata_homicidios_conflicto_totales_replica.csv", show_col_types = FALSE)
stopifnot(all(muni$sexo %in% c("HOMBRE", "MUJER")))

base <- muni |> mutate(
  sexo = if_else(sexo == "HOMBRE", "hombres", "mujeres"),
  edad = if_else(edad_original %in% c("85-89", "90-94", "95+"), "85+", edad_original),
  edad_inicio = as.integer(sub("[-+].*", "", edad)),
  edad_fin = if_else(edad == "85+", NA_integer_, suppressWarnings(as.integer(sub(".*-", "", edad)))))
stopifnot(!anyNA(base$edad_inicio))
levels3 <- bind_rows(
  base |> mutate(nivel = "municipal"),
  base |> mutate(nivel = "departamental", cod = substr(cod, 1, 2)),
  base |> mutate(nivel = "nacional", cod = "00"))

old1 <- read_csv(file.path(od, "mortalidad_colombia.csv.gz"), col_types = cols(.default = "c"), na = "")
nombres <- old1 |> filter(causa != "homicidio_conflicto", !is.na(cod)) |> arrange(desc(anio)) |>
  distinct(nivel, cod, .keep_all = TRUE) |> select(nivel, cod, unidad)
div <- read_csv(list.files("data_input/reference", "^DIVIPOLA.*csv$", full.names = TRUE)[1], col_types = cols(.default = "c"))

comun <- list(causa = "homicidio_conflicto", fuente_id = "mse_jep_cev_hrdag",
              archivo = cache, calidad = "imputada_por_la_fuente", cobertura = "parcial",
              nota = paste("solo homicidios del conflicto: víctimas documentadas con campos imputados, promedio de 10 réplicas verdata, municipio del hecho;",
                           "no es la estimación MSE del subregistro; se solapa con causa homicidio y no debe sumarse a ella;",
                           "las edades 0-4 y 85+ concentran artefactos de edad desconocida (se dejan como en la fuente)"))
stamp <- function(d) {
  d <- d |> left_join(nombres, by = c("nivel", "cod"))
  for (n in names(comun)) d[[n]] <- comun[[n]]
  d |> mutate(unidad = coalesce(unidad, paste("código", cod, "(sin nombre en la base)")))
}
edad_rows <- levels3 |>
  summarise(def_registradas = sum(victimas), .by = c(nivel, cod, anio, sexo, edad, edad_inicio, edad_fin))
edad_rows <- bind_rows(edad_rows, edad_rows |> summarise(def_registradas = sum(def_registradas), .by = c(nivel, cod, anio, edad, edad_inicio, edad_fin)) |>
                         mutate(sexo = "total")) |> stamp() |> arrange(nivel, cod, anio, sexo, edad_inicio)
sexo_rows <- levels3 |> summarise(def_registradas = sum(victimas), .by = c(nivel, cod, anio, sexo))
sexo_rows <- bind_rows(sexo_rows, sexo_rows |> summarise(def_registradas = sum(def_registradas), .by = c(nivel, cod, anio)) |> mutate(sexo = "total")) |>
  mutate(edad = "total") |> stamp() |> arrange(nivel, cod, anio, sexo)

# lines of a compressed file, counted without the csv reader (no field of these tables has a line break)
count_lines <- function(path) {
  con <- gzfile(path, "rb"); on.exit(close(con)); n <- 0
  while (length(b <- readBin(con, "raw", 2^24)) > 0) n <- n + sum(b == as.raw(10L))
  n
}
# stops if the table read does not have every row of the file, or has broken rows
check_read <- function(d, path) {
  esperadas <- count_lines(path) - 1
  valor <- d$def_registradas[!is.na(d$def_registradas)]
  rotas <- sum(!d$nivel %in% c("nacional", "departamental", "municipal")) + sum(is.na(suppressWarnings(as.numeric(valor))))
  if (nrow(d) != esperadas || nrow(problems(d)) > 0 || rotas > 0)
    stop(basename(path), ": se leyeron ", nrow(d), " filas de ", esperadas, ", con ", rotas,
         " valores rotos. El archivo no se ha cambiado: volver a correr el script y, si se repite, regenerar la tabla con code/60 o code/61.", call. = FALSE)
}
append_to <- function(file, rows) {
  path <- file.path(od, file)
  if (!file.exists(path)) return(invisible(NULL))
  old <- read_csv(path, col_types = cols(.default = "c"), na = "")
  check_read(old, path)
  old <- old |> filter(causa != "homicidio_conflicto")
  new <- rows |> mutate(across(everything(), as.character))
  if ("elegida" %in% names(old)) new$elegida <- "TRUE"
  falta <- setdiff(names(old), names(new)); new[falta] <- NA_character_
  tmp <- paste0(path, ".tmp")
  write_csv(bind_rows(old, new[names(old)]), gzfile(tmp), na = "")
  escritas <- count_lines(tmp) - 1
  if (escritas != nrow(old) + nrow(new)) {
    file.remove(tmp)
    stop(file, ": se escribieron ", escritas, " filas de ", nrow(old) + nrow(new), ". El archivo no se ha cambiado.", call. = FALSE)
  }
  if (!file.rename(tmp, path)) stop(file, ": no se pudo reemplazar; la tabla nueva está en ", tmp, call. = FALSE)
  cat(file, ": ", nrow(old), " filas previas + ", nrow(new), " de homicidio_conflicto\n", sep = "")
}
append_to("mortalidad_colombia.csv.gz", sexo_rows)
append_to("mortalidad_colombia_fuentes.csv.gz", sexo_rows)
append_to("mortalidad_colombia_edad.csv.gz", edad_rows)
append_to("mortalidad_colombia_edad_fuentes.csv.gz", edad_rows)

# ---- checks ----
chk <- function(check, n, bad, note = "") tibble(check = check, n = n, n_failing = bad, note = note)
tot_media <- mean(tot_rep$n)
s <- function(d, nv) sum(d$def_registradas[d$nivel == nv & d$sexo == "total"])
hom <- old1 |> filter(causa == "homicidio", nivel == "nacional", sexo == "total") |> transmute(anio = as.integer(anio), eevv = as.numeric(def_registradas))
razon <- sexo_rows |> filter(nivel == "nacional", sexo == "total") |> inner_join(hom, by = "anio") |> mutate(r = def_registradas / eevv)
codigos <- unique(muni$cod)
v <- bind_rows(
  chk("total nacional = promedio de las réplicas (tabla por sexo)", 1, as.integer(abs(s(sexo_rows, "nacional") - tot_media) > 0.01), sprintf("%.1f frente a %.1f", s(sexo_rows, "nacional"), tot_media)),
  chk("suma municipal = departamental = nacional", 2, sum(abs(c(s(sexo_rows, "municipal"), s(sexo_rows, "departamental")) - s(sexo_rows, "nacional")) > 0.01)),
  chk("suma por edades = total por sexo (nacional)", 1, as.integer(abs(s(edad_rows, "nacional") - s(sexo_rows, "nacional")) > 0.01)),
  chk("municipios con código en DIVIPOLA", length(codigos), sum(!codigos %in% unlist(div)), paste(head(codigos[!codigos %in% unlist(div)], 10), collapse = " ")),
  chk("conflicto <= homicidio registrado, nacional por año", nrow(razon), sum(razon$r > 1), sprintf("razón conflicto/registrado entre %.2f y %.2f", min(razon$r), max(razon$r))),
  chk("peso de las edades 0-4 y 85+ (posibles artefactos de edad desconocida, % del total)", 1, 0,
      sprintf("0-4: %.2f %%; 85+: %.2f %%", 100 * sum(base$victimas[base$edad == "0-4"]) / sum(base$victimas), 100 * sum(base$victimas[base$edad == "85+"]) / sum(base$victimas))))
write_csv(v, file.path(od, "verification_conflicto.csv"))
print(as.data.frame(v), right = FALSE)
cat(nrow(sexo_rows), "filas por sexo;", nrow(edad_rows), "filas por edad\n")
