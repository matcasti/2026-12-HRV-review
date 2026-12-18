#!/usr/bin/env Rscript
# 05-check-pii.R -- busca datos personales en los archivos que git versionaria
# (RUT, correos, telefonos chilenos). Falla con estado distinto de cero si encuentra
# alguno, para correrlo antes de cada push (`make check`).
# El correo institucional del autor de correspondencia es publico y se permite.

PATTERNS <- c(
  rut   = "(^|[^0-9.])(\\d{1,2}\\.\\d{3}\\.\\d{3}|\\d{7,8})-[0-9kK]($|[^0-9A-Za-z])",
  email = "[[:alnum:]._-]+@[[:alnum:].-]+\\.[A-Za-z]{2,}",
  phone = "(^|[^0-9.])(\\+?56)?9\\d{8}($|[^0-9.])"
)
ALLOW <- c("matias\\.castillo@umag\\.cl", "doi\\.org", "@(article|book|incollection|inproceedings|misc|techreport)\\{")

#' Lineas de un archivo de texto; NULL si el archivo es binario.
read_text_lines <- function(f) {
  raw <- readBin(f, "raw", file.size(f))
  if (any(raw == as.raw(0))) return(NULL)
  iconv(strsplit(rawToChar(raw), "\r?\n")[[1]], "UTF-8", "UTF-8", sub = "?")
}

#' Coincidencias de cada patron en un archivo: data.frame(file, line, pattern).
scan_file <- function(f) {
  lines <- read_text_lines(f)
  if (is.null(lines)) return(NULL)
  for (a in ALLOW) lines[grepl(a, lines, perl = TRUE)] <- ""
  # digitos separados por espacios (codigo de pais, numero en grupos) se unen antes de buscar telefonos
  joined <- gsub("(?<=\\d)[ ]+(?=[+\\d])", "", lines, perl = TRUE)
  hits <- lapply(names(PATTERNS), function(p) {
    i <- grep(PATTERNS[[p]], if (p == "phone") joined else lines, perl = TRUE)
    if (length(i)) data.frame(file = f, line = i, pattern = p)
  })
  do.call(rbind, hits)
}

files <- system("git ls-files --cached --others --exclude-standard", intern = TRUE)
files <- files[file.exists(files) & !grepl("\\.(docx|png|pdf|tiff?)$", files)]
hits <- do.call(rbind, lapply(files, scan_file))

if (!is.null(hits) && nrow(hits)) {
  cat("Posibles datos personales en archivos versionados:\n")
  print(hits, row.names = FALSE)
  quit(status = 1)
}
cat(sprintf("Datos personales: ninguno en %d archivos versionados.\n", length(files)))
