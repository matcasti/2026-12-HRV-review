# El simpático no vive en la varianza

Revisión crítica sobre la interpretación simpática de la variabilidad de la frecuencia cardíaca medida en reposo, con todo el material para reproducirla.

**Tesis.** En reposo la influencia simpática sobre el intervalo RR reside en el primer momento de la serie, su nivel, y no en el segundo, su dispersión. Como todo índice de HRV es invariante a la locación, el error no es de interpretación de bandas sino de especificación del modelo.

El artículo se escribe en inglés y vive completo en `manuscript/paper.qmd`.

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

Verifica los datos, busca datos personales en los archivos versionados, y renderiza el artículo en HTML y en Word en `docs/html/` y `docs/word/`. `make help` lista todos los objetivos:

| Para hacer esto | Corre | Salida |
|---|---|---|
| Revisar las tablas de extracción, las citas y los datos personales | `make check` | |
| Artículo en HTML (texto, tablas, figuras y código) | `make html` | `docs/html/paper.html` |
| Manuscrito Word para la revista | `make docx` | `docs/word/` |
| PDF vía LaTeX | `make pdf` | `docs/pdf/` |
| Vista en vivo mientras se edita | `make preview` | |
| Borrar todo lo regenerable | `make clean` | |

Sin `make`: `Rscript R/04-check-data.R`, `Rscript R/05-check-pii.R` y `quarto render manuscript --to html --output-dir ../docs/html`. Las figuras y los derivados de `data/` se calculan dentro del artículo al renderizar; `freeze: auto` reutiliza los chunks que no cambiaron.

## Estructura

En la raíz hay cinco carpetas, y cada una tiene su propio README.

```
├── README.md  LICENSE  Makefile  DESCRIPTION
│
├── R/                       Código numerado: setup, carga, tamaños de efecto,
│                            figuras y las dos verificaciones
├── manuscript/              El artículo y todo lo que necesita para renderizarse
│   ├── paper.qmd            El texto completo, en inglés, en un solo archivo
│   ├── appendix/            Las dos síntesis cuantitativas, material suplementario
│   ├── references.bib       Bibliografía con marcador de verificación
│   ├── templates/           Plantilla de estilos del Word
│   └── _quarto.yml          Configuración del render
├── data-raw/                Tablas de extracción. Solo lectura
│   └── search/              Protocolo, consultas literales, bitácora
├── data/                    Salidas calculadas. Regenerables, no se versionan
└── docs/                    Artículo renderizado, una carpeta por formato
```

El flujo va en un solo sentido: `data-raw/` → `R/` → `manuscript/` → `docs/`. Lo que se edita está en `data-raw/`, `R/` y `manuscript/`; `docs/` y `data/` se regeneran.

## Reglas que sostienen la reproducibilidad

1. **`data-raw/` es de solo lectura.** Ningún script escribe ahí. Una corrección se hace editando el CSV a mano, con la fuente en `source_location`.
2. **Ninguna cifra se lee de una figura.** Un estudio con valores solo en gráficos va a `unretrieved_studies.csv`.
3. **Los porcentajes se calculan en el código**, nunca se copian de un artículo que no los enuncia.
4. **Las banderas son columnas, no filtros.** Una fila problemática se marca y se conserva.
5. **Ningún estimador combinado sin cinco estudios independientes.** Umbral fijado en el protocolo antes de buscar.

## Para coautores

Trabajo por ramas, una por sección o por tarea:

```bash
git checkout -b seccion/discusion
# editar la sección correspondiente de manuscript/paper.qmd
make preview
git commit -am "Discusión: confrontar Castiglioni 2025"
```

Antes de abrir un pull request, correr `make check`: valida que cada fila de extracción tenga fuente, que toda cita del texto exista en `manuscript/references.bib` y que ningún archivo versionado tenga datos personales.

Si corriges una cifra de una tabla de extracción, indícalo en el mensaje del commit con el DOI y la tabla del artículo original. Esa trazabilidad es el activo del proyecto.

## Estado

Borrador de trabajo. Lo que falta antes de someter está en `data-raw/unretrieved_studies.csv`, ordenado por prioridad: los cuatro primeros pueden cambiar conclusiones.

## Licencia

Texto y datos bajo CC BY 4.0. Código bajo MIT; ver `LICENSE`.
