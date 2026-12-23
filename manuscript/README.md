# Manuscript

`manuscript.qmd` is the full text, in English and in a single file. `supplement.qmd` is the supplementary material, also in a single file, and it renders to one PDF with the Typst engine that Quarto bundles, so it needs no LaTeX. Its four sections follow the order in which the article invokes them:

| Section | Content |
| --- | --- |
| 1 | Autonomic blockade extraction, effect sizes and risk of bias |
| 2 | Correlation extraction, Fisher transformation and the count of independent units |
| 3 | Search protocol, sinoatrial node kinetics, prevalence audit and unretrieved studies |
| 4 | What was read of each cited work, and what remains unread |

The main text keeps the argument and the five figures, which are built by `R/_figures.R`: what the argument claims, the blockade ratios, the bandwidth of the two branches, the reported correlations and the prevalence counts. Every extraction and audit table lives in the supplement.

`misc/ref.bib` is the bibliography and `misc/vancouver.csl` the citation style, kept in the repository so a render needs no network. `ref.docx` carries the Word styles of the journal version.

Every extraction table in the supplement prints the citation of the work each row was read in, joined to the bibliography through the digital object identifier stored in the row, so a reader goes from a number in a table to the article it came from without leaving the document.

The Quarto configuration lives here, in `_quarto.yml`, so the article is rendered with `make report` from the root, or with `quarto render manuscript`.
