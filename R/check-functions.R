#!/usr/bin/env Rscript
# Self-check of the functions on simulated data ---------------------------
#
# Every case here has an answer known in advance, from the algebra or from the
# generative model, so the check is of the code and not of the studies. It
# reads no extraction table, so a reader without the data can still run it.
# Exits with a non-zero status on the first failure.

source(here::here("R", "_functions.R"))

# Dispersion --------------------------------------------------------------

## An SEM becomes an SD exactly; anything that is not a dispersion around a
## mean becomes NA, which is what keeps a median out of every variance
stopifnot(
  harmonise_dispersion(2, 25, "SEM") == 10,
  harmonise_dispersion(7, 25, "SD") == 7,
  is.na(harmonise_dispersion(7, 25, "SE_median")),
  is.na(harmonise_dispersion(7, 25, "IQR")),
  is.na(harmonise_dispersion(7, 25, "undeclared"))
)

# Log response ratio ------------------------------------------------------

## A tenfold fall is the logarithm of a tenth, and the ratio recovers it
stopifnot(
  all.equal(ln_rr(1000, 100), log(0.1)),
  all.equal(exp(ln_rr(1000, 100)), 0.1)
)

## On the log scale the figures are already logarithms, so lnRR is their
## difference. Taking the ratio of the published means instead would be wrong,
## which is the mistake this branch exists to prevent.
stopifnot(
  all.equal(ln_rr(log(1000), log(100), scale = "log"), log(0.1)),
  !isTRUE(all.equal(ln_rr(log(1000), log(100)), log(0.1)))
)

## An unknown scale is an error and not a silently wrong number
stopifnot(inherits(try(ln_rr(1, 1, scale = "ms2"), silent = TRUE), "try-error"))

# Variance of the log response ratio --------------------------------------

## With no correlation assumed, the paired formula reduces to the sum of the
## two squared coefficients of variation, the independent-groups case
stopifnot(all.equal(
  var_ln_rr(mean_pre = 100, sd_pre = 20, mean_post = 50, sd_post = 10, n = 25, rho = 0),
  cv2_of_mean(100, 20, 25) + cv2_of_mean(50, 10, 25)
))

## Assuming a positive correlation can only lower it: that is the point of
## reporting both bounds instead of hiding one inside a default
stopifnot(
  var_ln_rr(100, 20, 50, 10, 25, rho = 0.5) <
    var_ln_rr(100, 20, 50, 10, 25, rho = 0)
)

## On the log scale the variance is exact and does not involve the means
stopifnot(all.equal(
  var_ln_rr(mean_pre = 6.5, sd_pre = 1, mean_post = 1.1, sd_post = 2, n = 10,
            rho = 0, scale = "log"),
  (1^2 + 2^2) / 10
))

## The delta method is flagged exactly where it fails: a dispersion of zero, a
## missing dispersion, and a mean whose own standard error is too large a
## fraction of it for the first order expansion to hold
stopifnot(
  flag_delta_unreliable(mean_post = 1, sd_post = 0, n = 10),
  flag_delta_unreliable(mean_post = 1, sd_post = NA_real_, n = 10),
  flag_delta_unreliable(mean_post = 1, sd_post = 1, n = 6),
  !flag_delta_unreliable(mean_post = 500, sd_post = 50, n = 30)
)

## What the guard measures is that fraction and not the size of the mean, so a
## mean near zero whose dispersion is small in proportion is not flagged
stopifnot(!flag_delta_unreliable(mean_post = 0.9, sd_post = 0.5, n = 7))

## The second order correction is the bias term and nothing else
stopifnot(all.equal(
  ln_rr_corrected(100, 20, 50, 10, 25) - ln_rr(100, 50),
  0.5 * (cv2_of_mean(50, 10, 25) - cv2_of_mean(100, 20, 25))
))

# The blockade table ------------------------------------------------------

## Three rows with a known answer: a tenfold fall reported as a mean with an
## SD, the same fall published on the log scale, and a median that carries a
## standard error of the median
simulated_blockade <- data.table(
  author     = c("Mean study", "Log study", "Median study"),
  n          = c(10L, 10L, 10L),
  scale      = c("identity", "log", "identity"),
  center     = c("mean", "mean", "median"),
  mean_pre   = c(1000, log(1000), 1000),
  disp_pre   = c(100, 0.5, 100),
  mean_post  = c(100, log(100), 100),
  ## The first row's dispersion shrinks less than its mean, so the second order
  ## correction has something to correct; with proportional dispersion it is
  ## exactly zero and the check below would pass for the wrong reason
  disp_post  = c(30, 0.5, 10),
  disp_type  = c("SD", "SD", "SE_median")
)
simulated_blockade[, sd_pre := harmonise_dispersion(disp_pre, n, disp_type)]
simulated_blockade[, sd_post := harmonise_dispersion(disp_post, n, disp_type)]

effects <- compute_blockade_effects(simulated_blockade)

## All three describe the same tenfold fall, and the two scales agree
stopifnot(
  all.equal(effects$ratio, rep(0.1, 3)),
  all.equal(effects$pct_change, rep(-90, 3)),
  effects$fold_label == c("/10", "/10", "/10")
)

## The correction leaves the log row alone, because lnRR is already exact there
stopifnot(
  all.equal(effects[scale == "log", lnrr_corrected], effects[scale == "log", lnrr]),
  effects[author == "Mean study", lnrr_corrected] != effects[author == "Mean study", lnrr]
)

## The median row is flagged and has no variance, whatever its ratio
stopifnot(
  effects[center == "median", delta_unreliable],
  is.na(effects[center == "median", var_lnrr_rho0]),
  !effects[author == "Mean study", delta_unreliable]
)

## A rise prints as a multiplier rather than a divisor
stopifnot(format_fold(1.77) == "x1.77", format_fold(0.4) == "/2")

# Independent studies -----------------------------------------------------

## Rows are not studies: four rows from two studies count as two, and the
## threshold of five is not met by repeating the same author
counted <- count_independent_studies(data.table(
  stratum      = "pharmacological",
  center       = "mean",
  intervention = "muscarinic",
  species      = "human",
  author       = c("A", "A", "B", "B")
))
stopifnot(counted$n_rows == 4, counted$n_studies == 2)

# Correlations ------------------------------------------------------------

## Fisher z of zero is zero, its variance is 1/(n-3), and the p value that r
## and n imply reproduces a published one
correlation_effects <- compute_correlation_effects(data.table(
  study      = c("With r", "Without r"),
  r_reported = c(TRUE, FALSE),
  r          = c(0, NA_real_),
  n          = c(28L, 28L)
))
stopifnot(
  nrow(correlation_effects) == 1,
  correlation_effects$z == 0,
  all.equal(correlation_effects$var_z, 1 / 25),
  all.equal(round(p_of_correlation(0.711, 11), 3), 0.014)
)

# Sinoatrial node ---------------------------------------------------------

## Both filter forms are one at zero frequency and fall to 1/sqrt(2) at their
## corner, which is what makes the corner the corner
stopifnot(
  all.equal(first_order_gain(0, 0.12), 1),
  all.equal(first_order_gain(0.12, 0.12), 1 / sqrt(2)),
  all.equal(second_order_gain(0, 0.015), 1),
  all.equal(second_order_gain(0.015, 0.015, damping = 1 / sqrt(2)), 1 / sqrt(2))
)

## The separation the argument rests on: across the LF band the vagal branch
## transmits most of its gain while the sympathetic branch has lost almost all
stopifnot(
  first_order_gain(0.1, 0.12) > 0.5,
  second_order_gain(0.1, 0.02) < 0.05
)

## The inconsistency declared in the manuscript: a corner in the published
## interval cannot retain 80 per cent of the gain at 0.5 Hz
stopifnot(all(first_order_gain(0.5, c(0.12, 0.15)) < 0.3))

# The generative model ----------------------------------------------------

## A long simulation recovers the level and the stationary dispersion it was
## given, so the discretisation is right and the series is on the scale the
## figure claims
simulated_rr <- simulate_rr(mu = 900, sigma = 55, minutes = 400)
stopifnot(
  abs(mean(simulated_rr) - 900) < 5,
  abs(sd(simulated_rr) - 55) < 3
)

## The claim of the opening figure, in one line: lowering the level without
## touching the diffusion leaves every variability index where it was, and
## moves only the mean
baseline    <- rr_statistics(simulate_rr(mu = 900, sigma = 55))
sympathetic <- rr_statistics(simulate_rr(mu = 800, sigma = 55))
vagal       <- rr_statistics(simulate_rr(mu = 800, sigma = 24))

change <- function(after) 100 * (after$value - baseline$value) / baseline$value

stopifnot(
  ## The mean falls by the same amount under both manipulations, to the whole
  ## percentage the figure prints: in a finite series the sample mean is not
  ## exactly the level it was given
  round(change(sympathetic)[1]) == round(change(vagal)[1]),
  ## No variability index moves when only the level does
  all(abs(change(sympathetic)[-1]) < 1e-6),
  ## All of them move when the diffusion does
  all(change(vagal)[-1] < -40)
)

cat("Functions: every check passed.\n")
