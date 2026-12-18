# 02-effect-sizes.R -- effect sizes for both quantitative strands.
#
# Design note. Every study here is a WITHIN-SUBJECT pre/post design, and none
# reports the pre-post correlation. The independent-groups variance formula for
# a log response ratio is therefore wrong for these data: it ignores the
# covariance term. We expose rho as an argument and report a sensitivity band
# instead of hiding the assumption inside a default.

#' Log response ratio, lnRR = log(mean_post / mean_pre).
#' Exact by definition; no approximation enters here.
ln_rr <- function(mean_pre, mean_post) log(mean_post / mean_pre)

#' Log response ratio for a study reported on either scale.
#'
#' A study that publishes the mean of log-transformed values (Cacioppo et al.
#' 1994 reports ln variance) already gives lnRR as a difference of means:
#' mean(log x_post) - mean(log x_pre) IS the mean paired log ratio, exactly.
#' Back-transforming the means to raw variance first would be both unnecessary
#' and wrong, because exp() of a mean of logs is a geometric mean.
#' scale is "identity" or "log"; anything else is an error rather than a
#' silently wrong number.
ln_rr_scaled <- function(mean_pre, mean_post, scale) {
  if (!all(scale %in% c("identity", "log"))) {
    stop("scale must be \"identity\" or \"log\": got ",
         paste(unique(setdiff(scale, c("identity", "log"))), collapse = ", "))
  }
  data.table::fifelse(scale == "log",
                      mean_post - mean_pre,
                      ln_rr(mean_pre, mean_post))
}

#' Variance of lnRR for a PAIRED design reported on the log scale.
#' Here lnRR is a difference of two means of logs, so its variance is exact:
#' (sd_pre^2 + sd_post^2 - 2 * rho * sd_pre * sd_post) / n. No delta method,
#' and no dependence on how close a mean sits to zero.
var_ln_rr_log_scale <- function(sd_pre, sd_post, n, rho = 0) {
  (sd_pre^2 + sd_post^2 - 2 * rho * sd_pre * sd_post) / n
}

#' Second-order bias correction for lnRR (Lajeunesse 2015).
#' The first-order estimator is biased when the coefficient of variation of a
#' mean is not small, which is exactly the regime of post-blockade spectral
#' power. Returns lnRR already corrected.
ln_rr_corrected <- function(mean_pre, sd_pre, mean_post, sd_post, n) {
  cv2_post <- cv2_of_mean(mean_post, sd_post, n)
  cv2_pre  <- cv2_of_mean(mean_pre,  sd_pre,  n)
  ln_rr(mean_pre, mean_post) + 0.5 * (cv2_post - cv2_pre)
}

#' Delta-method variance of lnRR for a PAIRED design.
#' Var(lnRR) = (CV2_pre + CV2_post - 2 * rho * sd_pre * sd_post /
#'              (n * mean_pre * mean_post))
#' rho = 0 reduces to the independent-groups formula and is the conservative
#' upper bound used when the pre-post correlation is unreported.
var_ln_rr_paired <- function(mean_pre, sd_pre, mean_post, sd_post, n, rho = 0,
                             scale = "identity") {
  data.table::fifelse(
    scale == "log",
    var_ln_rr_log_scale(sd_pre, sd_post, n, rho),
    cv2_of_mean(mean_pre, sd_pre, n) +
      cv2_of_mean(mean_post, sd_post, n) -
      2 * rho * sd_pre * sd_post / (n * mean_pre * mean_post)
  )
}

#' Flag rows where the delta method should not be trusted.
#' Two failure modes: a zero reported dispersion (variance undefined), and a
#' post-blockade mean so close to zero that the first-order expansion breaks.
#' The 0.3 threshold on sd/(mean * sqrt(n)) is the conventional guard.
flag_delta_unreliable <- function(mean_post, sd_post, n, threshold = 0.3) {
  is.na(sd_post) | sd_post == 0 | (sd_post / (mean_post * sqrt(n))) > threshold
}

#' Build the blockade effect-size table.
#' One row per comparison, with lnRR, its paired variance at two assumed rho,
#' and the reliability flag. Nothing is dropped: flags are columns, not filters.
compute_blockade_effects <- function(dt, rho_values = c(0, 0.5)) {
  out <- data.table::copy(dt)
  if (is.null(out$scale)) out[, scale := "identity"]
  if (is.null(out$center)) out[, center := "mean"]
  out[, lnrr := ln_rr_scaled(mean_pre, mean_post, scale)]
  out[, ratio := exp(lnrr)]
  # The second-order correction is a property of the delta method on the raw
  # scale; on the log scale lnRR is already exact, so it is left equal to lnrr.
  out[, lnrr_corrected := data.table::fifelse(
    scale == "log", lnrr,
    ln_rr_corrected(mean_pre, sd_pre, mean_post, sd_post, n))]
  for (rho in rho_values) {
    col <- paste0("var_lnrr_rho", sub("\\.", "", as.character(rho)))
    out[, (col) := var_ln_rr_paired(mean_pre, sd_pre, mean_post, sd_post, n, rho, scale)]
  }
  # The delta method is not used on the log scale, so it cannot be unreliable
  # there. Where the reported centre is a median, the whole delta-method
  # apparatus is inapplicable: lnrr is then a ratio of medians, kept as a
  # description, and every variance is already NA because the dispersion is a
  # standard error of the median and does not harmonise to an SD.
  out[, delta_unreliable := data.table::fifelse(
    center != "mean", TRUE,
    scale != "log" & flag_delta_unreliable(mean_post, sd_post, n))]
  out[, pct_change := 100 * (ratio - 1)]
  out[, fold_label := format_fold(ratio)]
  out[]
}

#' Count independent studies per subgroup. This is the number that decides
#' whether a random-effects model is defensible, not the number of rows.
count_independent_studies <- function(dt, by = c("intervention")) {
  dt[, .(n_rows = .N, n_studies = data.table::uniqueN(author)), by = by]
}

#' Fisher z transform and its exact sampling variance.
fisher_z     <- function(r) atanh(r)
var_fisher_z <- function(n) 1 / (n - 3)

#' Build the correlation effect-size table, keeping only rows with a reported
#' coefficient and a usable n. Rows without r stay in the source table and are
#' reported narratively; they are never imputed.
compute_correlation_effects <- function(dt) {
  out <- dt[r_reported == TRUE & !is.na(r) & !is.na(n)]
  out[, z := fisher_z(r)]
  out[, var_z := var_fisher_z(n)]
  out[]
}
