#!/usr/bin/env Rscript
# Integrity of the extraction tables and of the citations -----------------
#
# Every check here can be run without the network and fails loudly, so it can
# run before a commit. What it protects is the traceability of the data: that
# every row declares where its figures came from, that no vocabulary drifts,
# and that no citation in the text is missing from the bibliography.

source(here::here("R", "_functions.R"))

problems <- character()

check <- function(condition, message) {
  if (!isTRUE(condition)) problems <<- c(problems, message)
}

blockade     <- read_data("blockade_extraction")
correlations <- read_data("correlations_extraction")
kinetics     <- read_data("sa_node_kinetics")
unretrieved  <- read_data("unretrieved_studies")
risk_of_bias <- read_data("risk_of_bias")
bibliography <- read_bibliography()

# Provenance --------------------------------------------------------------

## Every extracted figure declares the table or section it was read in
check(all(nzchar(blockade$source_location)), "blockade: rows with no source_location")
check(all(nzchar(correlations$source_location)), "correlations: rows with no source_location")

## And the work it was read in, which is what lets a reader check it
check(all(grepl("^10\\.", blockade$doi)), "blockade: rows with no DOI")
check(all(nzchar(kinetics$verified_in)), "kinetics: parameters with no source")

# Vocabularies ------------------------------------------------------------

## A column outside its vocabulary would be treated as its default downstream,
## so each is required explicitly rather than inferred
check(all(blockade$disp_type %in% c("SD", "SEM", "SE_median", "IQR", "undeclared")),
      "blockade: disp_type outside the vocabulary")
check(all(blockade$scale %in% c("identity", "log")), "blockade: scale outside the vocabulary")
check(all(blockade$center %in% c("mean", "median")), "blockade: center outside the vocabulary")
check(all(correlations$reference_class %in% c("sympathetic_direct", "baroreflex")),
      "correlations: reference_class outside the vocabulary")
check(all(correlations$meets_rest_criterion %in% c("TRUE", "FALSE", "UNCLEAR")),
      "correlations: meets_rest_criterion outside the vocabulary")
check(all(kinetics$verification_status %in% c("primary", "secondary")),
      "kinetics: verification_status outside the vocabulary")

## The open columns have no closed vocabulary, because a new study brings a
## measure nobody listed. What can still be checked is that one thing is not
## written two ways: two values that differ only in case or punctuation, and
## the American spelling of noradrenaline, which the prose does not use
for (table in list(blockade = blockade, correlations = correlations,
                   kinetics = kinetics, unretrieved = unretrieved)) {
  for (column in names(table)) {
    values <- unique(table[[column]])
    values <- values[!is.na(values) & nzchar(values)]
    if (!is.character(values) || length(values) < 2) next
    collapsed <- gsub("[^a-z0-9]", "", tolower(values))
    if (anyDuplicated(collapsed)) {
      twice <- values[collapsed %in% collapsed[duplicated(collapsed)]]
      problems <- c(problems, paste("one value written two ways:",
                                    paste(twice, collapse = " / ")))
    }
    ## Row identifiers are keys rather than prose, so the spelling rule
    ## does not reach them
    if (endsWith(column, "_id")) next
    american <- grepl("norepinephrine|\\bNE\\b", values, ignore.case = TRUE)
    if (any(american)) {
      problems <- c(problems, paste("noradrenaline spelled the American way:",
                                    paste(values[american], collapse = ", ")))
    }
  }
}

## A median does not come with an SD around a mean, and the other way round
check(all(blockade[center == "median", disp_type] %in% c("SE_median", "IQR")),
      "blockade: a median row declaring SD or SEM")
check(all(blockade[disp_type %in% c("SE_median", "IQR"), center] == "median"),
      "blockade: a dispersion of a median in a row whose centre is a mean")

# Ranges ------------------------------------------------------------------

## Power and variance are positive on the original scale, while a mean of
## logarithms may be negative
check(all(blockade[scale == "identity", mean_pre] > 0) &&
        all(blockade[scale == "identity", mean_post] >= 0),
      "blockade: a non-positive mean on the identity scale")

check(all(is.na(correlations$r) | abs(correlations$r) <= 1),
      "correlations: an r outside [-1, 1]")

## A row with no coefficient must be flagged as such, and the other way round
check(all(correlations[is.na(r), r_reported == FALSE]),
      "correlations: a row with no r flagged as reported")

## Fisher z needs n > 3
check(all(correlations[r_reported == TRUE & !is.na(n), n > 3]),
      "correlations: n <= 3 in a row with an r")

# Consistency between tables ----------------------------------------------

## No study is both extracted and declared unretrieved. The key is author and
## year, because there are two different Paganis and a surname alone would
## report a study as extracted that is not.
study_key <- function(author, year) paste(tolower(trimws(author)), year)
both <- intersect(study_key(blockade$author, blockade$year),
                  study_key(unretrieved$study, unretrieved$year))
check(length(both) == 0,
      paste("study both extracted and unretrieved:", paste(both, collapse = ", ")))

## Every extracted blockade study is assessed in the five risk of bias domains,
## and nothing is assessed that was never extracted. Without this check a study
## added later is reported in the synthesis and missing from the assessment
assessed  <- study_key(risk_of_bias$study, risk_of_bias$year)
extracted <- unique(study_key(blockade$author, blockade$year))
missing   <- setdiff(extracted, assessed)
orphan    <- setdiff(assessed, extracted)
check(length(missing) == 0,
      paste("blockade study with no risk of bias row:", paste(missing, collapse = ", ")))
check(length(orphan) == 0,
      paste("risk of bias row for a study that is not extracted:",
            paste(orphan, collapse = ", ")))
check(!any(duplicated(assessed)), "risk_of_bias: two rows for one study")

# The abstract --------------------------------------------------------------

## The abstract lives in the YAML header, which Quarto evaluates before any
## chunk runs, so its figures cannot be computed inline as the body's are.
## They are checked against the data here instead
source_lines <- readLines(here::here("manuscript", "manuscript.qmd"),
                          encoding = "UTF-8", warn = FALSE)
yaml_end  <- which(source_lines == "---")[2]
front_matter <- paste(source_lines[seq_len(yaml_end)], collapse = " ")

effects <- compute_blockade_effects(load_blockade())
human   <- effects[stratum == "pharmacological" & center == "mean" &
                     species == "human" & outcome == "spectral_power"]
musc_lfhf <- human[intervention == "muscarinic" & band %in% c("LF", "HF"),
                   -100 * (ratio - 1)]
beta_lf   <- human[intervention == "beta" & band == "LF", pct_change]

for (figure in c(fmt1(min(musc_lfhf)), fmt1(max(musc_lfhf)), fmt1(max(beta_lf)))) {
  check(grepl(figure, front_matter, fixed = TRUE),
        paste("abstract: the figure", figure, "no longer matches the data"))
}

## The journal caps the abstract at 250 words, the highlights at five of at
## most 85 characters and the keywords at six, and none of those limits is
## visible in the rendered file, so they are counted here
abstract_text <- sub(".*abstract: \\|", "",
                     paste(source_lines[seq_len(yaml_end)], collapse = "\n"))
abstract_text <- gsub("[*]", "", abstract_text)
abstract_words <- length(strsplit(trimws(abstract_text), "[[:space:]]+")[[1]])
check(abstract_words <= 250,
      paste("abstract:", abstract_words, "words against the limit of 250"))

## Pre and post figures written out in the prose, rather than reached through
## inline R, are checked against the extraction, so that a correction to a row
## cannot leave a stale number in the text. A band written as a frequency range
## and a pair of years are not measurements and are skipped. Every other pair is
## checked, however small its figures, and the few that are right but have no
## extraction row of their own are named here with their sources. The tolerance
## follows the size of the figure, so that a value below one is held to three
## decimals rather than to half a unit.
prose_pairs_without_a_row <- c(
  "from 160 to 127",    # Beckers Table 2, mean RR under alpha blockade
  "from 1.1 to 8.4",    # Billman 2013, LF/HF under parasympathectomy plus beta blockade
  "from 0.9 to 2.9",    # Schiffers Table 1, the LF/HF ratio, which is not an extracted band
  "from 0.71 to 0.78")  # a range of MIBG coefficients, not a pre to post pair
prose_pairs <- unlist(regmatches(
  source_lines,
  gregexpr("from ([0-9][0-9,]*[.]?[0-9]*) to ([0-9][0-9,]*[.]?[0-9]*)( Hz)?", source_lines)))
prose_pairs <- grep(" Hz$", prose_pairs, value = TRUE, invert = TRUE)
for (pair in setdiff(prose_pairs, prose_pairs_without_a_row)) {
  figures <- as.numeric(gsub(",", "", regmatches(
    pair, gregexpr("[0-9][0-9,]*[.]?[0-9]*", pair))[[1]]))
  if (length(figures) != 2) next
  if (all(figures >= 1900 & figures <= 2100 & figures == round(figures))) next
  tolerance <- pmax(0.0005, 0.005 * figures)
  check(any(abs(blockade$mean_pre - figures[1]) < tolerance[1] &
              abs(blockade$mean_post - figures[2]) < tolerance[2]),
        paste("manuscript:", pair, "matches no row of the blockade extraction"))
}

## A mean written out with its dispersion is held to the same rule: it has to be
## one of the pre or post values of a row of the extraction, so that correcting a
## row cannot leave a stale pair in the prose. The three that are right and have
## no row of their own are named here with their sources.
prose_dispersions_without_a_row <- c(
  "1,015 \u00b1 62",   # Bernardi Table 2, mean RR interval, which is not an extracted outcome
  "1,007 \u00b1 47",   # Bernardi Table 2, the same measure after the night
  "3.769 \u00b1 2.32") # Craft Table 3, LF after propranolol alone, read but not extracted
prose_dispersions <- unlist(regmatches(
  source_lines,
  gregexpr("[0-9][0-9,]*[.]?[0-9]* \u00b1 [0-9][0-9,]*[.]?[0-9]*", source_lines)))
for (pair in setdiff(unique(prose_dispersions), prose_dispersions_without_a_row)) {
  figures <- as.numeric(gsub(",", "", strsplit(pair, " \u00b1 ")[[1]]))
  if (length(figures) != 2 || anyNA(figures)) next
  near <- function(x, y) abs(x - y) < pmax(0.0005, 0.005 * abs(y))
  check(any((near(blockade$mean_pre, figures[1]) & near(blockade$disp_pre, figures[2])) |
              (near(blockade$mean_post, figures[1]) & near(blockade$disp_post, figures[2])),
            na.rm = TRUE),
        paste("manuscript:", pair, "matches no row of the blockade extraction"))
}

keyword_block <- source_lines[seq(grep("^keywords:$", source_lines) + 1, length(source_lines))]
keyword_n <- sum(cumprod(grepl("^  - ", keyword_block)))
check(keyword_n == 6, paste("keywords:", keyword_n, "against the six the journal asks for"))

highlight_lines <- readLines(here::here("manuscript", "submission", "nbr", "highlights.qmd"),
                             encoding = "UTF-8", warn = FALSE)
highlight_lines <- grep("^- ", highlight_lines, value = TRUE)
musc_max <- fmt1(max(-100 * (human[intervention == "muscarinic" &
                                     band %in% c("LF", "HF"), ratio] - 1)))
rendered <- sub("`r musc_max`", musc_max, highlight_lines, fixed = TRUE)
check(length(rendered) == 5,
      paste("highlights:", length(rendered), "against the five the journal asks for"))
check(all(nchar(sub("^- ", "", rendered)) <= 85),
      "highlights: a line longer than the 85 characters the journal allows")

## The caption of the argument figure states the fall in the mean RR interval
## that both simulated conditions share. The conditions are a constant of the
## figure code, so the caption is checked against it rather than trusted
figure_lines <- readLines(here::here("R", "_figures.R"), encoding = "UTF-8",
                          warn = FALSE)
start <- grep("^ARGUMENT_CONDITIONS <- list\\($", figure_lines)
stop  <- start - 1 + grep("^\\)$", figure_lines[start:length(figure_lines)])[1]
conditions <- eval(parse(text = paste(figure_lines[start:stop], collapse = "\n")))
mu <- vapply(conditions, `[[`, numeric(1), "mu")
drop <- fmt0(100 * (mu[1] - mu[2]) / mu[1])
## The caption is found by its own key rather than by its distance from the
## label, so that another chunk option may be added above or below it
chunk_start <- grep("label: fig-argument", source_lines)
caption <- grep("^#[|] fig-cap:", source_lines[chunk_start:length(source_lines)])[1]
caption <- source_lines[chunk_start - 1 + caption]
check(grepl(paste0("same ", drop, " %"), caption, fixed = TRUE),
      paste("fig-argument: the caption no longer states the", drop,
            "% fall in the mean interval that the simulation produces"))
check(mu[2] == mu[3],
      "fig-argument: the two conditions no longer share one mean interval")

## The submitted artwork is numbered by the order in which the text calls each
## figure, while the file names keep the order they were drafted in, so the
## mapping in R/3-submission.R is checked against the text rather than trusted
submission_lines <- readLines(here::here("R", "3-submission.R"),
                              encoding = "UTF-8", warn = FALSE)
start <- grep("^artwork <- c\\($", submission_lines)
stop  <- start - 1 + grep("^\\)$", submission_lines[start:length(submission_lines)])[1]
artwork <- eval(parse(text = paste(submission_lines[start:stop], collapse = "\n")))
called <- sub(".*label: fig-", "",
              grep("label: fig-", source_lines, value = TRUE))
drafted <- sub("^fig[0-9]+-", "", artwork)
check(length(called) == length(artwork) && all(called == drafted),
      paste("the submitted figures are not in the order the text calls them:",
            paste(drafted, collapse = ", "), "against",
            paste(called, collapse = ", ")))

# Citations ---------------------------------------------------------------

## Every citation in the text has an entry, and every entry is cited. Quarto
## cross-references (@sec-, @fig-, @tbl-) are not citations.
documents <- list.files(here::here("manuscript"), pattern = "\\.qmd$", full.names = TRUE)
text <- unlist(lapply(documents, readLines, encoding = "UTF-8", warn = FALSE))

citations <- unlist(regmatches(
  text,
  gregexpr("(?<![[:alnum:]._])@[[:alpha:]][[:alnum:]_:-]*", text, perl = TRUE)
))
citations <- unique(sub("^@", "", citations))
citations <- citations[!grepl("^(sec|fig|tbl|eq|lst|thm|lem|cor|prp|cnj|def|exm|exr|sol|rem)-", citations)]

## The supplement cites each extracted work from inside its tables, through
## the DOI, so those citations exist in the rendered document and not in the
## source. They are added here rather than left to read as uncited.
cited_in_tables <- unlist(lapply(
  c("blockade_extraction", "correlations_extraction", "prevalence_examples"),
  function(name) {
    table <- read_data(name)
    bibliography$key[match(tolower(table$doi), tolower(bibliography$doi))]
  }
))
citations <- union(citations, cited_in_tables[!is.na(cited_in_tables)])

## Every extracted row must find its article in the bibliography, or the
## supplement would print it with no citation. The prevalence examples are not
## held to this: most are not cited, and their table prints the DOI instead
for (name in c("blockade_extraction", "correlations_extraction")) {
  orphan <- setdiff(tolower(read_data(name)$doi), tolower(bibliography$doi))
  check(length(orphan) == 0,
        paste0(name, ": DOI with no bibliography entry: ", paste(orphan, collapse = ", ")))
}

broken <- setdiff(citations, bibliography$key)
check(length(broken) == 0,
      paste("citations with no entry:", paste(broken, collapse = ", ")))

uncited <- setdiff(bibliography$key, citations)
check(length(uncited) == 0,
      paste("entries never cited:", paste(uncited, collapse = ", ")))

## Every entry says what was read of it, because the claim the review makes
## about its own sources rests on that marker
check(all(!is.na(bibliography$marker)),
      paste("entries with no verification marker:",
            paste(bibliography[is.na(marker), key], collapse = ", ")))

## The README of the submission package tells the journal how many references
## the manuscript carries, so that number is held against the bibliography
## rather than retyped whenever an entry is added
submission_readme <- readLines(
  here::here("manuscript", "submission", "nbr", "README.md"),
  encoding = "UTF-8", warn = FALSE
)
stated_refs <- regmatches(
  submission_readme,
  regexpr("[0-9]+ references", submission_readme)
)
stated_refs <- as.integer(sub(" references", "", stated_refs))
check(length(stated_refs) == 1 && stated_refs == nrow(bibliography),
      sprintf("the submission README says %s references and the bibliography has %d",
              paste(stated_refs, collapse = ", "), nrow(bibliography)))

## The same README repeats that count, and the count of identifiers, in its list
## of what the journal requires
readme_text <- paste(submission_readme, collapse = " ")
stated_number <- function(pattern) {
  as.integer(gsub("[^0-9]", "", regmatches(readme_text, regexpr(pattern, readme_text))))
}
check(identical(stated_number("confirms [0-9]+ entries"), nrow(bibliography)),
      "the submission README states a number of entries that is not the bibliography's")
check(identical(stated_number("the [0-9]+ that carry a DOI"),
                sum(!is.na(bibliography$doi))),
      "the submission README states a number of DOIs that is not the bibliography's")

# Report ------------------------------------------------------------------

# The date of the prevalence search ------------------------------------------

## Both documents write that date out in prose, so a search run again must not
## leave those sentences behind. Only the date of the second retrieval attempt,
## which is a past event and not the search, is written out besides it
prevalence <- read_data("prevalence_counts")
months_en  <- c("January", "February", "March", "April", "May", "June", "July",
                "August", "September", "October", "November", "December")
consulted  <- unique(prevalence$consulted_on)
check(length(consulted) == 1L,
      "prevalence: the counts carry more than one date of consultation")
consulted   <- as.Date(consulted[1])
search_date <- paste(as.integer(format(consulted, "%d")),
                     months_en[as.integer(format(consulted, "%m"))],
                     format(consulted, "%Y"))
retrieval_date <- "23 December 2026"
## The two dates on which the corpus was widened after the prespecified queries,
## as data-raw/search-log.md records them
widening_dates <- c("18 December 2026", "22 December 2026")
for (document in c("manuscript.qmd", "supplement.qmd")) {
  text  <- paste(readLines(here::here("manuscript", document),
                           encoding = "UTF-8", warn = FALSE), collapse = " ")
  dates <- unique(unlist(regmatches(
    text,
    gregexpr(paste0("[0-9]{1,2} (", paste(months_en, collapse = "|"), ") [0-9]{4}"),
             text))))
  check(search_date %in% dates,
        paste0(document, ": the date of the search, ", search_date,
               ", is not written anywhere in it"))
  stale <- setdiff(dates, c(search_date, retrieval_date, widening_dates))
  check(length(stale) == 0L,
        paste0(document, ": ", paste(stale, collapse = ", "),
               " is written out and is not a date of the search log"))
}

if (length(problems)) {
  cat("FAILURES:\n")
  cat(paste0("  - ", problems, collapse = "\n"), "\n")
  quit(status = 1)
}


cat("Data: every check passed.\n")
cat(sprintf("  blockade: %d rows, %d articles, %d independent units\n",
            nrow(blockade), uniqueN(blockade$doi), uniqueN(blockade$author)))
cat(sprintf("  correlations: %d rows, %d studies, %d clusters\n",
            nrow(correlations), uniqueN(correlations$study), uniqueN(correlations$cluster_id)))
cat(sprintf("  risk of bias: %d studies assessed in five domains\n", nrow(risk_of_bias)))
cat(sprintf("  works meeting the criteria with no extracted row: %d, of which %d read in full\n",
            nrow(unretrieved), sum(unretrieved$priority == "closed")))
cat(sprintf("  references: %d entries, all cited; markers [TC] %d, [R] %d, [S] %d\n",
            nrow(bibliography),
            sum(bibliography$marker == "TC"),
            sum(bibliography$marker == "R"),
            sum(bibliography$marker == "S")))
