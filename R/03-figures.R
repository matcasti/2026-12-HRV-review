# 03-figures.R -- figure builders. Each returns a ggplot (or patchwork) object;
# saving is the caller's job, so the same builder works in a Quarto chunk and in
# a script. The palette, the inks and the themes live in 00-setup.R, because the
# supplement uses them without loading this file.

# ---- figure 1: what the argument claims --------------------------------------

#' Simulate the generative model of the formal section.
#'
#' dX = theta * (mu - X) dt + sigma dW, sampled at `hz`. The sympathetic input
#' enters mu alone; the vagal input enters mu and sigma together. That asymmetry
#' is the proposition under test, so the simulation encodes it and the figure
#' shows what each statistic reports when each input moves.
#'
#' This yields an ILLUSTRATION of the model, never measured data, and every
#' caller has to say so in the caption.
simulate_rr <- function(mu, sigma, theta = 0.35, minutes = 5, hz = 4, seed = 7) {
  set.seed(seed)
  n  <- minutes * 60 * hz
  dt <- 1 / hz
  # Exact discretisation of the Ornstein-Uhlenbeck process, so the stationary
  # variance does not depend on the step size.
  a <- exp(-theta * dt)
  s <- sigma * sqrt(1 - a^2)
  e <- rnorm(n - 1, 0, s)
  x <- numeric(n)
  x[1] <- mu
  for (i in 2:n) x[i] <- mu + a * (x[i - 1] - mu) + e[i - 1]
  x
}

#' Band-integrated spectral power of an evenly sampled series.
band_power <- function(x, hz = 4, from, to) {
  sp <- stats::spec.pgram(stats::ts(x, frequency = hz), taper = 0.1,
                          detrend = TRUE, fast = FALSE, plot = FALSE)
  keep <- sp$freq >= from & sp$freq < to
  if (!any(keep)) return(NA_real_)
  sum(sp$spec[keep]) * (sp$freq[2] - sp$freq[1]) * 2
}

#' The statistics of one simulated condition, on the scales the field uses.
rr_statistics <- function(x, hz = 4) {
  data.table::data.table(
    statistic = c("Mean RR", "SDNN", "RMSSD", "LF power", "HF power"),
    value = c(mean(x), stats::sd(x), sqrt(mean(diff(x)^2)),
              band_power(x, hz, 0.04, 0.15), band_power(x, hz, 0.15, 0.40))
  )
}

#' Panels A and B of the opening figure.
#'
#' A: simulated RR series, one per condition. B: what each statistic reports, as
#' percentage change from baseline. The figure exists for the row of near-zero
#' bars, because under a change in the sympathetic input alone every variability
#' index is blind and only the mean moves.
plot_argument <- function() {
  conditions <- list(
    list(key = "Baseline",                mu = 900, sigma = 55),
    list(key = "Sympathetic activation",  mu = 800, sigma = 55),
    list(key = "Vagal withdrawal",        mu = 800, sigma = 24)
  )
  levs <- vapply(conditions, `[[`, character(1), "key")

  series <- data.table::rbindlist(lapply(conditions, function(cd) {
    x <- simulate_rr(cd$mu, cd$sigma)
    data.table::data.table(condition = cd$key, t = seq_along(x) / 4, rr = x)
  }))
  series[, condition := factor(condition, levels = levs)]

  stats_dt <- data.table::rbindlist(lapply(conditions, function(cd) {
    st <- rr_statistics(simulate_rr(cd$mu, cd$sigma))
    st[, condition := cd$key][]
  }))
  base <- stats_dt[condition == "Baseline", .(statistic, baseline = value)]
  stats_dt <- merge(stats_dt, base, by = "statistic")
  stats_dt[, pct := 100 * (value - baseline) / baseline]
  stats_dt <- stats_dt[condition != "Baseline"]
  stats_dt[, condition := factor(condition, levels = levs[-1])]
  stats_dt[, statistic := factor(
    statistic, levels = c("Mean RR", "SDNN", "RMSSD", "LF power", "HF power"))]
  stats_dt[, is_level := statistic == "Mean RR"]

  # Only the first two minutes are drawn: the whole five would compress the
  # beat-to-beat texture that panel A exists to show.
  pa <- ggplot(series[t <= 120], aes(t, rr)) +
    geom_line(linewidth = 0.28, colour = PAL[["primary"]]) +
    facet_wrap(~condition, ncol = 1, strip.position = "top") +
    scale_x_continuous(expand = expansion(mult = c(0.01, 0.01))) +
    scale_y_continuous(limits = c(640, 1160), breaks = c(700, 900, 1100)) +
    labs(x = "Time (s)", y = "RR interval (ms)", tag = "A") +
    theme_review_y()

  pb <- ggplot(stats_dt, aes(pct, statistic)) +
    geom_vline(xintercept = 0, linewidth = 0.4, colour = INK[["soft"]]) +
    geom_segment(aes(x = 0, xend = pct, yend = statistic, colour = is_level),
                 linewidth = 2.2, lineend = "butt") +
    geom_text(aes(label = sprintf("%+.0f%%", pct),
                  hjust = ifelse(pct < 0, 1.18, -0.18)),
              size = 2.4, colour = INK[["soft"]]) +
    facet_wrap(~condition, ncol = 1) +
    scale_colour_manual(values = c(`TRUE`  = PAL[["secondary"]],
                                   `FALSE` = PAL[["primary"]]), guide = "none") +
    scale_x_continuous(limits = c(-112, 26), breaks = c(-100, -50, 0),
                       labels = function(x) paste0(x, "%")) +
    scale_y_discrete(limits = rev) +
    labs(x = "Change from baseline", tag = "B") +
    theme_review() +
    theme(axis.text.y = element_text(colour = INK[["strong"]]))

  patchwork::wrap_plots(pa, pb, widths = c(1, 1.15))
}

# ---- figure 2: autonomic blockade --------------------------------------------

BLOCKADE_GROUP_LABELS <- c(
  muscarinic            = "Muscarinic blockade",
  ganglionic            = "Ganglionic blockade",
  double                = "Double blockade",
  beta                  = "Beta adrenergic blockade",
  alpha                 = "Alpha adrenergic blockade",
  central_sympatholytic = "Central sympatholysis",
  placebo               = "Placebo and repeatability"
)

#' Dot plot of post over pre ratios on a log axis, grouped by intervention.
#'
#' Carries no pooled estimate and no confidence intervals by design: with four
#' independent muscarinic studies reporting means, and post-blockade means
#' approaching zero, neither is defensible.
#'
#' Labels are selective. Every row's value is on the axis, and the printed fold
#' is kept for the rows the argument turns on, which are those that cross to the
#' right of unity and the two ends of the human muscarinic range the text
#' quotes.
plot_blockade_ratios <- function(effects) {
  dt <- effects[stratum == "pharmacological" & outcome == "spectral_power"]
  dt[, group_label := factor(BLOCKADE_GROUP_LABELS[intervention],
                             levels = BLOCKADE_GROUP_LABELS)]
  dt[, row_label := paste0(
    sub(" et al\\.", "", author), " \u00b7 ", band,
    data.table::fifelse(center == "median", " (median)", ""),
    data.table::fifelse(species == "human", "", paste0(" (", species, ")")))]

  # Several studies contribute more than one arm to the same intervention: two
  # atropine doses, two tolterodine doses. Those share an author, a band and a
  # centre, so without the dose they would collapse onto one row and two
  # distinct comparisons would be drawn on top of each other. The dose is
  # appended only where it is needed to tell two rows apart.
  dose_pattern <- "[0-9.]+ ?(mg|ug|\u00b5g)(/kg)?"
  hit <- regexpr(dose_pattern, dt$drug_dose)
  dt[, dose_tag := data.table::fifelse(hit > 0,
                                       substring(drug_dose, hit, hit + attr(hit, "match.length") - 1L),
                                       drug_dose)]
  dt[, needs_dose := .N > 1, by = .(group_label, row_label)]
  dt[needs_dose == TRUE, row_label := paste0(row_label, ", ", dose_tag)]

  dt <- dt[order(group_label, -ratio)]
  dt[, row_label := factor(row_label, levels = unique(row_label))]

  dt[, raises := ratio > 1]
  human_musc <- dt[intervention == "muscarinic" & species == "human" &
                     center == "mean", ratio]
  dt[, label_me := raises |
       (intervention == "muscarinic" & species == "human" & center == "mean" &
          (ratio == min(human_musc) | ratio == max(human_musc)))]

  ggplot(dt, aes(x = ratio, y = row_label)) +
    geom_vline(xintercept = 1, linetype = "dashed", linewidth = 0.4,
               colour = INK[["soft"]]) +
    # A leader line in the grid ink, not a series colour: it carries the eye
    # from the row label to the dot across a wide axis and adds no data weight.
    geom_segment(aes(x = 1, xend = ratio, yend = row_label),
                 linewidth = 0.25, colour = INK[["grid"]]) +
    geom_point(aes(colour = raises, shape = center), size = 1.7, stroke = 0.5,
               fill = "white") +
    geom_text(data = dt[label_me == TRUE], aes(label = fold_label),
              hjust = -0.3, size = 2.2, colour = INK[["soft"]]) +
    scale_x_log10(
      limits = c(3e-4, 14),
      breaks = c(1e-3, 1e-2, 1e-1, 1, 10),
      labels = c("/1000", "/100", "/10", "unchanged", "\u00d710")
    ) +
    scale_colour_manual(
      values = c(`FALSE` = PAL[["primary"]], `TRUE` = PAL[["secondary"]]),
      labels = c(`FALSE` = "Power falls", `TRUE` = "Power rises"), name = NULL) +
    scale_shape_manual(
      values = c(mean = 19, median = 21),
      labels = c(mean = "Mean reported", median = "Median reported"),
      name = NULL) +
    facet_grid(group_label ~ ., scales = "free_y", space = "free_y",
               switch = "y") +
    guides(colour = guide_legend(order = 1), shape = guide_legend(order = 2)) +
    labs(x = "Ratio of RR spectral power, after blockade over before") +
    theme_review() +
    theme(axis.text.y = element_text(size = rel(0.78)),
          strip.text.y.left = element_text(angle = 0, hjust = 0))
}

# ---- figure 3: effector bandwidth --------------------------------------------

#' Gain of the two branches against frequency, with the analysis bands behind it.
#'
#' The curves are the canonical filter forms of the transfer-function literature
#' evaluated at the corner frequencies tabulated in `sa_node_kinetics.csv`: a
#' first order low pass for the vagal branch, a second order low pass for the
#' sympathetic one. They render published parameters rather than fitting data,
#' and the caption has to say so. The shaded ribbon spans the published interval
#' of each corner frequency and is not an uncertainty band.
plot_kinetics <- function(f_sym = c(0.01, 0.02), f_vagal = c(0.12, 0.15),
                          zeta = 0.7) {
  freq <- 10^seq(log10(0.002), log10(0.5), length.out = 600)

  first_order  <- function(f, fc) 1 / sqrt(1 + (f / fc)^2)
  second_order <- function(f, fc, zeta) {
    r <- f / fc
    1 / sqrt((1 - r^2)^2 + (2 * zeta * r)^2)
  }

  curves <- data.table::rbindlist(list(
    data.table::data.table(branch = "Vagal", f = freq,
                           lo = first_order(freq, min(f_vagal)),
                           hi = first_order(freq, max(f_vagal))),
    data.table::data.table(branch = "Sympathetic", f = freq,
                           lo = second_order(freq, min(f_sym), zeta),
                           hi = second_order(freq, max(f_sym), zeta))
  ))
  curves[, branch := factor(branch, levels = c("Vagal", "Sympathetic"))]

  bands <- data.table::data.table(
    band = c("VLF", "LF", "HF"),
    xmin = c(0.003, 0.04, 0.15),
    xmax = c(0.04, 0.15, 0.40))
  bands[, xmid := sqrt(xmin * xmax)]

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
    scale_x_log10(
      limits = c(0.002, 2.6),
      breaks = c(0.003, 0.01, 0.04, 0.15, 0.4),
      labels = c("0.003", "0.01", "0.04", "0.15", "0.4"),
      expand = expansion(mult = c(0.01, 0))) +
    scale_y_continuous(limits = c(0, 1.08), breaks = c(0, 0.5, 1),
                       labels = c("0", "0.5", "1")) +
    scale_colour_manual(values = c(Vagal = PAL[["primary"]],
                                   Sympathetic = PAL[["secondary"]]),
                        guide = "none") +
    scale_fill_manual(values = c(Vagal = PAL[["primary"]],
                                 Sympathetic = PAL[["secondary"]]),
                      guide = "none") +
    labs(x = "Frequency (Hz)", y = "Gain (fraction of DC)") +
    theme_review_y() +
    theme(panel.grid.major.x = element_line(colour = INK[["grid"]],
                                            linewidth = 0.25))
}

# ---- figure 4: concurrent validity -------------------------------------------

#' Dot plot of reported correlations, split by what the index was compared
#' against. Also without a pooled estimate. Rows that fail the resting criterion
#' are drawn hollow rather than dropped, so a reader can see how much of the
#' evidence rests on conditions that are not rest.
plot_correlations <- function(effects) {
  dt <- data.table::copy(effects)
  dt[, ref_label := data.table::fifelse(
    reference_class == "baroreflex", "Baroreflex gain",
    "Direct sympathetic measure")]
  dt[, row_label := paste0(sub(" et al\\.", "", study), " \u00b7 ", hrv_index)]
  dt[, resting := as.character(meets_rest_criterion) == "TRUE"]
  dt <- dt[order(ref_label, r)]
  dt[, row_label := factor(row_label, levels = unique(row_label))]

  ggplot(dt, aes(x = r, y = row_label)) +
    geom_vline(xintercept = 0, linewidth = 0.4, colour = INK[["soft"]]) +
    geom_segment(aes(x = 0, xend = r, yend = row_label), linewidth = 0.3,
                 colour = INK[["grid"]]) +
    geom_point(aes(size = n, fill = resting), shape = 21,
               colour = PAL[["primary"]], stroke = 0.6) +
    scale_x_continuous(limits = c(-1, 1), breaks = seq(-1, 1, 0.5)) +
    scale_size_continuous(range = c(1.4, 4.6), name = "n",
                          breaks = c(10, 33, 98)) +
    scale_fill_manual(values = c(`TRUE` = PAL[["primary"]], `FALSE` = "white"),
                      labels = c(`TRUE` = "Meets the resting criterion",
                                 `FALSE` = "Does not, or unclear"),
                      name = NULL) +
    guides(fill = guide_legend(order = 1, override.aes = list(size = 2.6)),
           size = guide_legend(order = 2)) +
    facet_grid(ref_label ~ ., scales = "free_y", space = "free_y", switch = "y") +
    labs(x = "Reported correlation coefficient") +
    theme_review() +
    theme(axis.text.y = element_text(size = rel(0.82)),
          strip.text.y.left = element_text(angle = 0, hjust = 0),
          # Two legends on one row run off the panel, so they stack.
          legend.box = "vertical",
          legend.box.just = "left",
          legend.spacing.y = unit(1, "pt"))
}

# ---- figure 5: how current the practice is -----------------------------------

#' Annual counts of the two search terms that bear on whether the criticised
#' practice is in retreat. The discredited label falls; the inference does not.
#' The two series were counted over different windows, which the caption states,
#' so each is drawn only across the years it was counted for.
plot_prevalence <- function(counts) {
  simp <- counts[query %like% "sympathetic activity" &
                   query %like% "heart rate variability",
                 .(year, annual_count, series = "HRV with sympathetic activity")]
  svb  <- counts[query %like% "sympathovagal balance",
                 .(year, annual_count, series = "Sympathovagal balance")]
  dt <- data.table::rbindlist(list(simp, svb))
  dt[, series := factor(series, levels = c("HRV with sympathetic activity",
                                           "Sympathovagal balance"))]
  ends <- dt[, .SD[which.max(year)], by = series]

  ggplot(dt, aes(year, annual_count, colour = series)) +
    geom_line(linewidth = 0.6) +
    geom_point(size = 1.8) +
    geom_text(data = ends, aes(label = annual_count), vjust = -1.2, size = 2.4,
              show.legend = FALSE) +
    scale_colour_manual(values = c(PAL[["primary"]], PAL[["secondary"]]),
                        name = NULL) +
    scale_x_continuous(breaks = sort(unique(dt$year))) +
    scale_y_continuous(limits = c(0, 108), breaks = c(0, 25, 50, 75, 100)) +
    labs(x = NULL, y = "Records per year") +
    theme_review_y()
}
