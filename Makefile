# ==============================================================================
# El simpatico no vive en la varianza -- rehace todo lo que se puede rehacer.   `make help`.
#
#   data/raw/      tablas de extraccion, editadas a mano (nunca las escribe el codigo)
#   _output/html/  <- make html   libro HTML (texto, tablas, figuras y codigo)
#   _output/word/  <- make docx   manuscrito Word para la revista
#   _output/pdf/   <- make pdf    PDF via LaTeX
# Cada formato va a su carpeta: Quarto limpia la carpeta de salida en cada render de un libro.
#
# Las figuras y data/derived/ se calculan dentro de los capitulos al renderizar.
# Funciona con GNU Make 3.81 (la version de macOS) y posteriores.
# ==============================================================================

RSCRIPT ?= Rscript
QUARTO  ?= quarto

.DEFAULT_GOAL := help
.PHONY: help all tools check html docx pdf preview clean

help:  ## lista los objetivos
	@echo "Revision critica HRV y actividad simpatica -- objetivos:"
	@echo "  make all      verificaciones, libro HTML y manuscrito Word"
	@echo "  make check    integridad de las tablas de extraccion y busqueda de datos personales"
	@echo "  make html     libro HTML                      -> _output/html/index.html"
	@echo "  make docx     manuscrito Word (plantilla en templates/ref.docx) -> _output/word/"
	@echo "  make pdf      PDF via LaTeX (requiere TinyTeX: quarto install tinytex) -> _output/pdf/"
	@echo "  make preview  vista en vivo mientras se edita"
	@echo "  make clean    borra _output/, _freeze/ y los derivados regenerables"
	@echo "  make tools    revisa que R, Quarto y los paquetes esten instalados"

all: tools check html docx  ## todo lo que no requiere LaTeX

tools:  ## R, Quarto y paquetes de R
	@command -v $(RSCRIPT) >/dev/null || { echo "Rscript no encontrado (se requiere R >= 4.3)"; exit 1; }
	@command -v $(QUARTO)  >/dev/null || { echo "quarto no encontrado"; exit 1; }
	@$(RSCRIPT) -e 'miss <- setdiff(c("data.table","ggplot2","ragg","here","knitr","rmarkdown"), rownames(installed.packages())); if (length(miss)) { cat("Faltan paquetes de R:", miss, "\n"); quit(status = 1) }'

check:  ## datos con fuente y DOI, sin claves rotas; sin datos personales en archivos versionados
	$(RSCRIPT) scripts/check-data.R
	$(RSCRIPT) scripts/check-pii.R

html: check  ## libro HTML
	$(QUARTO) render --to html --output-dir _output/html

docx: check  ## manuscrito Word para la revista
	$(QUARTO) render --to docx --output-dir _output/word

pdf: check  ## PDF via LaTeX
	$(QUARTO) render --to pdf --output-dir _output/pdf

preview:
	$(QUARTO) preview --to html

clean:  ## nada de esto esta versionado
	rm -rf _output _freeze .quarto
	find figures data/derived -type f ! -name .gitkeep -delete
