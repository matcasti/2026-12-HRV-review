# El simpático no vive en la varianza

Revisión crítica sobre la interpretación simpática de la variabilidad de la frecuencia cardíaca medida en reposo, con todo el material para reproducirla.

**Tesis.** En reposo la influencia simpática sobre el intervalo RR reside en el primer momento de la serie, su nivel, y no en el segundo, su dispersión. Como todo índice de HRV es invariante a la locación, el error no es de interpretación de bandas sino de especificación del modelo.

El artículo se escribe en inglés y vive completo en `paper.qmd`.

## Requisitos

- R ≥ 4.3 con `data.table`, `ggplot2`, `ragg`, `here`, `knitr` y `rmarkdown`. Opcional: `metafor`.
- [Quarto](https://quarto.org) ≥ 1.4 (probado con 1.7).
- GNU Make (la versión que trae macOS basta). Opcional: todo corre también sin él.
- Solo para el PDF: LaTeX (`quarto install tinytex`). El HTML y el Word no lo necesitan.

`make tools` revisa que todo esté instalado.

```r
install.packages(c("data.table", "ggplot2", "ragg", "here", "knitr", "rmarkdown"))
```

## Reproducir

Todo se corre desde la raíz del repositorio.

```bash
make all
```

Verifica los datos, busca datos personales en los archivos versionados, y renderiza el artículo en HTML y en Word en `_output/html/` y `_output/word/`. `make help` lista todos los objetivos:

| Para hacer esto | Corre | Salida |
|---|---|---|
| Revisar las tablas de extracción, las citas y los datos personales | `make check` | |
| Artículo en HTML (texto, tablas, figuras y código) | `make html` | `_output/html/paper.html` |
| Manuscrito Word para la revista | `make docx` | `_output/word/` |
| PDF vía LaTeX | `make pdf` | `_output/pdf/` |
| Vista en vivo mientras se edita | `make preview` | |
| Borrar todo lo regenerable | `make clean` | |

Sin `make`: `Rscript scripts/check-data.R`, `Rscript scripts/check-pii.R` y `quarto render --to html --output-dir _output/html`. Las figuras y `data/derived/` se calculan dentro del artículo al renderizar; `freeze: auto` reutiliza los chunks que no cambiaron.

## Estructura

```
├── README.md  LICENSE  Makefile  DESCRIPTION  _quarto.yml
│
├── paper.qmd                El artículo completo, en inglés, en un solo archivo
├── analysis/                Las dos síntesis cuantitativas, material suplementario
├── R/                       Módulos: setup, carga, tamaños de efecto, figuras
├── data/raw/                Tablas de extracción. Solo lectura
├── data/derived/            Salidas calculadas. Regenerables, no se versionan
├── search/                  Protocolo, consultas literales, bitácora
├── bib/references.bib       Bibliografía con marcador de verificación
├── templates/ref.docx       Plantilla de estilos del Word
├── figures/                 Figuras generadas. No se versionan
└── scripts/                 Verificación de datos y citas, y de datos personales
```

El flujo va en un solo sentido: `data/raw/` → `R/` → `paper.qmd` → `_output/`. Lo que se edita está en `data/raw/`, `R/`, `paper.qmd`, `analysis/` y `bib/`; `_output/`, `figures/` y `data/derived/` se regeneran.

## Reglas que sostienen la reproducibilidad

1. **`data/raw/` es de solo lectura.** Ningún script escribe ahí. Una corrección se hace editando el CSV a mano, con la fuente en `source_location`.
2. **Ninguna cifra se lee de una figura.** Un estudio con valores solo en gráficos va a `unretrieved_studies.csv`.
3. **Los porcentajes se calculan en el código**, nunca se copian de un artículo que no los enuncia.
4. **Las banderas son columnas, no filtros.** Una fila problemática se marca y se conserva.
5. **Ningún estimador combinado sin cinco estudios independientes.** Umbral fijado en el protocolo antes de buscar.

## Para coautores

Trabajo por ramas, una por sección o por tarea:

```bash
git checkout -b seccion/discusion
# editar la sección correspondiente de paper.qmd
make preview
git commit -am "Discusión: confrontar Castiglioni 2025"
```

Antes de abrir un pull request, correr `make check`: valida que cada fila de extracción tenga fuente, que toda cita del texto exista en `bib/references.bib` y que ningún archivo versionado tenga datos personales.

Si corriges una cifra de una tabla de extracción, indícalo en el mensaje del commit con el DOI y la tabla del artículo original. Esa trazabilidad es el activo del proyecto.

## Estado

Borrador de trabajo. Lo que falta antes de someter está en `data/raw/unretrieved_studies.csv`, ordenado por prioridad: los cuatro primeros pueden cambiar conclusiones.

## Licencia

Texto y datos bajo CC BY 4.0. Código bajo MIT; ver `LICENSE`.
