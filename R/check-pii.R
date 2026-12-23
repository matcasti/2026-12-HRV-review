#!/usr/bin/env Rscript
# Personal data in the versioned files ------------------------------------
#
# Looks for personal data in the files git would version
# (Chilean national ID numbers, emails, phone numbers). Exits with a non-zero
# status if it finds any, so it runs before every push (`make check`).
# The corresponding author's institutional email is public and is allowed.

PATTERNS <- c(
  rut   = "(^|[^0-9.])(\\d{1,2}\\.\\d{3}\\.\\d{3}|\\d{7,8})-[0-9kK]($|[^0-9A-Za-z])",
  email = "[[:alnum:]._-]+@[[:alnum:].-]+\\.[A-Za-z]{2,}",
  phone = "(^|[^0-9.])(\\+?56)?9\\d{8}($|[^0-9.])"
)
ALLOW <- c("matias\\.castillo@umag\\.cl", "doi\\.org", "@(article|book|incollection|inproceedings|misc|techreport)\\{")

#' Lines of a text file; NULL if the file is binary.
read_text_lines <- function(f) {
  raw <- readBin(f, "raw", file.size(f))
  if (any(raw == as.raw(0))) return(NULL)
  iconv(strsplit(rawToChar(raw), "\r?\n")[[1]], "UTF-8", "UTF-8", sub = "?")
}

#' Matches of each pattern in a file: data.frame(file, line, pattern).
scan_file <- function(f) {
  lines <- read_text_lines(f)
  if (is.null(lines)) return(NULL)
  for (a in ALLOW) lines[grepl(a, lines, perl = TRUE)] <- ""
  # digits split by spaces (country code, number in groups) are joined before the phone search
  joined <- gsub("(?<=\\d)[ ]+(?=[+\\d])", "", lines, perl = TRUE)
  hits <- lapply(names(PATTERNS), function(p) {
    i <- grep(PATTERNS[[p]], if (p == "phone") joined else lines, perl = TRUE)
    if (length(i)) data.frame(file = f, line = i, pattern = p)
  })
  do.call(rbind, hits)
}

files <- system("git ls-files --cached --others --exclude-standard", intern = TRUE)
# .csl is a third-party citation style, carrying its own authors' public
# emails, and is never a place the author's own data would land.
files <- files[file.exists(files) & !grepl("\\.(docx|png|pdf|tiff?|csl)$", files)]
hits <- do.call(rbind, lapply(files, scan_file))

if (!is.null(hits) && nrow(hits)) {
  cat("Possible personal data in versioned files:\n")
  print(hits, row.names = FALSE)
  quit(status = 1)
}
cat(sprintf("Personal data: none in %d versioned files.\n", length(files)))
