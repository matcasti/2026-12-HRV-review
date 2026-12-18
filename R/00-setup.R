# 00-setup.R -- paths, packages and shared plotting theme.
# Single responsibility: make the session reproducible. No data is read here.

suppressPackageStartupMessages({
  library(data.table)
  library(ggplot2)
})

# El texto lleva tildes, y en una sesion con locale C knitr escapa los acentos
# de los titulos de tabla a <U+00F3> y similares. Donde haya un locale UTF-8
# disponible se fija; donde no, se avisa en lugar de renderizar texto roto.
if (!isTRUE(l10n_info()[["UTF-8"]])) {
  for (loc in c("C.UTF-8", "C.utf8", "en_US.UTF-8", "es_CL.UTF-8")) {
    if (suppressWarnings(Sys.setlocale("LC_CTYPE", loc)) != "") break
  }
  if (!isTRUE(l10n_info()[["UTF-8"]])) {
    warning("Locale sin UTF-8: los acentos de los titulos de tabla saldran escapados.",
            call. = FALSE)
  }
}

PATHS <- list(
  raw     = file.path("data", "raw"),
  derived = file.path("data", "derived"),
  figures = "figures"
)

#' Resolve a path relative to the project root regardless of the caller's wd.
#' Quarto renders chunks with the wd set to the project root (see _quarto.yml),
#' so this is a guard for interactive use from R/ or analysis/.
project_path <- function(...) {
  root <- getwd()
  while (!file.exists(file.path(root, "_quarto.yml")) && dirname(root) != root) {
    root <- dirname(root)
  }
  file.path(root, ...)
}

theme_review <- function(base_size = 11) {
  theme_minimal(base_size = base_size) +
    theme(
      panel.grid.minor = element_blank(),
      panel.grid.major.y = element_blank(),
      axis.title.y = element_blank(),
      strip.text = element_text(hjust = 0, face = "bold"),
      plot.title.position = "plot"
    )
}
