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
var_ln_rr_paired <- function(mean_pre, sd_pre, mean_post, sd_post, n, rho = 0) {
  cv2_of_mean(mean_pre, sd_pre, n) +
    cv2_of_mean(mean_post, sd_post, n) -
    2 * rho * sd_pre * sd_post / (n * mean_pre * mean_post)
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
  out[, ratio := mean_post / mean_pre]
  out[, lnrr := ln_rr(mean_pre, mean_post)]
  out[, lnrr_corrected := ln_rr_corrected(mean_pre, sd_pre, mean_post, sd_post, n)]
  for (rho in rho_values) {
    col <- paste0("var_lnrr_rho", sub("\\.", "", as.character(rho)))
    out[, (col) := var_ln_rr_paired(mean_pre, sd_pre, mean_post, sd_post, n, rho)]
  }
  out[, delta_unreliable := flag_delta_unreliable(mean_post, sd_post, n)]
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
