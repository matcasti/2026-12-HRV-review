# Sympathetic influence does not live in the variance

A critical review of the sympathetic interpretation of heart rate variability measured at rest, with everything needed to reproduce it.

**Thesis.** At rest the sympathetic influence on the RR interval resides in the first moment of the series, its level, and not in the second, its dispersion. Since every HRV index is location invariant, the error is not one of band interpretation but one of model specification.

The article is written in English and lives in full in `manuscript/manuscript.qmd`.

## Repository structure

| Path | Contents |
|:-----|:---------|
| `data/` | The extraction tables, edited by hand. They are the dataset and the asset of the project, and the `README.md` there is their dictionary |
| `data-raw/` | How those rows were obtained: search protocol, literal queries, search log. No data |
| `R/` | Shared functions and figure builders, three numbered scripts and four checks |
| `output/` | Effect sizes and the count of independent studies (CSV). Regenerated |
| `figures/` | The five figures of the main text, as vector PDF and as PNG. Regenerated |
| `manuscript/` | `manuscript.qmd`, `supplement.qmd`, `misc/` (bibliography and citation style), `submission/` (the sources of each journal package) and the Word template |
| `docs/` | Rendered documents, one directory per format. Regenerated |

The flow runs one way, `data/` → `R/` → `output/` and `figures/` → `manuscript/` → `docs/`. What gets edited lives in `data/`, `R/` and `manuscript/`; everything else is regenerated and is not versioned.

## What makes it verifiable

Five rules, each enforced by a check rather than by discipline.

1. **No figure is ever read for a number.** A study whose values exist only in a plot goes to `data/unretrieved_studies.csv` with the datum it is missing, not into the dataset.
2. **Every row declares where it was read.** `source_location` gives the table or section, `doi` gives the article, and `R/check-data.R` fails if either is absent. The supplement prints each row with the citation of its source, joined through that same identifier.
3. **Every reference says what was read of it.** `[TC]` full text, `[R]` abstract only, `[S]` neither. Everything else in an entry is generated from Crossref metadata, and `R/check-references.R` resolves every identifier in the bibliography again and compares. That check is what found two identifiers pointing at a different article altogether.
4. **Flags are columns, not filters.** A problematic row is marked and kept, so a reader sees what was excluded and why.
5. **No pooled estimate across outcomes that are not the same quantity.** A threshold of five independent studies per subgroup was fixed in the protocol before searching, and `output/study_counts.csv` states which subgroups reach it. Three of them do, and no pooled estimate is published all the same, because the outcomes mix units, band limits and centres that cannot be averaged. The departure is declared in the article.

Percentages quoted in the article are computed from the tables at render time, never typed, so a correction to a row reaches the prose. A handful of pre and post figures are written out in the prose, where the sentence needs the quantity itself rather than its change; `R/check-data.R` matches each of those pairs against a row of the extraction, and does the same for every mean written out with its dispersion, so neither kind can go stale either. The few that are right and have no row of their own are named in that script with their sources.

## How to reproduce

Everything runs from the root of the repository. The checks need nothing beyond what is versioned here:

```bash
make check
```

That tests the functions on simulated data, verifies the tables, the citations and the verification markers, and looks for personal data in the versioned files. To rebuild everything, which takes under a minute:

```bash
make all
```

`make help` lists every target. `make check-references` is the only one that needs the network, because it queries Crossref.

| To do this | Run | Output |
|:---|:---|:---|
| Checks that need no network | `make check` | |
| Resolve every DOI against Crossref again | `make check-references` | `output/reference-check.csv` |
| Effect sizes | `make results` | `output/` |
| The five figures | `make figures` | `figures/` |
| Article in HTML, with code and tables | `make report` | `docs/html/manuscript.html` |
| Article in Word for the journal | `make manuscript` | `docs/word/` |
| Supplementary material, one PDF | `make supplement` | `docs/pdf/supplement.pdf` |
| Everything the journal asks to upload | `make submission` | `docs/submission/nbr/` |
| Delete everything regenerable | `make clean` | |

Without `make`, run the scripts in `R/` in the order its README gives, then `quarto render manuscript` and `quarto render manuscript/supplement.qmd`. Seeds are fixed, so the figures come out identical on each run with the same versions.

## Requirements

R, [Quarto](https://quarto.org) 1.11 or newer and GNU Make (the version macOS ships is enough). No LaTeX: the supplement is typeset with the Typst engine Quarto already bundles. The versions the article was built with:

| Package | Version | Package | Version |
|:--------|:--------|:--------|:--------|
| data.table | 1.18.6.1 | here | 1.0.2 |
| ggplot2 | 4.0.5 | knitr | 1.52 |
| patchwork | 1.3.2 | rmarkdown | 2.32 |
| ragg | 1.6.0 | jsonlite | 2.0.0 |

```r
install.packages(c("data.table", "ggplot2", "patchwork", "ragg", "here", "knitr", "rmarkdown", "jsonlite"))
```

Nothing depends on those exact versions. The whole pipeline, checks and renders included, also builds on R 4.3.3 with data.table 1.14, ggplot2 3.4 and knitr 1.45.

## For coauthors

Work in branches, one per section or per task.

```bash
git checkout -b section/discussion
# edit the corresponding section of manuscript/manuscript.qmd
quarto preview manuscript
```

Before pushing, and before opening a pull request, run `make check`. If you correct a figure in an extraction table, say so in the commit message with the digital object identifier and the table of the original article. That traceability is the asset of this project.

## Status

Being prepared for Neuroscience & Biobehavioral Reviews, as a Review Article. The package is built by `make submission` from the sources in `manuscript/submission/nbr/`, whose `README.md` says what goes where and what is still the author's to write.

The manuscript and the submission package are complete and await submission. Fifteen full texts were obtained on 23 December 2026 and are extracted, so the three articles that could have changed a conclusion have all been read. What is still missing is listed in `data/unretrieved_studies.csv`: nine entries read in full that contribute no extractable row, each with the reason, and four not read, of which only Bari et al. 2021 belongs to a live stream. The supplement lists every work read in abstract only or not read at all. Both decisions that were open to the author rather than to the data are settled in the article: no pooled estimate is published, declared as a departure from the protocol, and the claim to novelty is narrowed by the precedents the discussion lists, the 1997 committee report among them.

## Licence and citation

Two licences, one for each kind of material. To cite the code and the data, see `CITATION.cff`.

- **Manuscript, figures, extraction tables and search material**, which is to say `manuscript/`, `data/`, `data-raw/` and `docs/`: Creative Commons Attribution 4.0 International. See `LICENSE-CC-BY-4.0.md`.
- **Code**, which is to say `R/`, the `Makefile` and the render configuration: MIT. See `LICENSE`.
