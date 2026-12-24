#!/usr/bin/env Rscript
# Figures of the main text ------------------------------------------------
#
# The documents call the builders directly at render time; this script saves the
# same five figures outside the manuscript: a vector PDF, which is what a
# journal asks for, and a PNG at 320 dpi for anyone who needs a bitmap.

source(here::here("R", "_functions.R"))
source(here::here("R", "_figures.R"))

## The number in each name is the order these figures were drafted in, which is
## not the order the article calls them in. R/3-submission.R maps the names to
## the figure numbers of the submitted text, and changing one name means
## changing that mapping as well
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
  ggsave(
    here::here("figures", paste0(name, ".pdf")),
    figure$plot,
    width  = figure$width,
    height = figure$height,
    device = grDevices::cairo_pdf
  )
  cat("figures/", name, ".png and .pdf\n", sep = "")
}
