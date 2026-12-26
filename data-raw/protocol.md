# Search protocol

Fixed before any query was run. Execution date: **2026-12-07**.

## Overall question

Can heart rate variability measured at steady resting state index cardiac sympathetic activity?

## Streams, with their criteria

### Stream 1, autonomic blockade and denervation

- **Question.** What fraction of resting RR variance or spectral power survives muscarinic, beta-adrenergic, double or ganglionic blockade, and cardiac denervation?
- **Inclusion.** Beat-to-beat RR interval recording at steady rest; a blockade or denervation intervention; a variance or spectral power outcome with a mean, a dispersion measure and n. Humans and animals, any year, English or Spanish.
- **Exclusion.** No pre/post measurement; mean heart rate alone with no variability component; reviews without primary data.
- **Hard extraction exclusion.** If the article gives no numeric mean and dispersion, it does not enter the dataset. It is recorded in `unretrieved_studies.csv` with the figure or table that holds the datum. **No figure is read off a plot.**

### Stream 2, concurrent validity

- **Question.** Do resting HRV indices correlate with direct measures of sympathetic activity, and how does that compare with their correlation with baroreflex gain?
- **Inclusion.** Humans; HRV at steady supine or seated rest; at least one simultaneous reference measure (MSNA, cardiac noradrenaline spillover, PET with 18F-dopamine, MIBG, pre-ejection period) or baroreflex gain.
- **Exclusion.** Non-simultaneous measures; 24 h Holter with no steady segment; non-human studies.
- **Rule.** Null results are essential, not optional. A study reporting only a p value is recorded as such and is given no imputed coefficient.

### Stream 3, effector kinetics

- **Question.** What is the frequency response of the sinoatrial node to sympathetic versus vagal input?
- **Inclusion.** Transfer-function studies using nerve stimulation; biophysical models of the SA node; molecular mechanism studies.
- **Rule.** Every figure is recorded with the source it was verified in and with the primary source that source attributes it to, in separate columns. A figure taken from a secondary source is marked as such.

### Stream 4, prevalence audit

- **Question.** Does the sympathetic reading of resting HRV persist between 2020 and 2026?
- **Inclusion.** Empirical articles from 2020 to 2026 that measure resting HRV and explicitly interpret some index as sympathetic activity, tone or drive.
- **Exclusion.** 24 h recordings with no steady segment.
- **Rule.** The counts are raw search results, not screened records, and are reported as such with the literal query and the date.

### Adversarial novelty check

- **Aim.** To refute the claim that the identifiability argument has not been made before. Success means finding the counterexample, not confirming novelty.
- **Deliverable.** A verdict, a proximity table and the full list of queries.

## Synthesis

Prespecified: a random-effects model only if **five independent studies** are reached per subgroup. Below that threshold, a descriptive presentation with individual effects and no pooled estimator.

## Protocol deviations

- **2026-12-18 and 2026-12-22. The corpus was widened after the prespecified
  queries.** Streams 1 and 2 were searched again on 18 December, and the table
  of included studies of Maki et al. 2023 was read for candidates; on
  22 December the bibliography was widened by targeted searches. The criteria
  above decided what was extracted, but no fixed query produced those
  additions. The log records each one with its date and route, and the methods
  section of the article says so.

- **2026-12-23. No pooled estimate, although the threshold was reached.** The
  rule above made a random-effects model conditional on five independent
  studies per subgroup, and three subgroups reach it: muscarinic blockade in
  humans, beta-adrenergic blockade in humans and double blockade in humans. No
  pooled estimate is published all the same, because the outcomes of those
  studies are not the same quantity. They mix spectral density in ms²/Hz,
  integrated power in ms², power in (beats/min)², undeclared units scaled by a
  power of ten, normalised percentages and the natural logarithm of the
  variance, over band limits that differ from article to article, and several
  post-blockade means sit at or near zero. The count was written down as the
  condition that would allow pooling and it turned out to be necessary rather
  than sufficient. The reasons are set out in the manuscript and, study by
  study, in the supplement.

Future deviations are recorded here with their date and reason.
