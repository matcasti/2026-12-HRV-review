# Sympathetic influence does not live in the variance. Run `make help`.
#
# Only the steps whose code or inputs changed are run again.
# Works with GNU Make 3.81 (the version macOS ships) and later.

RSCRIPT ?= Rscript
QUARTO  ?= quarto

LIB := R/_functions.R

RESULTS := output/blockade_effects.csv output/correlation_effects.csv \
           output/study_counts.csv

# One figure stands for all five: the script writes the PNG and the vector PDF
# of every figure in the same pass
FIGURES := figures/fig1-argument.png

# The documents read several extraction tables directly, so a corrected row has
# to rebuild them even when the effect sizes do not change
DATA := $(wildcard data/*.csv)

SUBMISSION_SRC := manuscript/submission/nbr/title-page.qmd \
                  manuscript/submission/nbr/highlights.qmd \
                  manuscript/submission/nbr/cover-letter.qmd \
                  manuscript/submission/nbr/README.md \
                  manuscript/submission/nbr/declarations.md

.DEFAULT_GOAL := help
.PHONY: help all check check-references results figures report manuscript supplement submission clean

help:
	@echo "make check            tables, citations and personal data, and the functions on simulated data"
	@echo "make check-references resolve every DOI against Crossref again (needs the network)"
	@echo "make results          effect sizes, in output/ (seconds)"
	@echo "make figures          the five figures, as PDF and PNG, in figures/"
	@echo "make report           article in HTML, in docs/html/"
	@echo "make manuscript       article in Word for the journal, in docs/word/"
	@echo "make supplement       supplementary material in PDF, in docs/pdf/"
	@echo "make submission       everything the journal asks to upload, in docs/submission/nbr/"
	@echo "make all              check, results, figures, report, manuscript, supplement and submission"
	@echo "make clean            delete everything that can be regenerated"

all: check results figures report manuscript supplement submission

# The functions are tested on simulated data and need no extraction table, so
# the first of these runs for a reader who only wants to audit the code
check:
	$(RSCRIPT) R/check-functions.R
	$(RSCRIPT) R/check-data.R
	$(RSCRIPT) R/check-pii.R

check-references:
	$(RSCRIPT) R/check-references.R

results: $(RESULTS)

figures: $(FIGURES)

report: docs/html/manuscript.html

manuscript: docs/word/manuscript.docx

supplement: docs/pdf/supplement.pdf

submission: docs/submission/nbr/manuscript.docx

$(RESULTS): R/1-effect-sizes.R $(LIB) data/blockade_extraction.csv data/correlations_extraction.csv
	$(RSCRIPT) R/1-effect-sizes.R

$(FIGURES): R/2-figures.R R/_figures.R $(LIB) $(RESULTS) data/sa_node_kinetics.csv data/prevalence_counts.csv
	$(RSCRIPT) R/2-figures.R

docs/html/manuscript.html: manuscript/manuscript.qmd manuscript/misc/ref.bib R/_figures.R $(LIB) $(RESULTS) $(DATA)
	$(QUARTO) render manuscript --to html

docs/word/manuscript.docx: manuscript/manuscript.qmd manuscript/misc/ref.bib R/_figures.R $(LIB) $(RESULTS) $(DATA)
	$(QUARTO) render manuscript --to docx --output-dir ../docs/word

# Typeset with the Typst engine Quarto bundles, so it needs no LaTeX
docs/pdf/supplement.pdf: manuscript/supplement.qmd manuscript/misc/ref.bib $(LIB) $(RESULTS) $(DATA)
	$(QUARTO) render manuscript/supplement.qmd
	@mkdir -p docs/pdf
	@mv manuscript/supplement.pdf $@

# Every file the journal uploads, collected and numbered by R/3-submission.R
docs/submission/nbr/manuscript.docx: R/3-submission.R $(SUBMISSION_SRC) $(FIGURES) \
                                     docs/word/manuscript.docx docs/pdf/supplement.pdf
	$(RSCRIPT) R/3-submission.R

clean:
	rm -rf docs output figures manuscript/_freeze manuscript/.quarto manuscript/supplement.pdf
