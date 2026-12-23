#!/usr/bin/env Rscript
# Submission package ------------------------------------------------------
#
# Collects, in docs/submission/nbr/, every file that Neuroscience &
# Biobehavioral Reviews asks to be uploaded, so that the folder can be
# rebuilt from the sources at any time and nothing is renamed by hand.
#
# The sources are in manuscript/submission/nbr/: the title page, the
# highlights and the cover letter as Quarto documents, and the notes as
# Markdown. The manuscript, the supplement and the figures come from the
# ordinary targets of the Makefile.

source(here::here("R", "_functions.R"))

quarto <- Sys.getenv("QUARTO", "quarto")
src    <- here::here("manuscript", "submission", "nbr")
out    <- here::here("docs", "submission", "nbr")

dir.create(out, recursive = TRUE, showWarnings = FALSE)

## The text the journal wants as editable files, one Word file each
for (name in c("title-page", "highlights", "cover-letter")) {
  qmd <- file.path(src, paste0(name, ".qmd"))
  stopifnot(file.exists(qmd))
  status <- system2(quarto, c("render", shQuote(qmd), "--to", "docx"))
  if (status != 0L) stop("quarto could not render ", basename(qmd))
  built <- file.path(src, paste0(name, ".docx"))
  stopifnot(file.exists(built))
  file.rename(built, file.path(out, paste0(name, ".docx")))
  cat("docs/submission/nbr/", name, ".docx\n", sep = "")
}

## The figures are numbered by the order in which the text calls them, which is
## not the order of the file names, so the mapping lives here and nowhere else
artwork <- c(
  Figure_1 = "fig1-argument",
  Figure_2 = "fig2-blockade-ratios",
  Figure_3 = "fig4-correlations",
  Figure_4 = "fig3-kinetics",
  Figure_5 = "fig5-prevalence"
)

for (label in names(artwork)) {
  for (extension in c(".pdf", ".png")) {
    from <- here::here("figures", paste0(artwork[[label]], extension))
    if (!file.exists(from)) stop("missing ", from, "; run make figures")
    file.copy(from, file.path(out, paste0(label, extension)), overwrite = TRUE)
  }
  cat("docs/submission/nbr/", label, ".pdf and .png\n", sep = "")
}

## The two rendered documents, under the names they are uploaded with
documents <- c(
  "manuscript.docx" = here::here("docs", "word", "manuscript.docx"),
  "supplement.pdf"  = here::here("docs", "pdf", "supplement.pdf")
)

for (name in names(documents)) {
  if (!file.exists(documents[[name]])) {
    stop("missing ", documents[[name]], "; run make manuscript and make supplement")
  }
  file.copy(documents[[name]], file.path(out, name), overwrite = TRUE)
  cat("docs/submission/nbr/", name, "\n", sep = "")
}

## The notes travel with the package, so that whoever opens the folder knows
## what goes where and what is still the author's to write
for (name in c("README.md", "declarations.md")) {
  file.copy(file.path(src, name), file.path(out, name), overwrite = TRUE)
}

cat("\nUpload from docs/submission/nbr/. The competing interests file is made",
    "at declarations.elsevier.com and is not in this folder.\n")
