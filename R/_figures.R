# Figure builders ---------------------------------------------------------
#
# Each builder returns a ggplot object, so the same code serves a Quarto chunk
# and a saved PNG. The rules are fixed once here: colour carries identity and
# never magnitude, no panel holds more than two identities, and the message of a
# figure lives in its caption and not in a title drawn inside the panel.

## Two categorical slots, far enough apart under colour vision deficiency
PAL <- c(primary = "#257de0", secondary = "#f47230")

INK <- c(strong = "#191919", soft = "#666666", grid = "#e3e3e3", band = "#f2f2f2")

## Shared theme, sized for a journal column rather than a screen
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

## For a panel whose values run up the y axis, which needs the gridlines the
## other way round
theme_review_y <- function(base_size = 9) {
  theme_review(base_size) +
    theme(
      panel.grid.major.y = element_line(colour = INK[["grid"]], linewidth = 0.25),
      panel.grid.major.x = element_blank(),
      axis.title.y       = element_text(size = rel(0.95), colour = INK[["soft"]],
                                        margin = margin(r = 4))
    )
}

# Figure 1: what the argument claims ---------------------------------------

## Three conditions of the generative model. The two manipulations lower the
## mean RR interval by the same amount; only one of them touches the diffusion.
ARGUMENT_CONDITIONS <- list(
  list(key = "Baseline",               mu = 900, sigma = 55),
  list(key = "Sympathetic activation", mu = 800, sigma = 55),
  list(key = "Vagal withdrawal",       mu = 800, sigma = 24)
)

## Panel A shows the series, panel B what each statistic reports. The figure
## exists for the row of near-zero bars: under a change in the sympathetic input
## every variability index is blind and only the mean moves. The data are
## simulated, which the caption of every caller has to say.
plot_argument <- function() {
  conditions <- vapply(ARGUMENT_CONDITIONS, `[[`, character(1), "key")

  series <- rbindlist(lapply(ARGUMENT_CONDITIONS, function(condition) {
    rr <- simulate_rr(condition$mu, condition$sigma)
    data.table(condition = condition$key, t = seq_along(rr) / 4, rr = rr)
  }))
  series[, condition := factor(condition, levels = conditions)]

  statistics <- rbindlist(lapply(ARGUMENT_CONDITIONS, function(condition) {
    rr_statistics(simulate_rr(condition$mu, condition$sigma))[
      , condition := condition$key
    ][]
  }))

  ## Everything is read against the baseline, which then drops out
  baseline <- statistics[condition == "Baseline", .(statistic, reference = value)]
  statistics <- merge(statistics, baseline, by = "statistic")
  statistics[, pct := 100 * (value - reference) / reference]
  statistics <- statistics[condition != "Baseline"]
  statistics[, condition := factor(condition, levels = conditions[-1])]
  statistics[, statistic := factor(statistic, levels = rr_statistics(1:10)$statistic)]
  statistics[, is_level := statistic == "Mean RR"]

  ## Only the first two minutes are drawn, because five would compress the
  ## beat-to-beat texture this panel exists to show
  series_panel <- ggplot(series[t <= 120], aes(t, rr)) +
    geom_line(linewidth = 0.28, colour = PAL[["primary"]]) +
    facet_wrap(~condition, ncol = 1, strip.position = "top") +
    scale_x_continuous(expand = expansion(mult = c(0.01, 0.01))) +
    scale_y_continuous(limits = c(640, 1160), breaks = c(700, 900, 1100)) +
    labs(x = "Time (s)", y = "RR interval (ms)", tag = "A") +
    theme_review_y()

  statistics_panel <- ggplot(statistics, aes(pct, statistic)) +
    geom_vline(xintercept = 0, linewidth = 0.4, colour = INK[["soft"]]) +
    geom_segment(aes(x = 0, xend = pct, yend = statistic, colour = is_level),
                 linewidth = 2.2, lineend = "butt") +
    ## A change that rounds to nothing is printed as nothing rather than as
    ## "+0%" or "-0%", because the sign would suggest a direction the figure
    ## exists to deny
    geom_text(aes(label = fifelse(abs(pct) < 0.5, "0%", sprintf("%+.0f%%", pct)),
                  hjust = ifelse(pct < 0, 1.18, -0.18)),
              size = 2.4, colour = INK[["soft"]]) +
    facet_wrap(~condition, ncol = 1) +
    scale_colour_manual(values = c(`TRUE` = PAL[["secondary"]],
                                   `FALSE` = PAL[["primary"]]), guide = "none") +
    scale_x_continuous(limits = c(-112, 26), breaks = c(-100, -50, 0),
                       labels = function(x) paste0(x, "%")) +
    scale_y_discrete(limits = rev) +
    labs(x = "Change from baseline", tag = "B") +
    theme_review() +
    theme(axis.text.y = element_text(colour = INK[["strong"]]))

  patchwork::wrap_plots(series_panel, statistics_panel, widths = c(1, 1.15))
}

# Figure 2: autonomic blockade ---------------------------------------------

BLOCKADE_GROUPS <- c(
  muscarinic            = "Muscarinic blockade",
  ganglionic            = "Ganglionic blockade",
  double                = "Double blockade",
  beta                  = "Beta adrenergic blockade",
  alpha                 = "Alpha adrenergic blockade",
  central_sympatholytic = "Central sympatholysis",
  placebo               = "Placebo and repeatability"
)

## Post over pre ratios on a log axis, grouped by intervention. No pooled
## estimate and no intervals, because the post-blockade means approach zero and
## neither would be defensible. Labels are selective: every value is on the
## axis, and the printed fold is kept for the rows the argument turns on.
plot_blockade_ratios <- function(effects) {
  ratios <- effects[stratum == "pharmacological" & outcome == "spectral_power"]
  ratios[, group_label := factor(BLOCKADE_GROUPS[intervention], levels = BLOCKADE_GROUPS)]
  ratios[, row_label := paste0(
    sub(" et al\\.", "", author), " \u00b7 ", band,
    fifelse(center == "median", " (median)", ""),
    fifelse(species == "human", "", paste0(" (", species, ")"))
  )]

  ## One laboratory can contribute several comparisons to the same intervention
  ## and the same band: two doses, two articles, two age groups or two breathing
  ## conditions. Left alone they collapse onto one line and are drawn, with
  ## their labels, on top of each other. Each row that shares a name therefore
  ## takes a qualifier built from whatever actually tells those rows apart: the
  ## dose, the year, the arm named in the source location, and last the sample
  ## size. Only the fields that differ are appended, so a unique row keeps its
  ## short name.
  dose <- regexpr("[0-9.]+ ?(mg|ug|\u00b5g)(/kg)?", ratios$drug_dose)
  ratios[, dose_tag := fifelse(
    dose > 0,
    substring(drug_dose, dose, dose + attr(dose, "match.length") - 1L),
    drug_dose
  )]
  ## The arm is the last clause of the source location, which is where the
  ## extraction records what separates two rows of one table. A clause that
  ## only repeats the posture of the whole review says nothing and is dropped
  ratios[, arm_tag := trimws(sub(".*,", "", source_location))]
  ratios[, arm_tag := fifelse(arm_tag %in% c("supine", "seated", "standing"), "",
                              sub("^(supine|seated|standing) ", "", arm_tag))]
  ratios[, n_tag := paste0("n = ", n)]
  ratios[, row_label := {
    tags <- character(.N)
    for (field in c("dose_tag", "year", "arm_tag", "n_tag")) {
      if (uniqueN(paste(row_label, tags)) == .N) break
      value <- as.character(get(field))
      if (uniqueN(value) > 1L) {
        tags <- fifelse(!nzchar(value), tags,
                        fifelse(nzchar(tags), paste0(tags, ", ", value), value))
      }
    }
    fifelse(nzchar(tags), paste0(row_label, ", ", tags), row_label)
  }, by = .(group_label, row_label)]

  ratios <- ratios[order(group_label, -ratio)]
  ratios[, row_label := factor(row_label, levels = unique(row_label))]

  ## The rows that cross to the right of unity and the two ends of the human
  ## muscarinic range are the ones the text quotes
  ratios[, raises := ratio > 1]
  human_muscarinic <- ratios[intervention == "muscarinic" & species == "human" &
                               center == "mean", ratio]
  ratios[, label_me := raises |
           (intervention == "muscarinic" & species == "human" & center == "mean" &
              ratio %in% range(human_muscarinic))]

  ggplot(ratios, aes(x = ratio, y = row_label)) +
    geom_vline(xintercept = 1, linetype = "dashed", linewidth = 0.4,
               colour = INK[["soft"]]) +
    ## A leader line in the grid ink carries the eye across a wide axis without
    ## adding data weight, which a coloured segment would
    geom_segment(aes(x = 1, xend = ratio, yend = row_label),
                 linewidth = 0.25, colour = INK[["grid"]]) +
    geom_point(aes(colour = raises, shape = center), size = 1.7, stroke = 0.5,
               fill = "white") +
    geom_text(data = ratios[label_me == TRUE], aes(label = fold_label),
              hjust = -0.3, size = 2.2, colour = INK[["soft"]]) +
    scale_x_log10(
      limits = c(3e-4, 14),
      breaks = c(1e-3, 1e-2, 1e-1, 1, 10),
      labels = c("/1000", "/100", "/10", "unchanged", "\u00d710")
    ) +
    scale_colour_manual(
      values = c(`FALSE` = PAL[["primary"]], `TRUE` = PAL[["secondary"]]),
      labels = c(`FALSE` = "Power falls", `TRUE` = "Power rises"), name = NULL
    ) +
    scale_shape_manual(
      values = c(mean = 19, median = 21),
      labels = c(mean = "Mean reported", median = "Median reported"), name = NULL
    ) +
    facet_grid(group_label ~ ., scales = "free_y", space = "free_y", switch = "y") +
    guides(colour = guide_legend(order = 1), shape = guide_legend(order = 2)) +
    labs(x = "Ratio of RR spectral power, after blockade over before") +
    theme_review() +
    theme(axis.text.y = element_text(size = rel(0.78)),
          strip.text.y.left = element_text(angle = 0, hjust = 0),
          ## Side by side the two legends run past the right edge of the page
          ## and the last one is cut, so they stack
          legend.box = "vertical",
          legend.box.just = "left",
          legend.spacing.y = unit(1, "pt"))
}

# Figure 3: effector bandwidth ---------------------------------------------

## Gain of each branch against frequency, with the analysis bands behind it.
## The curves evaluate the canonical filter forms at the corner frequencies
## tabulated in data/sa_node_kinetics.csv, a first order low pass for the vagal
## branch and a second order one for the sympathetic branch. They render
## published parameters and fit nothing, and the ribbon spans the published
## interval of each corner rather than an uncertainty.
plot_kinetics <- function(kinetics) {
  corner <- function(branch_name) {
    value <- kinetics[branch == branch_name & grepl("frequency$", parameter), value][1]
    as.numeric(strsplit(value, "-")[[1]])
  }
  vagal       <- corner("vagal")
  sympathetic <- corner("sympathetic")

  frequency <- 10^seq(log10(0.002), log10(0.5), length.out = 600)
  curves <- rbindlist(list(
    data.table(branch = "Vagal", f = frequency,
               lo = first_order_gain(frequency, min(vagal)),
               hi = first_order_gain(frequency, max(vagal))),
    data.table(branch = "Sympathetic", f = frequency,
               lo = second_order_gain(frequency, min(sympathetic)),
               hi = second_order_gain(frequency, max(sympathetic)))
  ))
  curves[, branch := factor(branch, levels = c("Vagal", "Sympathetic"))]

  bands <- data.table(
    band = c("VLF", "LF", "HF"),
    xmin = c(0.003, 0.04, 0.15),
    xmax = c(0.04, 0.15, 0.40)
  )
  bands[, xmid := sqrt(xmin * xmax)]

  ## The branches are named at the right-hand end, so the panel needs no legend
  ends <- curves[, .SD[which.min(abs(f - 0.3))], by = branch]

  ggplot() +
    geom_rect(data = bands[band == "LF"],
              aes(xmin = xmin, xmax = xmax, ymin = 0, ymax = 1.06),
              fill = INK[["band"]]) +
    geom_text(data = bands, aes(x = xmid, y = 1.03, label = band),
              size = 2.3, colour = INK[["soft"]]) +
    geom_ribbon(data = curves, aes(x = f, ymin = lo, ymax = hi, fill = branch),
                alpha = 0.18) +
    geom_line(data = curves, aes(x = f, y = lo, colour = branch), linewidth = 0.6) +
    geom_line(data = curves, aes(x = f, y = hi, colour = branch), linewidth = 0.6) +
    geom_text(data = ends, aes(x = 0.46, y = hi, label = branch, colour = branch),
              hjust = 0, size = 2.6, fontface = "bold") +
    scale_x_log10(limits = c(0.002, 2.6),
                  breaks = c(0.003, 0.01, 0.04, 0.15, 0.4),
                  labels = c("0.003", "0.01", "0.04", "0.15", "0.4"),
                  expand = expansion(mult = c(0.01, 0))) +
    scale_y_continuous(limits = c(0, 1.08), breaks = c(0, 0.5, 1),
                       labels = c("0", "0.5", "1")) +
    scale_colour_manual(values = c(Vagal = PAL[["primary"]],
                                   Sympathetic = PAL[["secondary"]]), guide = "none") +
    scale_fill_manual(values = c(Vagal = PAL[["primary"]],
                                 Sympathetic = PAL[["secondary"]]), guide = "none") +
    labs(x = "Frequency (Hz)", y = "Gain\n(fraction of\nthe gain at 0 Hz)") +
    theme_review_y() +
    theme(panel.grid.major.x = element_line(colour = INK[["grid"]], linewidth = 0.25))
}

# Figure 4: concurrent validity --------------------------------------------

## Reported correlations, split by what the index was compared against, and
## again with no pooled estimate. Rows that fail the resting criterion are drawn
## hollow instead of dropped, so the weight resting on conditions that are not
## rest stays visible.
plot_correlations <- function(effects) {
  correlations <- copy(effects)
  correlations[, ref_label := fifelse(reference_class == "baroreflex",
                                      "Baroreflex gain", "Direct sympathetic measure")]
  correlations[, row_label := paste0(sub(" et al\\.", "", study), " \u00b7 ", hrv_index)]
  ## One study often correlates the same index against two references, or in
  ## two conditions. Those rows share a name, and drawn on one line one circle
  ## hides the other, so each row that shares a name takes the reference or the
  ## condition that tells it apart, and only when it is needed
  correlations[, n_tag := paste0("n = ", n)]
  correlations[, row_label := {
    tags <- character(.N)
    for (field in c("reference_measure", "posture_condition", "n_tag")) {
      if (uniqueN(paste(row_label, tags)) == .N) break
      value <- as.character(get(field))
      if (uniqueN(value) > 1L) {
        tags <- fifelse(nzchar(tags), paste0(tags, ", ", value), value)
      }
    }
    fifelse(nzchar(tags), paste0(row_label, ", ", tags), row_label)
  }, by = .(ref_label, row_label)]
  correlations[, resting := meets_rest_criterion == "TRUE"]
  correlations <- correlations[order(ref_label, r)]
  correlations[, row_label := factor(row_label, levels = unique(row_label))]

  ggplot(correlations, aes(x = r, y = row_label)) +
    geom_vline(xintercept = 0, linewidth = 0.4, colour = INK[["soft"]]) +
    geom_segment(aes(x = 0, xend = r, yend = row_label), linewidth = 0.3,
                 colour = INK[["grid"]]) +
    geom_point(aes(size = n, fill = resting), shape = 21,
               colour = PAL[["primary"]], stroke = 0.6) +
    scale_x_continuous(limits = c(-1, 1), breaks = seq(-1, 1, 0.5)) +
    scale_size_continuous(range = c(1.4, 4.6), name = "n", breaks = c(10, 33, 98)) +
    scale_fill_manual(values = c(`TRUE` = PAL[["primary"]], `FALSE` = "white"),
                      labels = c(`TRUE` = "Meets the resting criterion",
                                 `FALSE` = "Does not, or unclear"), name = NULL) +
    ## The two fill keys side by side are wider than the panel and the second
    ## label is cut, so they take a line each
    guides(fill = guide_legend(order = 1, nrow = 2,
                               override.aes = list(size = 2.6)),
           size = guide_legend(order = 2)) +
    facet_grid(ref_label ~ ., scales = "free_y", space = "free_y", switch = "y") +
    labs(x = "Reported correlation coefficient") +
    theme_review() +
    theme(axis.text.y = element_text(size = rel(0.82)),
          strip.text.y.left = element_text(angle = 0, hjust = 0),
          ## Two legends side by side run off the panel, so they stack
          legend.box = "vertical",
          legend.box.just = "left",
          legend.spacing.y = unit(1, "pt"))
}

# Figure 5: how current the practice is -------------------------------------

## Annual counts of the two search terms that bear on whether the criticised
## practice is in retreat: the discredited label falls and the inference does
## not. Each series is drawn only across the years it was counted for.
plot_prevalence <- function(counts) {
  inference <- counts[query %like% "sympathetic activity" & query %like% "heart rate variability",
                      .(year, annual_count, series = "HRV with sympathetic activity")]
  label <- counts[query %like% "sympathovagal balance",
                  .(year, annual_count, series = "Sympathovagal balance")]

  series <- rbindlist(list(inference, label))
  series[, series := factor(series, levels = c("HRV with sympathetic activity",
                                               "Sympathovagal balance"))]
  ends <- series[, .SD[which.max(year)], by = series]

  ggplot(series, aes(year, annual_count, colour = series)) +
    geom_line(linewidth = 0.6) +
    geom_point(size = 1.8) +
    geom_text(data = ends, aes(label = annual_count), vjust = -1.2, size = 2.4,
              show.legend = FALSE) +
    scale_colour_manual(values = unname(PAL), name = NULL) +
    scale_x_continuous(breaks = sort(unique(series$year))) +
    scale_y_continuous(limits = c(0, 108), breaks = c(0, 25, 50, 75, 100)) +
    labs(x = NULL, y = "Records per year") +
    theme_review_y()
}
