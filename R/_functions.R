# Shared functions --------------------------------------------------------

## Packages used by every script and by the two documents
suppressPackageStartupMessages(library(data.table))
library(ggplot2)

## Author names carry accents, which a C locale would print as <U+00F3>
if (!isTRUE(l10n_info()[["UTF-8"]])) {
  for (locale in c("C.UTF-8", "en_US.UTF-8", "es_CL.UTF-8")) {
    if (suppressWarnings(Sys.setlocale("LC_CTYPE", locale)) != "") break
  }
}

# Loading -----------------------------------------------------------------

## `here` finds the root, because Quarto runs from manuscript/ and make does not
read_data   <- function(name) fread(here::here("data", paste0(name, ".csv")))
read_output <- function(name) fread(here::here("output", paste0(name, ".csv")))

## Blockade table with its dispersion expressed as SD where that is possible
load_blockade <- function() {
  blockade <- read_data("blockade_extraction")
  blockade[, sd_pre := harmonise_dispersion(disp_pre, n, disp_type)]
  blockade[, sd_post := harmonise_dispersion(disp_post, n, disp_type)]
  blockade[]
}

## Key, year, DOI, marker and note of every reference, one row each
read_bibliography <- function() {
  lines <- readLines(
    here::here("manuscript", "misc", "ref.bib"),
    encoding = "UTF-8",
    warn = FALSE
  )
  start   <- grepl("^@", lines)
  entries <- split(lines[cumsum(start) > 0], cumsum(start)[cumsum(start) > 0])

  ## Value of one field, or NA when the entry does not have it
  field <- function(entry, name) {
    pattern <- paste0("^\\s*", name, "\\s*=\\s*\\{(.*)\\},?\\s*$")
    hit <- grep(pattern, entry, value = TRUE)
    if (length(hit)) sub(pattern, "\\1", hit[1]) else NA_character_
  }

  rbindlist(lapply(entries, function(entry) {
    note <- field(entry, "note")

    ## `key` is a reserved argument of data.table(), so the columns are named
    ## after they are built
    setnames(
      data.table(
        sub("^@\\w+\\{([^,]+),.*$", "\\1", entry[1]),
        field(entry, "year"),
        gsub("[{}]", "", field(entry, "author")),
        gsub("[{}]", "", field(entry, "title")),
        field(entry, "doi"),
        if (grepl("^\\[(TC|R|S)\\]", note)) sub("^\\[(\\w+)\\].*$", "\\1", note) else NA_character_,
        trimws(sub("^\\[\\w+\\]", "", note))
      ),
      c("key", "year", "author", "title", "doi", "marker", "note")
    )
  }))
}

# Dispersion and format ---------------------------------------------------

## Exact: the standard error of a mean is the SD over the root of n
sem_to_sd <- function(sem, n) sem * sqrt(n)

## Anything that is not the SD or the SEM of a mean gives NA, so the row has no
## variance instead of a wrong one
harmonise_dispersion <- function(disp, n, disp_type) {
  fifelse(
    disp_type == "SD",
    as.numeric(disp),
    fifelse(disp_type == "SEM", sem_to_sd(disp, n), NA_real_)
  )
}

## Ratios from 0.5 up print as a multiplier and below that as a divisor
format_fold <- function(ratio) {
  fifelse(
    ratio >= 0.5,
    paste0("x", formatC(ratio, format = "f", digits = 2)),
    paste0("/", formatC(1 / ratio, format = "f", digits = 0))
  )
}

## Numbers quoted in the text
fmt0 <- function(x) formatC(round(x), format = "d", big.mark = ",")
fmt1 <- function(x) formatC(x, format = "f", digits = 1)
fmt2 <- function(x) sub("-", "\u2212", formatC(x, format = "f", digits = 2))

# Blockade effect sizes ---------------------------------------------------

## Squared coefficient of variation of a mean, which explodes as it nears zero
cv2_of_mean <- function(mean_value, sd_value, n) {
  sd_value^2 / (n * mean_value^2)
}

## Log response ratio. A study that publishes means of logarithms already gives
## it as a difference, so those means are never back-transformed.
ln_rr <- function(mean_pre, mean_post, scale = "identity") {
  if (!all(scale %in% c("identity", "log"))) {
    stop("scale must be \"identity\" or \"log\"")
  }

  fifelse(
    rep_len(scale, length(mean_pre)) == "log",
    mean_post - mean_pre,
    suppressWarnings(log(mean_post / mean_pre))
  )
}

## Second order bias correction (Lajeunesse 2015), needed when the coefficient
## of variation of a mean is not small, as after blockade
ln_rr_corrected <- function(mean_pre, sd_pre, mean_post, sd_post, n) {
  bias <- cv2_of_mean(mean_post, sd_post, n) - cv2_of_mean(mean_pre, sd_pre, n)
  suppressWarnings(log(mean_post / mean_pre)) + 0.5 * bias
}

## Variance of lnRR in a paired design. Every study is within subject and none
## reports the pre to post correlation, so rho is an argument and not a hidden
## default. With rho = 0 it is the formula for independent groups.
var_ln_rr <- function(mean_pre,
                      sd_pre,
                      mean_post,
                      sd_post,
                      n,
                      rho = 0,
                      scale = "identity") {
  ## Difference of two means of logarithms: exact
  log_scale <- (sd_pre^2 + sd_post^2 - 2 * rho * sd_pre * sd_post) / n

  ## Delta method on the original scale
  identity_scale <- cv2_of_mean(mean_pre, sd_pre, n) +
    cv2_of_mean(mean_post, sd_post, n) -
    2 * rho * sd_pre * sd_post / (n * mean_pre * mean_post)

  fifelse(
    rep_len(scale, length(mean_pre)) == "log",
    log_scale,
    identity_scale
  )
}

## The delta method breaks with a zero dispersion or a mean too close to zero
flag_delta_unreliable <- function(mean_post, sd_post, n, threshold = 0.3) {
  is.na(sd_post) | sd_post == 0 | sd_post / (mean_post * sqrt(n)) > threshold
}

## One row per comparison. Problematic rows are flagged and never dropped.
compute_blockade_effects <- function(blockade) {
  effects <- copy(blockade)

  ## Ratio and its correction, which only applies on the original scale
  effects[, lnrr := ln_rr(mean_pre, mean_post, scale)]
  effects[, lnrr_corrected := fifelse(
    scale == "log",
    lnrr,
    ln_rr_corrected(mean_pre, sd_pre, mean_post, sd_post, n)
  )]

  ## Variance under two assumed correlations
  effects[, var_lnrr_rho0 := var_ln_rr(mean_pre, sd_pre, mean_post, sd_post, n, 0, scale)]
  effects[, var_lnrr_rho05 := var_ln_rr(mean_pre, sd_pre, mean_post, sd_post, n, 0.5, scale)]

  ## A median has no SD around a mean, so the delta method never applies to it
  effects[, delta_unreliable := center != "mean" |
            (scale != "log" & flag_delta_unreliable(mean_post, sd_post, n))]

  ## The same effect in the forms the text and the figure use
  effects[, ratio := exp(lnrr)]
  effects[, pct_change := 100 * (ratio - 1)]
  effects[, fold_label := format_fold(ratio)]
  effects[]
}

## Studies, not rows, decide whether a pooled estimate is defensible
## The unit is the first author and not the article, so two articles from one
## laboratory count once. It is the conservative count: independence between
## two samples of the same size from the same laboratory cannot be assumed
count_independent_studies <- function(effects) {
  effects[
    stratum == "pharmacological" & center == "mean",
    .(n_rows = .N, n_studies = uniqueN(author)),
    by = .(intervention, species)
  ]
}

# Correlation effect sizes ------------------------------------------------

## Rows without a coefficient stay in the source table and are never imputed
compute_correlation_effects <- function(correlations) {
  effects <- correlations[r_reported == TRUE & !is.na(r) & !is.na(n)]
  effects[, z := atanh(r)]
  effects[, var_z := 1 / (n - 3)]

  ## p value that r and n imply, to compare with the published one
  effects[, p_implied := p_of_correlation(r, n)]
  effects[]
}

## Two sided p value of a Pearson correlation
p_of_correlation <- function(r, n) {
  2 * pt(-abs(r) * sqrt((n - 2) / (1 - r^2)), df = n - 2)
}

# Sinoatrial node ---------------------------------------------------------

## Canonical filter forms, as a fraction of the gain at zero frequency
first_order_gain <- function(f, corner) 1 / sqrt(1 + (f / corner)^2)

second_order_gain <- function(f, corner, damping = 0.7) {
  u <- f / corner
  1 / sqrt((1 - u^2)^2 + (2 * damping * u)^2)
}

## RR series of the generative model, dX = theta (mu - X) dt + s dW, with
## `sigma` as its stationary SD. The discretisation is exact, so the variance
## does not depend on the step.
simulate_rr <- function(mu,
                        sigma,
                        theta = 0.35,
                        minutes = 5,
                        hz = 4,
                        seed = 7) {
  set.seed(seed)
  n <- minutes * 60 * hz
  a <- exp(-theta / hz)
  noise <- rnorm(n - 1, 0, sigma * sqrt(1 - a^2))

  mu + as.numeric(stats::filter(c(0, noise), a, method = "recursive"))
}

## Spectral power of an evenly sampled series between two frequencies
band_power <- function(x, from, to, hz = 4) {
  spectrum <- stats::spec.pgram(
    stats::ts(x, frequency = hz),
    taper   = 0.1,
    detrend = TRUE,
    fast    = FALSE,
    plot    = FALSE
  )
  keep <- spectrum$freq >= from & spectrum$freq < to

  2 * sum(spectrum$spec[keep]) * diff(spectrum$freq[1:2])
}

## Statistics of one series, in the units the field uses
rr_statistics <- function(x) {
  data.table(
    statistic = c("Mean RR", "SDNN", "RMSSD", "LF power", "HF power"),
    value     = c(
      mean(x),
      sd(x),
      sqrt(mean(diff(x)^2)),
      band_power(x, 0.04, 0.15),
      band_power(x, 0.15, 0.40)
    )
  )
}
