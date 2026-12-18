# 00-setup.R -- paths, packages and shared plotting theme.
# Single responsibility: make the session reproducible. No data is read here.

suppressPackageStartupMessages({
  library(data.table)
  library(ggplot2)
})

# Author names carry accents, and in a session with a C locale knitr escapes
# them in table captions to <U+00F3> and the like. Where a UTF-8 locale is
# available it is set; where it is not, a warning is raised rather than
# rendering broken text.
if (!isTRUE(l10n_info()[["UTF-8"]])) {
  for (loc in c("C.UTF-8", "C.utf8", "en_US.UTF-8", "es_CL.UTF-8")) {
    if (suppressWarnings(Sys.setlocale("LC_CTYPE", loc)) != "") break
  }
  if (!isTRUE(l10n_info()[["UTF-8"]])) {
    warning("Locale is not UTF-8: accents in table captions will come out escaped.",
            call. = FALSE)
  }
}

PATHS <- list(
  raw     = "data-raw",
  derived = "data"
)

#' Resolve a path relative to the repository root regardless of the caller's wd.
#' Quarto renders chunks with the wd set to manuscript/, and a session opened by
#' hand can sit anywhere, so the root is found by walking up to DESCRIPTION.
project_path <- function(...) {
  root <- getwd()
  while (!file.exists(file.path(root, "DESCRIPTION")) && dirname(root) != root) {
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
