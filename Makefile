# ==============================================================================
# El simpatico no vive en la varianza -- rehace todo lo que se puede rehacer.   `make help`.
#
#   data-raw/    tablas de extraccion, editadas a mano (nunca las escribe el codigo)
#   docs/html/   <- make html   articulo en HTML (texto, tablas, figuras y codigo)
#   docs/word/   <- make docx   articulo en Word para la revista
#   docs/pdf/    <- make pdf    PDF via LaTeX
# Cada formato va a su carpeta de salida.
#
# Las figuras y los derivados de data/ se calculan dentro del articulo al renderizar.
# Funciona con GNU Make 3.81 (la version de macOS) y posteriores.
# ==============================================================================

RSCRIPT ?= Rscript
QUARTO  ?= quarto
SRC     := manuscript

.DEFAULT_GOAL := help
.PHONY: help all tools check html docx pdf preview clean

help:  ## lista los objetivos
	@echo "Revision critica HRV y actividad simpatica -- objetivos:"
	@echo "  make all      verificaciones, articulo en HTML y en Word"
	@echo "  make check    integridad de las tablas de extraccion y busqueda de datos personales"
	@echo "  make html     articulo en HTML                -> docs/html/paper.html"
	@echo "  make docx     articulo en Word (plantilla en manuscript/templates/ref.docx) -> docs/word/"
	@echo "  make pdf      PDF via LaTeX (requiere TinyTeX: quarto install tinytex) -> docs/pdf/"
	@echo "  make preview  vista en vivo mientras se edita"
	@echo "  make clean    borra lo renderizado y los derivados regenerables"
	@echo "  make tools    revisa que R, Quarto y los paquetes esten instalados"

all: tools check html docx  ## todo lo que no requiere LaTeX

tools:  ## R, Quarto y paquetes de R
	@command -v $(RSCRIPT) >/dev/null || { echo "Rscript no encontrado (se requiere R >= 4.3)"; exit 1; }
	@command -v $(QUARTO)  >/dev/null || { echo "quarto no encontrado"; exit 1; }
	@$(RSCRIPT) -e 'miss <- setdiff(c("data.table","ggplot2","ragg","here","knitr","rmarkdown"), rownames(installed.packages())); if (length(miss)) { cat("Faltan paquetes de R:", miss, "\n"); quit(status = 1) }'

check:  ## datos con fuente y DOI, sin claves rotas; sin datos personales en archivos versionados
	$(RSCRIPT) R/04-check-data.R
	$(RSCRIPT) R/05-check-pii.R

html: check  ## articulo en HTML
	$(QUARTO) render $(SRC) --to html

docx: check  ## articulo en Word para la revista
	$(QUARTO) render $(SRC) --to docx --output-dir ../docs/word

pdf: check  ## PDF via LaTeX
	$(QUARTO) render $(SRC) --to pdf --output-dir ../docs/pdf

preview:
	$(QUARTO) preview $(SRC) --to html

clean:  ## nada de esto esta versionado
	rm -rf docs/html docs/word docs/pdf manuscript/_freeze manuscript/.quarto
	find data -type f ! -name README.md -delete
