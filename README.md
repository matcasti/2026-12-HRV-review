# Sympathetic influence does not live in the variance

A critical review of the sympathetic interpretation of heart rate variability measured at rest, with everything needed to reproduce it.

**Thesis.** At rest the sympathetic influence on the RR interval resides in the first moment of the series, its level, and not in the second, its dispersion. Since every HRV index is location invariant, the error is not one of band interpretation but one of model specification.

The article is written in English and lives in full in `manuscript/paper.qmd`.

## Requirements

- R ≥ 4.3 with `data.table`, `ggplot2`, `patchwork`, `ragg`, `here`, `knitr` and `rmarkdown`. Optional: `metafor`.
- [Quarto](https://quarto.org) ≥ 1.4 (tested with 1.7).
- GNU Make (the version shipped with macOS is enough). Optional, since everything also runs without it.
- For the article in PDF only: LaTeX (`quarto install tinytex`). HTML, Word and the supplementary PDF do not need it, because the supplement is typeset with the Typst engine that Quarto already bundles.

`make tools` checks that everything is installed.

```r
install.packages(c("data.table", "ggplot2", "patchwork", "ragg", "here", "knitr", "rmarkdown"))
```

## Reproducing it

Everything runs from the root of the repository.

```bash
make all
```

That verifies the data, looks for personal data in the versioned files, and renders the article in HTML and in Word, plus the supplementary material in PDF. `make help` lists every target.

| To do this | Run | Output |
|---|---|---|
| Check the extraction tables, the citations and personal data | `make check` | |
| Article in HTML (text, tables, figures and code) | `make html` | `docs/html/paper.html` |
| Article in Word for the journal | `make docx` | `docs/word/` |
| Supplementary material, one PDF | `make supplement` | `docs/pdf/supplement.pdf` |
| Article in PDF through LaTeX | `make pdf` | `docs/pdf/` |
| Live preview while editing | `make preview` | |
| Delete everything that can be regenerated | `make clean` | |

Without `make`: `Rscript R/04-check-data.R`, `Rscript R/05-check-pii.R`, `quarto render manuscript --to html` and `quarto render manuscript/supplement.qmd`. Figures and the derivatives in `data/` are computed inside the documents at render time, and `freeze: auto` reuses the chunks that did not change.

## Layout

The root holds five directories, and each one carries a README of its own.

```
├── README.md  LICENSE  Makefile  DESCRIPTION
│
├── R/                       Numbered code: setup, loading, effect sizes,
│                            figures and the two checks
├── manuscript/              The article and everything it needs to render
│   ├── paper.qmd            The full text, in English, in one file
│   ├── supplement.qmd       The supplementary material, in one file, to one PDF
│   ├── references.bib       Bibliography with a verification marker
│   ├── templates/           Word template and citation style
│   └── _quarto.yml          Render configuration
├── data-raw/                Extraction tables. Read only
│   └── search/              Protocol, literal queries, search log
├── data/                    Computed output. Regenerable, not versioned
└── docs/                    Rendered output, one directory per format
```

The flow runs one way, `data-raw/` → `R/` → `manuscript/` → `docs/`. What gets edited lives in `data-raw/`, `R/` and `manuscript/`, while `docs/` and `data/` are regenerated.

## The rules that keep it reproducible

1. **`data-raw/` is read only.** No script writes there. A correction is made by editing the CSV by hand, with the source recorded in `source_location`.
2. **No figure is ever read for a number.** A study whose values exist only in graphs goes to `unretrieved_studies.csv`.
3. **Percentages are computed in the code**, never copied from an article that does not state them.
4. **Flags are columns, not filters.** A problematic row is marked and kept.
5. **No pooled estimate below five independent studies.** The threshold was fixed in the protocol before searching.

## For coauthors

Work in branches, one per section or per task.

```bash
git checkout -b section/discussion
# edit the corresponding section of manuscript/paper.qmd
make preview
git commit -am "Discussion: confront Castiglioni 2025"
```

Before opening a pull request, run `make check`. It validates that every extraction row has a source, that every citation in the text exists in `manuscript/references.bib`, and that no versioned file carries personal data.

If you correct a figure in an extraction table, say so in the commit message with the digital object identifier and the table of the original article. That traceability is the asset of this project.

## Status

Working draft. What is still missing before submission is listed in `data-raw/unretrieved_studies.csv`, ordered by priority, and the first four could change the conclusions.

## Licence

Two licences, one for each kind of material.

- **Manuscript, figures and extraction tables**, which is to say `manuscript/`, `data-raw/` and `docs/`: Creative Commons Attribution 4.0 International. See `LICENSE-CC-BY-4.0.md`.
- **Code**, which is to say `R/`, the `Makefile` and the render configuration: MIT. See `LICENSE`.
