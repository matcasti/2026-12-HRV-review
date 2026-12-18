# 03-figures.R -- figure builders. Each returns a ggplot object; saving is the
# caller's job, so the same builder works in a Quarto chunk and in a script.

BLOCKADE_GROUP_LABELS <- c(
  muscarinic            = "Bloqueo muscarinico (atropina)",
  ganglionic            = "Bloqueo ganglionar (trimetafan)",
  double                = "Bloqueo doble",
  beta                  = "Bloqueo beta-adrenergico",
  alpha                 = "Bloqueo alfa-adrenergico (fentolamina)",
  central_sympatholytic = "Simpaticolisis central (clonidina)",
  placebo               = "Placebo"
)

#' Dot plot of post/pre ratios on a log axis, grouped by intervention.
#' Deliberately has no pooled estimate and no confidence intervals: with four
#' independent muscarinic studies reporting means and post-blockade means near
#' zero, neither is defensible. Rows whose centre is a median are shown as a
#' description only. See analysis/01-blockade-synthesis.qmd for the argument.
plot_blockade_ratios <- function(effects) {
  dt <- effects[stratum == "pharmacological" & outcome == "spectral_power"]
  dt[, group_label := factor(
    BLOCKADE_GROUP_LABELS[intervention],
    levels = BLOCKADE_GROUP_LABELS
  )]
  dt[, row_label := paste0(sub(" et al.", "", author), " · ", band,
                           data.table::fifelse(center == "median", " (mediana)", ""),
                           data.table::fifelse(species == "human", "",
                                               paste0(" (", species, ")")))]
  dt <- dt[order(group_label, -ratio)]
  dt[, row_label := factor(row_label, levels = unique(row_label))]

  ggplot(dt, aes(x = ratio, y = row_label)) +
    geom_vline(xintercept = 1, linetype = "dashed", linewidth = 0.4) +
    geom_point(aes(colour = intervention == "beta"), size = 2.6) +
    geom_text(aes(label = fold_label), hjust = -0.35, size = 3) +
    scale_x_log10(
      limits = c(3e-4, 6),
      breaks = c(1e-3, 1e-2, 1e-1, 1),
      labels = c("/1000", "/100", "/10", "sin cambio")
    ) +
    scale_colour_manual(values = c(`TRUE` = "#2563eb", `FALSE` = "grey60"), guide = "none") +
    facet_grid(group_label ~ ., scales = "free_y", space = "free_y", switch = "y") +
    labs(
      title = "El bloqueo muscarinico divide la potencia por cien o mas; en humanos el betabloqueo la aumenta",
      subtitle = "Razon entre la potencia espectral del RR despues y antes del bloqueo, escala logaritmica",
      caption = "Sin intervalos de confianza: en casi todas las filas la media tras el bloqueo se acerca a cero y su varianza no es fiable. Las filas marcadas (mediana) son razones de medianas y no entran en ninguna estimacion agrupada. Las filas marcadas con una especie no son humanas y se describen aparte: en la rata el betabloqueo baja la potencia LF.",
      x = NULL
    ) +
    theme_review()
}

#' Dot plot of reported correlations, split by what the HRV index was compared
#' against. Also without a pooled estimate, for the reasons in
#' analysis/02-correlation-synthesis.qmd.
plot_correlations <- function(effects) {
  dt <- data.table::copy(effects)
  dt[, ref_label := data.table::fifelse(
    reference_class == "baroreflex",
    "Ganancia barorrefleja",
    "Medida simpatica directa"
  )]
  dt[, row_label := paste0(sub(" et al.", "", study), " · ", hrv_index)]
  dt <- dt[order(ref_label, r)]
  dt[, row_label := factor(row_label, levels = unique(row_label))]

  ggplot(dt, aes(x = r, y = row_label)) +
    geom_vline(xintercept = 0, linewidth = 0.4) +
    geom_point(aes(size = n), colour = "grey30") +
    scale_x_continuous(limits = c(-1, 1), breaks = seq(-1, 1, 0.5)) +
    scale_size_continuous(range = c(1.5, 4.5), name = "n") +
    facet_grid(ref_label ~ ., scales = "free_y", space = "free_y", switch = "y") +
    labs(
      title = "Correlaciones reportadas, sin estimador combinado",
      subtitle = "Las filas de un mismo estudio no son independientes; ver la columna cluster_id",
      x = "Coeficiente de correlacion"
    ) +
    theme_review()
}

#' Save a figure at a size that matches the manuscript column.
save_figure <- function(plot, filename, width = 8, height = 6, dpi = 320) {
  path <- project_path(PATHS$figures, filename)
  ggplot2::ggsave(path, plot, width = width, height = height, dpi = dpi)
  invisible(path)
}
