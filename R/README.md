# Code

The numbered scripts run in order. Everything they share lives in the two files whose name begins with an underscore, which the two documents also load at render time.

| File | What it does |
| --- | --- |
| `_functions.R` | Loading, effect sizes, filter forms, the generative model and the reader of the bibliography |
| `_figures.R` | The palette, the two themes and the five figure builders of the main text, each returning a ggplot object |
| `1-effect-sizes.R` | Writes the effect sizes and the count of independent studies to `output/` |
| `2-figures.R` | Saves the five figures to `figures/` |
| `3-submission.R` | Builds the submission package in `docs/submission/nbr/`: renders the title page, the highlights and the cover letter, and copies in the figures under the numbers the text gives them |
| `check-functions.R` | Runs the functions on simulated data whose answer is known in advance |
| `check-data.R` | Integrity of the extraction tables, of the citations and of the verification markers |
| `check-references.R` | Resolves every digital object identifier against Crossref again |
| `check-pii.R` | Looks for personal data in the files git would version |

`make check` runs the three checks that need no network, on the functions, the tables and the personal data. `make check-references` runs the fourth, which queries Crossref.

Two of those checks are the reason the repository can be audited rather than trusted. `check-functions.R` reads no extraction table at all, so a reader who has only the code can still confirm that the effect sizes are computed as the article says, including the cases the article makes a point of: that a study publishing means of logarithms is not back-transformed, that a median yields no variance, and that lowering the level of a simulated series moves no variability index. `check-references.R` compares the stored record of every reference with what the publisher deposits, which is the check that found two identifiers pointing at a different article altogether.
