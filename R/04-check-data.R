#!/usr/bin/env Rscript
# 04-check-data.R -- integridad de las tablas de extraccion.
# Falla con estado distinto de cero si algo no cuadra, para usar en CI.

suppressPackageStartupMessages(library(data.table))

# Sube desde el directorio actual hasta encontrar la raiz del repositorio.
find_root <- function(start = getwd()) {
  root <- normalizePath(start, mustWork = TRUE)
  while (!file.exists(file.path(root, "DESCRIPTION")) && dirname(root) != root) {
    root <- dirname(root)
  }
  if (!file.exists(file.path(root, "DESCRIPTION"))) {
    stop("No se encontro DESCRIPTION: ejecuta este script dentro del repositorio.")
  }
  root
}
root <- find_root()

problemas <- character()

check <- function(condicion, mensaje) {
  if (!isTRUE(condicion)) problemas <<- c(problemas, mensaje)
}

blockade <- fread(file.path(root, "data-raw", "blockade_extraction.csv"))
corr     <- fread(file.path(root, "data-raw", "correlations_extraction.csv"))
unret    <- fread(file.path(root, "data-raw", "unretrieved_studies.csv"))

# Toda fila de extraccion declara de donde salio la cifra.
check(all(nzchar(blockade$source_location)), "blockade: hay filas sin source_location")
check(all(nzchar(corr$source_location)),     "correlations: hay filas sin source_location")

# Ninguna media es negativa o cero: son potencias y desviaciones.
check(all(blockade$mean_pre > 0 & blockade$mean_post >= 0), "blockade: medias no positivas")

# El tipo de dispersion esta en el vocabulario esperado.
check(all(blockade$disp_type %in% c("SD", "SEM", "SE_median", "IQR", "undeclared")),
      "blockade: disp_type fuera de vocabulario")

# La escala de las medias esta en el vocabulario esperado. Una fila sin escala
# declarada se trata como identity aguas abajo, asi que aqui se exige explicita.
check("scale" %in% names(blockade), "blockade: falta la columna scale")
check(all(blockade$scale %in% c("identity", "log")), "blockade: scale fuera de vocabulario")

# El estadistico de centro esta en el vocabulario esperado. Una fila sin centro
# declarado se trata como mean aguas abajo, asi que aqui se exige explicito.
check("center" %in% names(blockade), "blockade: falta la columna center")
check(all(blockade$center %in% c("mean", "median")), "blockade: center fuera de vocabulario")

# Una mediana no viene con una SD alrededor de una media, asi que no puede
# declarar SD ni SEM: su dispersion es el error estandar de la mediana.
check(all(blockade[center == "median", disp_type] %in% c("SE_median", "IQR")),
      "blockade: fila con mediana que declara SD o SEM")
check(all(blockade[disp_type %in% c("SE_median", "IQR"), center] == "median"),
      "blockade: dispersion de mediana en una fila cuyo centro no es la mediana")

# Una media en escala log puede ser negativa, pero en escala identity la
# potencia y la varianza son siempre positivas.
check(all(blockade[scale == "identity", c(mean_pre, mean_post)] > 0),
      "blockade: media no positiva en escala identity")

# Las correlaciones estan en rango.
check(all(is.na(corr$r) | abs(corr$r) <= 1), "correlations: hay r fuera de [-1, 1]")

# Una fila sin r debe estar marcada como tal, y viceversa.
check(all(corr[is.na(r), r_reported == FALSE]), "correlations: fila sin r marcada como reportada")

# Fisher z exige n > 3.
check(all(corr[r_reported == TRUE & !is.na(n), n > 3]), "correlations: n <= 3 en una fila con r")

# Ningun estudio esta a la vez extraido y declarado no recuperable.
# La comparacion usa autor y anio: hay dos Pagani distintos (1986 y 1997) y
# comparar solo por apellido daria un falso positivo.
clave <- function(autor, anio) paste(tolower(trimws(autor)), anio)
solapados <- intersect(clave(blockade$author, blockade$year), clave(unret$study, unret$year))
check(length(solapados) == 0,
      paste("estudio en extraccion y en no recuperables:", paste(solapados, collapse = ", ")))

# Toda cita del texto (@clave) existe en la bibliografia. Las referencias cruzadas de
# Quarto (@sec-, @fig-, @tbl-, @eq-...) y los correos no son citas.
qmd <- list.files(file.path(root, "manuscript"), pattern = "\\.qmd$",
                  recursive = TRUE, full.names = TRUE)
texto <- unlist(lapply(qmd, readLines, encoding = "UTF-8", warn = FALSE))
# El guion previo de la forma [-@clave] (cita con autor suprimido) si cuenta.
citas <- unlist(regmatches(texto, gregexpr("(?<![[:alnum:]._])@[[:alpha:]][[:alnum:]_:-]*", texto, perl = TRUE)))
citas <- unique(sub("^@", "", citas))
citas <- citas[!grepl("^(sec|fig|tbl|eq|lst|thm|lem|cor|prp|cnj|def|exm|exr|sol|rem)-", citas)]
bib <- readLines(file.path(root, "manuscript", "references.bib"), encoding = "UTF-8", warn = FALSE)
claves <- sub("^@[[:alpha:]]+\\{([^,]+),.*$", "\\1", grep("^@[[:alpha:]]+\\{", bib, value = TRUE))
rotas <- setdiff(citas, claves)
check(length(rotas) == 0, paste("citas sin entrada en references.bib:", paste(rotas, collapse = ", ")))

if (length(problemas)) {
  cat("FALLAS:\n"); cat(paste0("  - ", problemas, collapse = "\n"), "\n")
  quit(status = 1)
}
cat("Integridad de datos: todo en orden.\n")
cat(sprintf("  blockade: %d filas, %d estudios\n", nrow(blockade), uniqueN(blockade$author)))
cat(sprintf("  correlations: %d filas, %d estudios, %d clusters\n",
            nrow(corr), uniqueN(corr$study), uniqueN(corr$cluster_id)))
cat(sprintf("  no recuperables: %d\n", nrow(unret)))
cat(sprintf("  citas: %d claves usadas, %d en la bibliografia\n", length(citas), length(claves)))
