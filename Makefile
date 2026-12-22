# ==============================================================================
# Sympathetic influence does not live in the variance -- rebuilds all that can be
# rebuilt.  `make help`.
#
#   data-raw/    extraction tables, edited by hand (never written by the code)
#   docs/html/   <- make html        article in HTML (text, tables, figures, code)
#   docs/word/   <- make docx        article in Word for the journal
#   docs/pdf/    <- make supplement  supplementary material in one PDF, via Typst
#                <- make pdf         article in PDF, via LaTeX
# Each format goes to its own output directory.
#
# Figures and the derivatives in data/ are computed inside the documents at
# render time. Works with GNU Make 3.81 (the macOS version) and later.
# ==============================================================================

RSCRIPT ?= Rscript
QUARTO  ?= quarto
SRC     := manuscript

.DEFAULT_GOAL := help
.PHONY: help all tools check html docx supplement pdf preview clean

help:  ## list the targets
	@echo "Critical review of HRV and sympathetic activity -- targets:"
	@echo "  make all         checks, article in HTML and in Word, supplement in PDF"
	@echo "  make check       integrity of the extraction tables and search for personal data"
	@echo "  make html        article in HTML                  -> docs/html/paper.html"
	@echo "  make docx        article in Word (template in manuscript/templates/ref.docx) -> docs/word/"
	@echo "  make supplement  supplementary material, one PDF  -> docs/pdf/supplement.pdf"
	@echo "  make pdf         article in PDF via LaTeX (needs TinyTeX: quarto install tinytex) -> docs/pdf/"
	@echo "  make preview     live preview while editing"
	@echo "  make clean       delete the rendered output and the regenerable derivatives"
	@echo "  make tools       check that R, Quarto and the R packages are installed"

all: tools check html docx supplement  ## everything that does not need LaTeX

tools:  ## R, Quarto and the R packages
	@command -v $(RSCRIPT) >/dev/null || { echo "Rscript not found (R >= 4.3 required)"; exit 1; }
	@command -v $(QUARTO)  >/dev/null || { echo "quarto not found"; exit 1; }
	@$(RSCRIPT) -e 'miss <- setdiff(c("data.table","ggplot2","patchwork","ragg","here","knitr","rmarkdown"), rownames(installed.packages())); if (length(miss)) { cat("Missing R packages:", miss, "\n"); quit(status = 1) }'

check:  ## every datum with a source and a DOI, no broken keys, no personal data in versioned files
	$(RSCRIPT) R/04-check-data.R
	$(RSCRIPT) R/05-check-pii.R

html: check  ## article in HTML
	$(QUARTO) render $(SRC) --to html

docx: check  ## article in Word for the journal
	$(QUARTO) render $(SRC) --to docx --output-dir ../docs/word

supplement: check  ## supplementary material in one PDF, typeset with Typst
	$(QUARTO) render $(SRC)/supplement.qmd
	@mkdir -p docs/pdf
	@mv $(SRC)/supplement.pdf docs/pdf/supplement.pdf
	@echo "docs/pdf/supplement.pdf"

pdf: check  ## article in PDF via LaTeX
	$(QUARTO) render $(SRC) --to pdf --output-dir ../docs/pdf

preview:
	$(QUARTO) preview $(SRC) --to html

clean:  ## none of this is versioned
	rm -rf docs/html docs/word docs/pdf $(SRC)/_freeze $(SRC)/.quarto $(SRC)/supplement.pdf
	find data -type f ! -name README.md -delete
