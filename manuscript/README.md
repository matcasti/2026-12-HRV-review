# Manuscript

`paper.qmd` is the full text, in English and in a single file. `supplement.qmd` is the supplementary material, also in a single file, and it renders to one PDF with the Typst engine that Quarto bundles, so it needs no LaTeX. Its three sections follow the order in which the article invokes them:

| Section | Content |
| --- | --- |
| 1 | Autonomic blockade extraction, effect sizes and risk of bias |
| 2 | Correlation extraction, Fisher transformation and the count of independent units |
| 3 | Search protocol, sinoatrial node kinetics, prevalence audit and unretrieved studies |

The main text keeps the argument and the five figures, which are built by `R/03-figures.R`: what the argument claims, the blockade ratios, the bandwidth of the two branches, the reported correlations and the prevalence counts. Every extraction and audit table lives in the supplement.

`references.bib` is the bibliography, and `templates/` holds the Word styles and the Vancouver citation style, which is kept in the repository so that a render needs no network.

The Quarto configuration lives here, in `_quarto.yml`, so the article is rendered with `make html` from the root, or with `quarto render manuscript`.
