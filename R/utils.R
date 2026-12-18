# utils.R -- small, pure helpers. Each does one thing and returns a value.

#' Convert a standard error of the mean to a standard deviation.
#' Exact, not an approximation: sd = sem * sqrt(n).
sem_to_sd <- function(sem, n) sem * sqrt(n)

#' Harmonise a dispersion column to standard deviations.
#' disp_type is one of "SD", "SEM", "SE_median", "IQR", "undeclared". Anything that is
#' not an SD or an SEM of a mean returns NA so that
#' the row is excluded from any variance computation rather than silently wrong.
harmonise_dispersion <- function(disp, n, disp_type) {
  data.table::fifelse(
    disp_type == "SD", disp,
    data.table::fifelse(disp_type == "SEM", sem_to_sd(disp, n), NA_real_)
  )
}

#' Format a ratio the way a reader of a log axis reads it.
#' Ratios at or above 0.5 print as a multiplier, below that as a divisor.
format_fold <- function(ratio) {
  data.table::fifelse(
    ratio >= 0.5,
    paste0("x", formatC(ratio, format = "f", digits = 2)),
    paste0("/", formatC(1 / ratio, format = "f", digits = 0))
  )
}

#' Squared coefficient of variation of a mean, CV^2 = sd^2 / (n * mean^2).
#' This is the quantity that drives the delta-method variance of a log ratio,
#' and the quantity that explodes when a post-blockade mean approaches zero.
cv2_of_mean <- function(mean_value, sd_value, n) sd_value^2 / (n * mean_value^2)
