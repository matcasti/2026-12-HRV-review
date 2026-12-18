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

None to date. Future deviations are recorded here with their date and reason.
