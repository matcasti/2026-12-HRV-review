# Extraction tables

These tables are the dataset of the review and the asset of this repository. They are edited by hand and no script writes to them: everything else in the project is derived from them and regenerated.

Every figure traces back to the table or section of an article through `source_location`, and to the article itself through `doi`. `R/check-data.R` verifies that no row lacks either, and `R/check-references.R` resolves every one of those identifiers against Crossref again. The supplement prints each row with the citation of the work it was read in, joined through that same `doi`.

`data-raw/` records how the rows were obtained: the search protocol, the literal queries and a log of what was run and when. It holds no data, because no raw export exists: a reading of an article is the rawest form these figures have.

A correction is made by editing the CSV, never by a script, and its commit message states the digital object identifier and the table of the original article.

## Files

| File | One row is |
| --- | --- |
| `blockade_extraction.csv` | One pre/post comparison within a blockade or denervation study |
| `correlations_extraction.csv` | One reported correlation between an HRV index and a reference measure |
| `sa_node_kinetics.csv` | One published parameter of the frequency response of the sinoatrial node |
| `prevalence_counts.csv` | One year of one literal PubMed query |
| `prevalence_examples.csv` | One audited article that reads a resting index as sympathetic |
| `risk_of_bias.csv` | One blockade study, across the five prespecified domains |
| `unretrieved_studies.csv` | One work that meets the criteria and contributes no extracted row, whether or not its full text was read |

## blockade_extraction.csv

One row per pre/post comparison within a study.

| Column | What it holds |
| --- | --- |
| `study_id` | Unique key: study, band and intervention |
| `author`, `year`, `n`, `species`, `posture` | Identification and design |
| `stratum` | `pharmacological`, `surgical_denervation` or `denervated_then_blocked`. Only the first enters the main synthesis |
| `intervention` | `muscarinic`, `beta`, `double`, `ganglionic`, `bilateral_vagotomy`, `ganglionated_plexi_ablation`, `cardiac_transplantation`, `placebo`, `central_sympatholytic` (clonidine lowers sympathetic outflow upstream rather than blocking the effector, so it is not a comparable blockade and is described separately) |
| `drug_dose` | Drug and dose exactly as the article reports them |
| `outcome`, `band`, `units` | Outcome, spectral band and units. `undeclared` where the article does not state them. `ln_ms2` marks power published as the natural logarithm of the variance |
| `scale` | The scale `mean_*` and `disp_*` are on: `identity` (the figure is the power) or `log` (the figure is already its logarithm). It decides how the effect size is computed; see `R/_functions.R` |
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
| `verification_status` | `primary` or `secondary`. The sympathetic figures are `primary`: they are read from the original article (Berger, Saul and Cohen 1989, p. H147). The vagal cut-off stays `secondary`, because the article gives it only in a figure and states that it depends on the operating point |

## prevalence_counts.csv and prevalence_examples.csv

Raw search-result counts with the literal query and the date, and the verified articles with the DOI checked on the article page. The counts are **not** screened records.

| Column | What it holds |
| --- | --- |
| `query` | The query as it was typed into PubMed, quotation marks and field tags included |
| `filter` | The date filter applied to it, or `none` |
| `total_shown` | Records the interface reported for the query as a whole |
| `year`, `annual_count` | One year of that query and its count for that year |
| `database`, `consulted_on` | Where and when it was run |
| `field` | Field of the example article, as its journal places it |
| `index`, `interpretation` | The index the example reports and the sympathetic reading given to it |
| `recording_condition` | Recording condition stated by the example article |

## risk_of_bias.csv

Five prespecified domains, chosen because each can reverse the conclusion: respiratory control, postural control, randomisation of blockade order, verification of completeness and selective reporting of bands.

## unretrieved_studies.csv

Studies that meet the criteria and contribute no extracted row, with the reason and the priority. A priority of `closed` means the full text was read and holds no datum this review can use, so the worklist for anyone with institutional access is the rest of the rows.
