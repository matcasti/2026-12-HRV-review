# Code

The files run in this order and each one does a single thing.

| File | What it does |
| --- | --- |
| `00-setup.R` | Packages, project paths, the palette and the figure themes |
| `01-load-data.R` | Reads the tables in `data-raw/`. Nothing writes to that directory |
| `02-effect-sizes.R` | Log response ratios, delta method variances and Fisher z |
| `03-figures.R` | The five figure constructors of the main text. Each returns a ggplot object |
| `04-check-data.R` | Integrity of the extraction tables and of the citations |
| `05-check-pii.R` | Looks for personal data in the versioned files |
| `utils.R` | Small pure helpers: dispersion, ratio formatting, CV² |

The article and the supplementary material load the first five with `source()` at render time, so there is no need to run them by hand. The two checks run on their own with `make check`.
