#!/usr/bin/env Rscript
# 04-check-data.R -- integrity of the extraction tables.
# Exits with a non-zero status if anything fails to add up, so it can run in CI.

suppressPackageStartupMessages(library(data.table))

# Walks up from the current directory until it finds the repository root.
find_root <- function(start = getwd()) {
  root <- normalizePath(start, mustWork = TRUE)
  while (!file.exists(file.path(root, "DESCRIPTION")) && dirname(root) != root) {
    root <- dirname(root)
  }
  if (!file.exists(file.path(root, "DESCRIPTION"))) {
    stop("DESCRIPTION not found: run this script inside the repository.")
  }
  root
}
root <- find_root()

problems <- character()

check <- function(condition, message) {
  if (!isTRUE(condition)) problems <<- c(problems, message)
}

blockade <- fread(file.path(root, "data-raw", "blockade_extraction.csv"))
corr     <- fread(file.path(root, "data-raw", "correlations_extraction.csv"))
unret    <- fread(file.path(root, "data-raw", "unretrieved_studies.csv"))

# Every extraction row declares where the figure came from.
check(all(nzchar(blockade$source_location)), "blockade: rows with no source_location")
check(all(nzchar(corr$source_location)),     "correlations: rows with no source_location")

# No mean is negative or zero: these are powers and deviations.
check(all(blockade$mean_pre > 0 & blockade$mean_post >= 0), "blockade: non-positive means")

# The dispersion type is in the expected vocabulary.
check(all(blockade$disp_type %in% c("SD", "SEM", "SE_median", "IQR", "undeclared")),
      "blockade: disp_type outside the vocabulary")

# The scale of the means is in the expected vocabulary. A row with no declared
# scale is treated as identity downstream, so it is required explicitly here.
check("scale" %in% names(blockade), "blockade: the scale column is missing")
check(all(blockade$scale %in% c("identity", "log")), "blockade: scale outside the vocabulary")

# The centre statistic is in the expected vocabulary. A row with no declared
# centre is treated as mean downstream, so it is required explicitly here.
check("center" %in% names(blockade), "blockade: the center column is missing")
check(all(blockade$center %in% c("mean", "median")), "blockade: center outside the vocabulary")

# A median does not come with an SD around a mean, so it cannot declare SD or
# SEM: its dispersion is the standard error of the median.
check(all(blockade[center == "median", disp_type] %in% c("SE_median", "IQR")),
      "blockade: a median row declaring SD or SEM")
check(all(blockade[disp_type %in% c("SE_median", "IQR"), center] == "median"),
      "blockade: median dispersion in a row whose centre is not the median")

# A mean on the log scale can be negative, but on the identity scale power and
# variance are always positive.
check(all(blockade[scale == "identity", c(mean_pre, mean_post)] > 0),
      "blockade: non-positive mean on the identity scale")

# The correlations are in range.
check(all(is.na(corr$r) | abs(corr$r) <= 1), "correlations: an r outside [-1, 1]")

# A row with no r must be flagged as such, and the other way round.
check(all(corr[is.na(r), r_reported == FALSE]), "correlations: a row with no r flagged as reported")

# Fisher z requires n > 3.
check(all(corr[r_reported == TRUE & !is.na(n), n > 3]), "correlations: n <= 3 in a row with an r")

# No study is both extracted and declared unretrieved.
# The comparison uses author and year: there are two different Paganis (1986
# and 1997) and comparing by surname alone would give a false positive.
study_key <- function(author, year) paste(tolower(trimws(author)), year)
overlaps <- intersect(study_key(blockade$author, blockade$year),
                      study_key(unret$study, unret$year))
check(length(overlaps) == 0,
      paste("study both extracted and unretrieved:", paste(overlaps, collapse = ", ")))

# Every citation in the text (@key) has an entry in the bibliography. Quarto
# cross-references (@sec-, @fig-, @tbl-, @eq-...) and emails are not citations.
qmd <- list.files(file.path(root, "manuscript"), pattern = "\\.qmd$",
                  recursive = TRUE, full.names = TRUE)
text <- unlist(lapply(qmd, readLines, encoding = "UTF-8", warn = FALSE))
# The leading hyphen of the form [-@key] (author-suppressed citation) does count.
citations <- unlist(regmatches(text, gregexpr("(?<![[:alnum:]._])@[[:alpha:]][[:alnum:]_:-]*", text, perl = TRUE)))
citations <- unique(sub("^@", "", citations))
citations <- citations[!grepl("^(sec|fig|tbl|eq|lst|thm|lem|cor|prp|cnj|def|exm|exr|sol|rem)-", citations)]
bib <- readLines(file.path(root, "manuscript", "references.bib"), encoding = "UTF-8", warn = FALSE)
keys <- sub("^@[[:alpha:]]+\\{([^,]+),.*$", "\\1", grep("^@[[:alpha:]]+\\{", bib, value = TRUE))
broken <- setdiff(citations, keys)
check(length(broken) == 0,
      paste("citations with no entry in references.bib:", paste(broken, collapse = ", ")))

if (length(problems)) {
  cat("FAILURES:\n"); cat(paste0("  - ", problems, collapse = "\n"), "\n")
  quit(status = 1)
}
cat("Data integrity: all in order.\n")
cat(sprintf("  blockade: %d rows, %d studies\n", nrow(blockade), uniqueN(blockade$author)))
cat(sprintf("  correlations: %d rows, %d studies, %d clusters\n",
            nrow(corr), uniqueN(corr$study), uniqueN(corr$cluster_id)))
cat(sprintf("  unretrieved: %d\n", nrow(unret)))
cat(sprintf("  citations: %d keys used, %d in the bibliography\n", length(citations), length(keys)))
