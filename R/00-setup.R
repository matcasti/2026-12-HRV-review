# 00-setup.R -- paths, packages and shared plotting theme.
# Single responsibility: make the session reproducible. No data is read here.

suppressPackageStartupMessages({
  library(data.table)
  library(ggplot2)
  # Only the opening figure composes two panels, but loading it here keeps the
  # dependency in one place.
  library(patchwork)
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

# ---- the visual system shared by every figure --------------------------------
#
# The rules are fixed once here and the builders in 03-figures.R only consume
# them. Colour carries identity and never magnitude, no panel uses more than two
# identities, and the message of a figure lives in its caption rather than in a
# title drawn inside the panel, so the rendered document never states it twice.

# Categorical slots. Only the first two appear in any one panel, which is what
# keeps every pair of marks apart under colour vision deficiency.
PAL <- c(
  primary   = "#257de0",  # blue
  secondary = "#f47230",  # orange
  tertiary  = "#00b894"   # aqua, only where a third identity genuinely exists
)

INK <- c(
  strong = "#191919",
  soft   = "#666666",
  grid   = "#e3e3e3",
  band   = "#f2f2f2"
)

#' Shared theme, sized for a journal column rather than for a screen.
theme_review <- function(base_size = 9) {
  theme_minimal(base_size = base_size) +
    theme(
      text                  = element_text(colour = INK[["strong"]]),
      panel.grid.minor      = element_blank(),
      panel.grid.major      = element_line(colour = INK[["grid"]], linewidth = 0.25),
      panel.grid.major.y    = element_blank(),
      axis.title            = element_text(size = rel(0.95), colour = INK[["soft"]]),
      axis.text             = element_text(size = rel(0.9), colour = INK[["soft"]]),
      axis.title.y          = element_blank(),
      strip.text            = element_text(hjust = 0, face = "bold", size = rel(0.95),
                                           colour = INK[["strong"]]),
      strip.placement       = "outside",
      legend.position       = "top",
      legend.justification  = "left",
      legend.key.size       = unit(9, "pt"),
      legend.text           = element_text(size = rel(0.9)),
      legend.margin         = margin(b = 0),
      plot.title.position   = "plot",
      plot.caption.position = "plot",
      plot.caption          = element_text(hjust = 0, size = rel(0.85),
                                           colour = INK[["soft"]], lineheight = 1.15),
      plot.tag              = element_text(face = "bold", size = rel(1.05)),
      plot.margin           = margin(4, 8, 4, 4)
    )
}

#' Variant for a panel whose value axis is y, which needs the gridlines the
#' other way round.
theme_review_y <- function(base_size = 9) {
  theme_review(base_size) +
    theme(
      panel.grid.major.y = element_line(colour = INK[["grid"]], linewidth = 0.25),
      panel.grid.major.x = element_blank(),
      axis.title.y       = element_text(size = rel(0.95), colour = INK[["soft"]],
                                        margin = margin(r = 4))
    )
}
