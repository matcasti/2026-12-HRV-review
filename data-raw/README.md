# Extraction tables

`data-raw/` is the read-only layer. No script writes to it. Every figure traces back to a table or section of an article through the `source_location` column and the `doi`.

`search/` records how those rows were obtained: the search protocol, the queries and a log of what was run and when.

## blockade_extraction.csv

One row per pre/post comparison within a study.

| Column | What it holds |
| --- | --- |
| `study_id` | Unique key: study, band and intervention |
| `author`, `year`, `n`, `species`, `posture` | Identification and design |
| `stratum` | `pharmacological`, `surgical_denervation` or `denervated_then_blocked`. Only the first enters the main synthesis |
| `intervention` | `muscarinic`, `beta`, `double`, `ganglionic`, `bilateral_vagotomy`, `ganglionated_plexi_ablation`, `placebo`, `central_sympatholytic` (clonidine lowers sympathetic outflow upstream rather than blocking the effector, so it is not a comparable blockade and is described separately) |
| `drug_dose` | Drug and dose exactly as the article reports them |
| `outcome`, `band`, `units` | Outcome, spectral band and units. `undeclared` where the article does not state them. `ln_ms2` marks power published as the natural logarithm of the variance |
| `scale` | The scale `mean_*` and `disp_*` are on: `identity` (the figure is the power) or `log` (the figure is already its logarithm). It decides how the effect size is computed; see `R/02-effect-sizes.R` |
| `center` | Centre statistic the article publishes: `mean` or `median`. A `median` row keeps its ratio as a description but stays out of every pooled estimate and is flagged `delta_unreliable`, because the delta method needs a standard deviation around a mean |
| `mean_pre`, `mean_post` | Published centre before and after blockade, of whichever type `center` declares |
| `disp_pre`, `disp_post`, `disp_type` | Dispersion and its type: `SD`, `SEM`, `SE_median`, `IQR` or `undeclared`. The code converts to SD with `sd = sem * sqrt(n)`; the rest stay `NA`, so those rows contribute no variance. With `IQR` the stored figure is the width of the interquartile range, Q3 minus Q1 |
| `source_location` | Exact table or section of the article |
| `flag` | Warnings separated by `;`: zero dispersion, undeclared units, incomplete blockade, unpaired control group, figure read only from the text layer of the PDF |

## correlations_extraction.csv

One row per reported correlation. Rows without a coefficient are kept with `r_reported = FALSE` and are never imputed.

| Column | What it holds |
| --- | --- |
| `reference_class` | `sympathetic_direct` or `baroreflex`. It defines the two arms of the comparison |
| `reference_measure` | The specific measure: MSNA, spillover, PET, MIBG, baroreflex slope |
| `meets_rest_criterion` | `TRUE`, `FALSE` or `UNCLEAR`. `FALSE` rows are excluded from the synthesis and reported separately |
| `cluster_id` | Groups rows that are not independent: same sample, same laboratory or overlapping cohorts |

## sa_node_kinetics.csv

| Column | What it holds |
| --- | --- |
| `verified_in` | Source the figure was read in |
| `primary_source_attributed` | Source that source attributes it to |
| `verification_status` | `primary` or `secondary`. The filter cut-off figures are `secondary`: the original article was not accessible |

## prevalence_counts.csv and prevalence_examples.csv

Raw search-result counts with the literal query and the date, and the verified articles with the DOI checked on the article page. The counts are **not** screened records.

## risk_of_bias.csv

Five prespecified domains, chosen because each can reverse the conclusion: respiratory control, postural control, randomisation of blockade order, verification of completeness and selective reporting of bands.

## unretrieved_studies.csv

Studies that meet the criteria but whose data could not be obtained, with the reason for the block and the priority. It is the worklist for anyone with institutional access.
