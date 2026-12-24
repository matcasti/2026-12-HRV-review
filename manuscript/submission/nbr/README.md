# Submission package: Neuroscience & Biobehavioral Reviews

Everything the journal asks to be uploaded, built from source by

    make submission

which writes the whole folder to `docs/submission/nbr/`. Upload from there.
Nothing in that folder is edited by hand: the editable sources live here, in
`manuscript/submission/nbr/`, and the numbered figures, the manuscript and the
supplement are copied in by `R/3-submission.R`.

The requirements below come from the journal's guide for authors, read on
23 December 2026. Submission goes through Editorial Manager; the journal states
that it does not consider pre-submission enquiries, so the manuscript goes
straight in. Peer review is single anonymised, with at least two reviewers.

Article type: **Review Article**. The journal sets no word limit for that type
and asks only that the review be in depth and comprehensive. The body runs to
about 21,500 words with 130 references.

## What goes up, and where each piece comes from

| Uploaded as | Built from | By |
|---|---|---|
| `manuscript.docx` | `manuscript/manuscript.qmd` | `make manuscript` |
| `title-page.docx` | `title-page.qmd` | `make submission` |
| `highlights.docx` | `highlights.qmd` | `make submission` |
| `cover-letter.docx` | `cover-letter.qmd` | `make submission` |
| `Figure_1.pdf` to `Figure_5.pdf` | `R/_figures.R` | `make figures` |
| `supplement.pdf` | `manuscript/supplement.qmd` | `make supplement` |
| the competing interests file | the Elsevier tool | you, see `declarations.md` |

To change any of the text, edit the `.qmd` beside this file and run
`make submission` again. The three Word files take their styles from
`manuscript/ref.docx`, the same reference document as the manuscript, so the
package reads as one submission.

The figures go up as vector PDFs, the file type the journal recommends for
charts; the same five are copied in as PNG at 320 dpi as well, above the
journal's minimum, in case a bitmap is ever asked for. They are numbered by the
order the text calls them, which is not the order of the file names in
`figures/`, and the mapping is in `R/3-submission.R` and nowhere else:

| Uploaded as | File in `figures/` | What it shows |
|---|---|---|
| Figure_1 | `fig1-argument` | what a variability index can and cannot see |
| Figure_2 | `fig2-blockade-ratios` | the asymmetry that decides the question |
| Figure_3 | `fig4-correlations` | coefficients against each class of reference |
| Figure_4 | `fig3-kinetics` | sinoatrial node kinetics by frequency |
| Figure_5 | `fig5-prevalence` | how current the practice still is |

Captions are in the manuscript file, each with its brief title and its
description, so they travel with it.

## What the journal requires that this package settles

- Abstract of 250 words or fewer. It runs to 249, structured, with no citations
  and every abbreviation defined at first use.
- One to seven keywords: six, on the title page.
- Three to five highlights, each at most 85 characters including spaces: five,
  the longest 82.
- Numbered sections, 1, 1.1, 1.1.1: the Word output numbers them.
- An editable manuscript in a single column: Quarto writes .docx in one column.
- Tables as editable text, captioned, with no vertical rules or shading: the
  code writes the tables into the document, they are not pasted as images.
- Every reference cited in the text and the other way round, with DOIs:
  `make check` confirms 129 entries, all cited, and `make check-references`
  resolves against Crossref the 127 that carry a DOI. The two that do not are
  an unindexed journal article and one the publisher never registered, and both
  say so in their bibliography entry. The journal applies its own reference style at proof stage,
  so the Vancouver style the document carries does not have to change.
- Data availability: the repository address, in `declarations.md`, and the
  manuscript's own section 14.
- A funding statement and a declaration of competing interest in the manuscript:
  sections 15 and 16. The funding sentence is the journal's own "no specific
  grant" wording and is yours to confirm.
- A declaration of generative AI use: section 18 of the manuscript, under the
  heading Elsevier asks for and last before the references, as `declarations.md`
  section 4 records. Read it once before you submit, because it speaks in your
  name and it names the tool.

## What is yours before you submit

1. **The competing interests file**, made at declarations.elsevier.com and
   uploaded as .doc or .docx. See `declarations.md` section 1.
2. **The funding sentence.** Section 15 of the manuscript now carries the
   journal's "no specific grant" sentence; confirm it or name the funder, in
   which case `manuscript/manuscript.qmd` changes too. See `declarations.md`
   section 2.
3. **Suggested reviewers**, if you want to name any. Editorial Manager asks.
4. **Open access or subscription.** The journal is hybrid and the subscription
   route costs nothing. Only the corresponding author's affiliation counts
   toward any agreement or discount.

One thing to know rather than to do: this journal allows no authorship change
after acceptance, and before acceptance a change needs its own form signed off
by everyone. So anyone who is to be on this review has to be on it at
submission. `manuscript/misc/coauthors.md` lists what would change in the
writing.
