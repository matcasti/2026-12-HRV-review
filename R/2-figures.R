#!/usr/bin/env Rscript
# Figures of the main text ------------------------------------------------
#
# The documents call the builders directly at render time; this script saves the
# same five figures as PNG for anyone who wants them outside the manuscript.

source(here::here("R", "_functions.R"))
source(here::here("R", "_figures.R"))

figures <- list(
  "fig1-argument" = list(
    plot   = plot_argument(),
    width  = 7.0,
    height = 4.4
  ),
  "fig2-blockade-ratios" = list(
    plot   = plot_blockade_ratios(read_output("blockade_effects")),
    width  = 6.8,
    height = 8.4
  ),
  "fig3-kinetics" = list(
    plot   = plot_kinetics(read_data("sa_node_kinetics")),
    width  = 6.0,
    height = 3.2
  ),
  "fig4-correlations" = list(
    plot   = plot_correlations(read_output("correlation_effects")),
    width  = 6.3,
    height = 5.6
  ),
  "fig5-prevalence" = list(
    plot   = plot_prevalence(read_data("prevalence_counts")),
    width  = 5.6,
    height = 3.0
  )
)

dir.create(here::here("figures"), showWarnings = FALSE)

for (name in names(figures)) {
  figure <- figures[[name]]
  ggsave(
    here::here("figures", paste0(name, ".png")),
    figure$plot,
    width  = figure$width,
    height = figure$height,
    dpi    = 320,
    device = ragg::agg_png
  )
  cat("figures/", name, ".png\n", sep = "")
}
