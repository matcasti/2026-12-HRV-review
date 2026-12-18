# 03-figures.R -- figure builders. Each returns a ggplot object; saving is the
# caller's job, so the same builder works in a Quarto chunk and in a script.

BLOCKADE_GROUP_LABELS <- c(
  muscarinic            = "Muscarinic blockade (atropine)",
  ganglionic            = "Ganglionic blockade (trimethaphan)",
  double                = "Double blockade",
  beta                  = "Beta adrenergic blockade",
  alpha                 = "Alpha adrenergic blockade (phentolamine)",
  central_sympatholytic = "Central sympatholysis (clonidine)",
  placebo               = "Placebo"
)

#' Dot plot of post/pre ratios on a log axis, grouped by intervention.
#' Deliberately has no pooled estimate and no confidence intervals: with four
#' independent muscarinic studies reporting means and post-blockade means near
#' zero, neither is defensible. Rows whose centre is a median are shown as a
#' description only. The blockade synthesis appendix sets out the argument.
plot_blockade_ratios <- function(effects) {
  dt <- effects[stratum == "pharmacological" & outcome == "spectral_power"]
  dt[, group_label := factor(
    BLOCKADE_GROUP_LABELS[intervention],
    levels = BLOCKADE_GROUP_LABELS
  )]
  dt[, row_label := paste0(sub(" et al.", "", author), " · ", band,
                           data.table::fifelse(center == "median", " (median)", ""),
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
      labels = c("/1000", "/100", "/10", "no change")
    ) +
    scale_colour_manual(values = c(`TRUE` = "#2563eb", `FALSE` = "grey60"), guide = "none") +
    facet_grid(group_label ~ ., scales = "free_y", space = "free_y", switch = "y") +
    labs(
      title = "Muscarinic blockade divides power by a hundred or more, while in humans beta blockade raises it",
      subtitle = "Ratio between RR spectral power after and before blockade, logarithmic scale",
      caption = "No confidence intervals are shown, because in almost every row the post blockade mean approaches zero and its variance is unreliable. Rows marked (median) are ratios of medians and enter no pooled estimate. Rows marked with a species are not human and are described separately, since in the rat beta blockade lowers LF power.",
      x = NULL
    ) +
    theme_review()
}

#' Dot plot of reported correlations, split by what the HRV index was compared
#' against. Also without a pooled estimate, for the reasons given in the
#' concurrent validity synthesis appendix.
plot_correlations <- function(effects) {
  dt <- data.table::copy(effects)
  dt[, ref_label := data.table::fifelse(
    reference_class == "baroreflex",
    "Baroreflex gain",
    "Direct sympathetic measure"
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
      title = "Reported correlations, with no pooled estimate",
      subtitle = "Rows from one study are not independent, as the cluster column shows",
      x = "Correlation coefficient"
    ) +
    theme_review()
}

#' Save a figure at a size that matches the article column.
save_figure <- function(plot, filename, width = 8, height = 6, dpi = 320) {
  path <- project_path(PATHS$figures, filename)
  ggplot2::ggsave(path, plot, width = width, height = height, dpi = dpi)
  invisible(path)
}
