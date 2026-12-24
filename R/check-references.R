#!/usr/bin/env Rscript
# Verification of the bibliography against Crossref -----------------------
#
# Resolves every DOI in manuscript/misc/ref.bib and compares the stored first
# author, year, journal and title with what Crossref returns. This is the check
# that found two DOIs pointing at a different article altogether, so it is kept
# runnable rather than left as a one-off audit. It needs the network, which is
# why it is not part of `make check`.
#
# It also reports every DOI that appears in a table under data/ without an
# entry in the bibliography, and every entry whose note carries no verification
# marker. Writes output/reference-check.csv and exits non-zero on a mismatch.

source(here::here("R", "_functions.R"))

## Crossref asks automated clients for a contact address. None is sent: a
## generic client name keeps the request anonymous and is accepted.
USER_AGENT <- "hrvReview-reference-check/1.0"

## One work from the Crossref REST API. curl is used rather than an R client
## because it is present everywhere and needs no certificate configuration.
crossref_work <- function(doi, attempts = 3) {
  for (attempt in seq_len(attempts)) {
    response <- system2(
      "curl",
      c("-sL", "-m", "40", "-H", shQuote(paste("User-Agent:", USER_AGENT)),
        shQuote(paste0("https://api.crossref.org/works/", utils::URLencode(doi, reserved = TRUE)))),
      stdout = TRUE,
      stderr = FALSE
    )

    parsed <- try(jsonlite::fromJSON(paste(response, collapse = "")), silent = TRUE)
    if (!inherits(parsed, "try-error") && !is.null(parsed$message$DOI)) return(parsed$message)

    ## A query that does not answer is retried before it is reported, because
    ## a check that calls a rate limit a wrong record stops being believed
    Sys.sleep(attempt * 2)
  }

  NULL
}

## Comparison is on the shape of a record and not on its spelling: surnames and
## titles are reduced to lower case letters, because Crossref varies accents,
## hyphens and the case of a title between deposits of the same work.
simplify <- function(x) {
  ## Crossref deposits titles with markup, so <sup>2+</sup> would otherwise
  ## read as the word "sup"
  x <- gsub("<[^>]+>", "", x %||% "")
  gsub("[^a-z0-9]", "", tolower(iconv(x, to = "ASCII//TRANSLIT", sub = "")))
}

`%||%` <- function(x, y) if (is.null(x) || length(x) == 0 || is.na(x[1])) y else x

## One row of the report. `key` is a reserved argument of data.table(), so the
## columns are named after they are built.
reference_row <- function(key, doi, status, stored, crossref) {
  setnames(
    data.table(key, doi, status, stored, crossref),
    c("key", "doi", "status", "stored", "crossref")
  )
}

bibliography <- read_bibliography()
with_doi     <- bibliography[!is.na(doi)]

## Keys of the journal entries with no `pages` field. A numeric reference list
## needs a locator, which is a page range in most journals and an article
## number in the ones that publish without pagination; both belong in `pages`.
## The `number` field is the issue and is not a locator. read_bibliography()
## does not keep the field, so the file is read again here.
entries_without_pages <- function() {
  bib <- paste(readLines(here::here("manuscript", "misc", "ref.bib"),
                         encoding = "UTF-8", warn = FALSE), collapse = "\n")
  records <- strsplit(bib, "\n@", fixed = TRUE)[[1]]
  records <- records[grepl("^@?article\\{", records)]
  keys <- sub("^@?article\\{([^,]+),.*$", "\\1", sub("\n.*$", "", records))
  keys[!grepl("\n[[:space:]]*pages[[:space:]]*=", records)]
}

no_pages <- entries_without_pages()

cat(sprintf("Resolving %d of %d entries against Crossref.\n",
            nrow(with_doi), nrow(bibliography)))

crossref_pages <- list()

checked <- rbindlist(lapply(seq_len(nrow(with_doi)), function(i) {
  entry <- with_doi[i]
  work  <- crossref_work(entry$doi)

  if (is.null(work)) {
    return(reference_row(entry$key, entry$doi, "unresolved",
                         paste(entry$year, entry$title), NA_character_))
  }

  ## Crossref gives the authors in order, so the first is the first author
  first_author  <- if (length(work$author)) work$author$family[1] else ""
  stored_first  <- sub(",.*$", "", strsplit(entry$author, " and ", fixed = TRUE)[[1]][1])
  crossref_year <- work$issued$`date-parts`[[1]][1]

  mismatches <- character()

  ## A title that does not match the DOI is the error this check exists for
  if (simplify(work$title[1]) != simplify(entry$title)) {
    mismatches <- c(mismatches, "title")
  }

  ## The first author is checked too, because a wrong DOI can carry a title
  ## close enough to pass while belonging to another group. A corporate author
  ## is written as one name with no comma and has no family part to compare,
  ## and Crossref spells such names differently from the journal itself, so for
  ## those entries the title and the year carry the check.
  corporate <- !grepl(",", entry$author, fixed = TRUE)
  if (!corporate && simplify(first_author) != simplify(stored_first)) {
    mismatches <- c(mismatches, "first author")
  }

  ## A year may differ by one between the online and the issue date, which is
  ## recorded in the note of the two entries where it happens
  if (!is.na(crossref_year) && abs(as.integer(entry$year) - crossref_year) > 1) {
    mismatches <- c(mismatches, "year")
  }

  ## Crossref gives either a page range or an article number, and which of the
  ## two it is depends on the journal. Both are collected for the report below.
  page <- c(work$page, work$`article-number`)
  crossref_pages[[entry$key]] <<- if (length(page)) as.character(page[1]) else NA_character_

  reference_row(
    entry$key,
    entry$doi,
    if (length(mismatches)) paste(mismatches, collapse = " and ") else "ok",
    paste(entry$year, stored_first, entry$title),
    paste(crossref_year, first_author, work$title[1])
  )
}))

## Every work a datum was extracted from needs an entry, or a reader cannot get
## from the datum to the work. The other two tables, the audited prevalence
## examples and the studies that could not be retrieved, are lists rather than
## evidence and are traced by the DOI in their own row.
table_dois <- rbindlist(lapply(
  c("blockade_extraction", "correlations_extraction", "sa_node_kinetics"),
  function(name) {
    table <- read_data(name)
    column <- intersect(c("doi", "doi_or_id"), names(table))
    data.table(table = name, doi = tolower(trimws(table[[column]])))
  }
))
table_dois <- unique(table_dois[grepl("^10\\.", doi)])
table_dois[, in_bibliography := doi %in% tolower(bibliography$doi)]

unmarked  <- bibliography[is.na(marker), key]
uncited   <- table_dois[in_bibliography == FALSE]
mismatched <- checked[status != "ok"]

dir.create(here::here("output"), showWarnings = FALSE)
fwrite(checked, here::here("output", "reference-check.csv"))

cat(sprintf("  resolved and matching: %d\n", nrow(checked[status == "ok"])))
cat(sprintf("  markers [TC] %d, [R] %d, [S] %d\n",
            sum(bibliography$marker == "TC", na.rm = TRUE),
            sum(bibliography$marker == "R", na.rm = TRUE),
            sum(bibliography$marker == "S", na.rm = TRUE)))

if (nrow(mismatched)) {
  cat("\nEntries whose record does not match the DOI:\n")
  print(mismatched[, .(key, status, stored, crossref)], row.names = FALSE)
}

if (nrow(uncited)) {
  cat("\nExtracted works with no entry in the bibliography:\n")
  print(uncited[, .(table, doi)], row.names = FALSE)
}

if (length(unmarked)) {
  cat("\nEntries with no verification marker:", paste(unmarked, collapse = ", "), "\n")
}

## Entries with no page range and no article number are reported rather than
## written into the file, because the bibliography is edited by hand and a
## value fetched from the network should be read before it is entered.
if (length(no_pages)) {
  pages <- data.table(
    key = no_pages,
    doi = bibliography$doi[match(no_pages, bibliography$key)],
    crossref_pages = unlist(lapply(no_pages, function(key) {
      value <- crossref_pages[[key]]
      if (is.null(value)) NA_character_ else value
    }))
  )
  fwrite(pages, here::here("output", "reference-pages.csv"))
  cat(sprintf("\n%d entries carry no page range and no article number; Crossref offers one for %d of them (output/reference-pages.csv).\n",
              nrow(pages), sum(!is.na(pages$crossref_pages))))
}

if (nrow(mismatched) || nrow(uncited) || length(unmarked)) quit(status = 1)

cat("References: every DOI resolves to the stored record.\n")
