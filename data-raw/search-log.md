# Search log

| Date | Stream | What was done | Result |
| --- | --- | --- | --- |
| 2026-12-07 | 1 | Search and extraction of blockade and denervation studies | 3 muscarinic studies with extractable data; 18 unretrieved |
| 2026-12-07 | 2 | Search and extraction of correlations with direct measures | 6 studies with a coefficient; no prior meta-analysis of the question |
| 2026-12-07 | 3 | SA node kinetics and direct measures | Corner figures obtained from a secondary source; primary inaccessible |
| 2026-12-07 | 4 | Prevalence audit 2020 to 2026 | 21 verified examples; PubMed counts not triangulated |
| 2026-12-07 | Novelty | Adversarial check with 51 queries | Claim partly eroded; see `queries-novelty.txt` |

## Awaiting institutional access

See `unretrieved_studies.csv`, ordered by priority. The first four can change conclusions.

## Update of 2026-12-18

| Date | Stream | What was done | Result |
| --- | --- | --- | --- |
| 2026-12-18 | 1 and 2 | Fresh attempt at the four highest-priority studies | None opened: Jokkel 1995, Zaza and Lombardi 2001 and Berntson 1997 have no accessible version; Tygesen 2001 confirmed behind a paywall, with no abstract |
| 2026-12-18 | 1 | Side finding while searching for Berntson 1997 | Cacioppo et al. 1994 (*Psychophysiology* 31:586) is open and carries blockade data. Candidate fourth independent muscarinic study. Figures **unverified** |
| 2026-12-18 | 2 and 4 | Search updated since 7 December | No new studies with resting HRV and a simultaneous direct measure. One 2026 article reviewed and dropped as a prevalence example: it reads the sympathetic claim into standing, not rest |

### Cacioppo et al. 1994: what is needed before it can be used

*Psychophysiology* 31:586-598, open PDF on the laboratory site. Ten subjects, seated, atropine 2 mg, metoprolol 14 mg and double blockade. The outcome is the natural logarithm of the variance of the respiratory band, not spectral power, so the post/pre ratio comes out as `exp(HF_post - HF_pre)` and does not fit the current `outcome` column without declaring that transformation. The dispersion is SEM.

The figures were read from an automatic text extraction of the PDF that warned of misaligned columns in one of the two tables. Under the traceability rule they do not enter `blockade_extraction.csv` until they are read in the PDF. If confirmed, they would be the fourth independent muscarinic study, with the synthesis threshold set at five.

### Result of the Cacioppo 1994 check

The HF cells were read twice, in separate queries, and matched both
times: Table 1 (post-infusion baseline) gives 6.68 (0.30) saline, 1.08 (0.27)
atropine, 7.08 (0.40) metoprolol and 1.61 (0.24) double; Table 2 (means by
posture and blockade), seated column, gives 6.58 (0.35), 1.11 (0.23), 7.08
(0.34) and 1.73 (0.20). The seated column of Table 2 was extracted because it is
a steady three-minute seated recording, which is what the rest criterion asks
for; the posture of the post-infusion baseline is not declared.

The study enters as the fourth independent muscarinic study of the
pharmacological stratum, with three caveats recorded in the extraction file. The
first: the figures come from the text layer of the PDF, not from the printed
copy, and are flagged `text_layer_only_pending_print_check`. The second: the
seated/standing assignment in Table 2 is inferred from the row order, because the
rows carry no explicit label. The third: the control is the saline day, not a
pre-drug measurement on the same day, which already appears in `flag`.

With the study included, the range of muscarinic suppression in LF and HF does
not change (97.1 % to 99.9 %): suppression by atropine is 99.6 %, inside the
existing range. Metoprolol raises HF power by 64.9 %, also inside the range. The
prespecified threshold of five studies is still unmet, so no pooled estimator is
published.

### Tracing the primary source of the sympathetic corner

Berger, Saul and Cohen (1989, *Am J Physiol* 256:H142-H152) is the source
Quigley et al. 2024 attributes the corner frequencies to. The full text is still
unretrieved: the APS keeps it behind a paywall and the DOI link returns an error.
The abstract was read, and it confirms three things: the sinoatrial node responds
as a low-pass filter to fluctuations of both branches; for sympathetic ones the
corner is far lower than for vagal ones; and the sympathetic path carries a pure
delay of about 1.7 s. The abstract adds that the filter characteristics depend on
the mean level of tone.

Consequences for the extraction. The sympathetic delay of 1.7 s moves from
`secondary` to `primary`, because it appears in the abstract of the primary
source and not only in the guideline that cites it. A `corner_frequency_ordering`
row was added with the ordering of the two corners, also `primary`. The numeric
intervals (0.01 to 0.02 Hz and 0.12 to 0.15 Hz) remain `secondary` and the
Berger 1989 entry stays on the unretrieved list, with the gap narrowed to those
two figures.

Berger's doctoral thesis (MIT, 1987) was also reviewed, available in full text,
but the available copy does not include the results chapter on the transfer
functions, so it cannot be used to check the intervals.

### Cacioppo 1994 methods, read for the risk of bias

Thirteen healthy young women took part, undergraduates, mean age 22.5 years
(SEM 0.8); two withdrew because of adverse effects of atropine and one had
technical problems, so ten completed, which is the n of the extraction. The order
of the drug days was counterbalanced across days and subjects. Respiration was
measured with a strain-gauge respirometer, unpaced. The intrinsic cardiac period
was derived from the double blockade condition. Each posture, seated and
standing, was recorded for three minutes after half a minute of settling.

Two consequences. The first: the methods independently confirm that Table 2
contrasts a seated three-minute recording with a standing one, which is what the
extraction of the seated column rests on; what still rests on the row order is
which of the two columns is which. The second: the sample is entirely female, so
the agenda section's claim that there are "almost no women" was false and was
corrected. The real gap is that no study compares the two sexes within one
sample, and that the sex composition of the other studies was not extracted.

### The three articles that were blocking the concurrent validity section

Baumert et al. 2009 (*Am J Physiol Heart Circ Physiol* 297:H674-H679) was located
in abstract through SAHMRI's institutional repository. The result supports the
section's conclusion rather than threatening it: in 27 subjects (8 healthy, 12
with depression, 7 with panic disorder) there are no group differences in HRV or
in cardiac noradrenaline spillover, and the standard indices do not correlate
with spillover. Only two symbolic dynamics measures are associated, and
marginally: r = -0.37 (p = 0.05) and r = 0.34 (p = 0.06). The authors conclude
that most indices reflect vagal activity. The three rows enter the correlation
extraction with `meets_rest_criterion = UNCLEAR`, because the abstract does not
declare the posture, and with n = 27 pending confirmation in the full text, which
is still behind a paywall.

Kienzle et al. 1992 (*Am J Cardiol* 69(8):761-767, PMID 1546651) has no available
abstract; the exact citation was confirmed and nothing more. Tygesen et al. 2001
is unchanged: no abstract and behind Elsevier's paywall. Those two remain the
section's risk of bias.

## 18 December, the Maki et al. 2023 review and a fifth blockade study

Searching for open blockade studies in PMC turned up the integrative review by
Maki, Goodyke, Rasmussen and Bronas (*J Cardiovasc Nurs*, PMC10684820): nineteen
studies of pharmacological manipulation from 2002 to 2022, eleven in humans and
eight in rodents, out of 3371 initial results. Two consequences.

The first is that its conclusion matches this review's and predates it: LF power
should not be read as direct sympathetic modulation and the LF/HF ratio is not
sympathovagal balance. It is cited in @sec-discussion as a sixth precedent that
narrows the claim.

The second is that its table of included studies is a candidate list this review
did not have. None of the eleven human studies it names was in the extraction
table. Each was checked against the repository and recorded in
`unretrieved_studies.csv` with what is missing from each and why it could not be
retrieved. Several are peripheral oral antimuscarinics (oxybutynin, tolterodine)
or report only normalised units, so they are no use for the power ratio even if
retrieved.

One of that list could be retrieved. Castiglioni, Parati, Di Rienzo, Carabalona,
Cividjian and Quintin, *J Physiol* 589(2):355-369 (PMC3043538), is open access
and tabulates VLF, LF, HF and the standard deviation of RR supine under atropine
40 µg/kg, propranolol 200 µg/kg and clonidine 6 µg/kg, in nine healthy male
physicians. Table 1 is in **medians with the standard error of the median**, not
means, so the `center` column was added to the extraction: the ratio stands as a
description and the study enters neither the count of four nor any pooled
estimate. The direction is usable and it strengthens the argument of
@sec-blockade: atropine suppresses 99.3 % of LF and 99.8 % of HF, while
propranolol **raises** LF by 34.7 % and HF by 147.5 %.

The same article carries the datum least favourable to the proposition: clonidine
lowers LF by 48.4 %. It is extracted with
`intervention = central_sympatholytic` and declared in @sec-blockade and
@sec-limitations rather than omitted.

The journal year for Castiglioni was taken from PMC's citation line, which prints
2010 as the online year; volume 589(2) corresponds to 2011 and is cited as such.
The same for Maki, which PMC dates to 2023 with issue 39(1). doi.org,
api.crossref.org and the Europe PMC REST service are out of reach from here, so
neither year could be confirmed against Crossref.

## 18 December, trying the same move on the correlation arm

The route that worked for blockade was to find reviews and mine their table of
included studies, so the same was tried for correlations between HRV indices and
direct measures of sympathetic activity. It yielded nothing. The most recent
systematic review that turned up, Ooi et al., *Biomed Eng Online* 23:23 (2024),
PMC10880234, reviews nineteen studies of non-invasive autonomic function in
hypertension, but relates the indices to arterial stiffness and intima-media
thickness, not to microneurography or noradrenaline spillover. Its three HRV
studies are no use. Recorded so the search is not repeated with the same words.

## 18 December, exact references for the eleven candidates

The reference list of Maki et al. 2023 was read so the candidates would not be
recorded by surname and year alone. Ten of the eleven now carry journal, volume,
page and DOI in `unretrieved_studies.csv`; the eleventh, Silva et al. 2009, was
cut off in the excerpt and still has no complete reference.

Correction to an earlier note: three of the candidates are not behind a publisher
but open access, Karmakar et al. 2011 (*Biomed Eng Online* 10:17), Miyabara et
al. 2017 (*Front Physiol* 8:10) and Tan et al. 2009 (*J Physiol* 587:3929), but
none publishes spectral power: the first reports SD1 and SD2 of the Poincaré
plot, the second symbolic measures in rats and the third fractal properties. So
they cannot enter the power ratio and their `blocked_by` field was corrected, so
as not to attribute to the publisher what is a matter of outcome.

The two that do report absolute power are still behind a publisher: Bolea et al.
2014 in IEEE Xplore and Schiffers et al. 2010 in Springer.

## The two PDFs the author obtained: one extracted, one closed

**Date:** 18 December 2026.
**Why:** two of the eleven candidates from the Maki review were behind a paywall
and could not be retrieved from here. The author downloaded them and passed them
on.

**Schiffers et al. 2010** (*World J Urol* 28(5):651-656). Extracted: 15 rows,
three parallel arms of ten healthy young women (placebo, tolterodine ER 4 mg,
tolterodine ER 8 mg), ten-minute supine ECG before and four hours after the dose.
Table 1 comes in medians with the interquartile range, so the rows carry
`center = median` and `disp_type = IQR`, with the width Q3 − Q1 in the dispersion
column; they enter neither the count of k nor the published ranges. At 8 mg HF
falls 72.7 % and LF rises 42.9 %, and the LF/HF ratio the article itself reports
goes from 0.9 to 2.9 (p = 0.007). The placebo arm falls on its own by between
14.9 % and 36.4 % over the same four hours: the caveat is declared in the
blockade section. Flags: peripheral oral antimuscarinic, not intravenous
atropine; parallel groups, not crossover; entirely female sample.

**Bolea et al. 2014** (IEEE EMBC 2014:3252-5). Read in full, **not extractable**.
Its only table compares two constructed conditions, supine with propranolol
against standing with atropine, in medians with quartiles and dimensionless
units; the control versus blockade values are only in figure 3, and the rule
against reading figures off plots leaves it out of the data. Its row in
`unretrieved_studies.csv` is closed with `blocked_by = "figures only; the
paper was read"`. The text is used in the blockade section: parasympathetic
blockade significantly reduced LF and HF power while sympathetic blockade changed
only one of the entropies, and the authors read normalised LF as a sympathetic
marker because it came out lower after propranolol than after atropine, a
comparison between two drugs, not against control, on a ratio whose denominator
atropine destroys.

**Left for him:** nothing from these two. The remaining nine candidates from the
Maki list are still unretrieved.

## Miyabara et al. 2017: read in full, closed for the same reason as Bolea

**Date:** 18 December 2026.
**Why:** its row said "open access but reports no spectral power", yet the
abstract announced that "the VLF component was selected", so the row and the
abstract contradicted each other. It was worth opening.

**What it has.** Five blockades in awake, unrestrained Sprague-Dawley rats, six
per group, with a femoral vein catheter: methylatropine 0.5 mg/kg, metoprolol
1 mg/kg, the combination, prazosin 1 mg/kg and hexamethonium 10 mg/kg. Thirty
minutes of baseline and sixty of follow-up to the peak of the effect. It measures
classic indices (meanNN, cvNN, RMSSD, VLF, LF, HF) and symbolic dynamics
indices (FWSHANNON, POLVAR3).

**Why it is not extractable.** Its table 1 only defines the parameters and their
units. Its table 2 publishes directions of change as symbols (++, +, 0, −, −−),
not figures. The values are in figure 2. Same situation as Bolea: read in full,
closed for the data. Row updated to `priority = closed`.

**What it does contribute, and it goes to the formal argument.** VLF power falls
under all five blockades, muscarinic, β1, both, α1 and ganglionic, and the text
says so five separate times, once per drug, besides the table. A variability
index that falls whichever branch is withdrawn is not indexing a branch. The
pattern reappears in another species and in non-linear indices, which is exactly
what the location invariance argument predicts.

**Handle this article with care.** It has internal contradictions: the text says
metoprolol did not significantly alter mean HR while the table and the discussion
say it lowered it; it says prazosin lowered HR while the discussion says it
raised it; and it describes POLVAR3 as "strongly decreased" under double blockade
while the table marks it as an increase. So the manuscript relies on VLF alone,
which is corroborated separately, and declares the contradiction rather than
ignoring it.

## Silva et al. 2009: the missing reference, and it is open access

**Date:** 18 December 2026.
**Why:** it was the only candidate from the Maki list with neither journal nor
DOI in `unretrieved_studies.csv`. The reference could not be matched to the
review's list.

**What it is.** Silva GJJ, Ushizima MR, Lessa PS, Cardoso L, Drager LF, Atala MM,
Consolim-Colombo FM, Lopes HF, Cestari IA, Krieger JE, Krieger EM. *Critical
analysis of autoregressive and fast Fourier transform markers of cardiovascular
variability in rats and humans*. Braz J Med Biol Res 2009;42(4):386-396,
doi 10.1590/S0100-879X2009000400012, PMID 19330268. **On SciELO, open access**,
not behind a paywall: the row was misclassified.

**How it was found.** By searching for the protocol (methylatropine plus
propranolol in rat) instead of the surname. The identifier
S0100-879X2009000400012 that came up in the results fixed journal, year and
issue, and a second search narrowed to scielo.br gave the article.

**Why it is not extractable.** Its tables 3 and 5 are published as images, so the
figures by band cannot be read as text. The text does give the contrasts. Row
closed with `blocked_by = "tables published as images; the paper was read"`.

**What it contributes, and it goes to the blockade and limitations sections.** In
awake Wistar rats, eight per group: the **absolute** power of LF and HF did not
change under methylatropine or under propranolol (p = 0.363 and p = 0.150, by AR
and by FFT), although methylatropine did shorten the pulse interval. **Normalised
HF**, by contrast, rose under propranolol (p < 0.001) and fell under
methylatropine, and LF/HF rose after methylatropine by FFT while staying
unchanged by AR. The authors put the overall disagreement between the two methods
at 43 %.

It is the only case in the corpus where absolute power does not fall under
muscarinic blockade, so it runs against the blockade section and is declared in
the limitations; with n = 8 the study has little power to detect the suppression.
At the same time it is the cleanest support for the ratio argument: in the same
recording, the normalised quantity moves and the absolute one does not.

**Pending:** the five remaining candidates (Elstad 2011, Cysarz 2015, Akbari
2014, Fazeli 2019, Beckers 2006) are still behind a paywall.

## Clemson et al. 2022: the best table in the corpus, and it came from no list

**Date:** 18 December 2026.
**How it turned up:** while searching for open copies of Elstad 2011. Among the
results an article in Frontiers in Network Physiology appeared twice that was on
no earlier list. It was opened out of curiosity and turned out to be a blockade
study.

**What it is.** Clemson PT, Hoag JB, Cooke WH, Eckberg DL, Stefanovska A. *Beyond
the baroreflex*. Front Netw Physiol 2022;2:891604,
doi 10.3389/fnetp.2022.891604. Open access. Seven healthy volunteers (six male),
29.4 ± 2.3 years, saline, atropine 0.04 mg/kg iv, propranolol 0.2 mg/kg iv and
double blockade; five minutes of spontaneous breathing and five of breathing
paced at 15 per minute.

**What table 1 holds** (medians with the 75th and 25th percentiles, spontaneous
breathing), total RR interval power in ms²:

| Condition | Median |
| --- | --- |
| Saline 1 | 2153 |
| Saline 2 (another day) | 2241 |
| Atropine | 14 |
| Propranolol | 4647 |
| Double blockade | 11 |

That is: −99.3 % under atropine, **+115.8 % under propranolol**, −99.5 % under
double blockade, and +4.1 % between the two saline controls. The second control
is what makes the first interpretable: the measurement is stable between days, so
the rise under propranolol is not drift. And double blockade at 11 ms² against
atropine alone at 14 says that, once the vagus is withdrawn, withdrawing the
sympathetic branch as well changes nothing more.

**Extracted:** four `CLE22-*` rows, `center = median`, `disp_type = IQR` with the
width of the percentiles. It does not change k, because the `center == "mean"`
filters exclude it from the count. A risk of bias row was added.

**Limits declared in the blockade section:** with n = 7 and median statistics the
article marks as significant only the difference between atropine and propranolol
and that of double blockade against saline, not the fall or the rise separately;
and it publishes total power, without decomposing into bands. The posture is not
declared in the article, so the row carries `posture = not_reported`.

**What this changes.** The abstract said beta blockade raises power "by up to
77 %"; it now adds that in one study with medians propranolol doubles it. And the
manuscript can no longer say that all eleven Maki candidates remain unretrieved:
one extracted, three read and closed, two with no spectral power, five behind a
paywall.

**Note on paywalls.** Among the results for Elstad 2011 a copy of the PDF
uploaded to a laboratory site appeared. It was not downloaded: going around the
paywall through a third-party copy is not appropriate. The five that remain are
the ones the author can download through the UMAG library, as he did with the two
earlier ones.

## The citations missing from the concurrent validity section

**Date:** 18 December 2026.
**What was found.** The concurrent validity section named five studies in prose,
Sayegh, Moak, Rahman, Notarius and Goldstein, without citing them; only Baumert
carried a citation. These are verifiable claims a reviewer would ask to see
referenced. Four already had a key in the bibliography and now use it. Moak 2007
did not: it was verified in PMC2204059 and added (Heart Rhythm
2007;4(12):1523-1529, doi 10.1016/j.hrthm.2007.07.019, PMID 17997358).

The other seven studies of the correlation arm (Asghar, Bari, DeBeck, Kingwell,
Marchi, Pagani, Valenza) appear only in the extraction table, which carries their
DOIs, and are not named in prose, so they need no key.

## A strong finding that still cannot be cited

**Date:** 18 December 2026.
**What it is.** "Heart rate variability and muscle sympathetic nerve activity
response to acute stress: the effect of breathing", Am J Physiol Regul Integr
Comp Physiol, doi 10.1152/ajpregu.00246.2009, PMID 20410469, PMC5017870. Twelve
healthy men semi-supine, with peroneal MSNA and ECG recorded continuously.

**The datum.** At rest, controlling respiration **lowered LF power** (in ms² and
in normalised units, p = 0.01 and p = 0.04) while **MSNA did not change**. Same
subjects, same recording, at the same time. It is a direct dissociation: the
index moves with respiration and the real sympathetic traffic does not. It
reports no resting correlations, so it adds no row to the correlation arm, but
the contrast is worth having in the concurrent validity section.

**Why it is not in the text yet.** The author list could not be verified. The
publisher's page refused the download, PubMed returns an empty page through
WebFetch, and the PMC copy that can be reached carries no front matter or author
section; only the acknowledgement (Hubenig, Hartley) and the funding note
(M. K. Stickland). The project does not invent references, so the finding is
recorded here and enters the concurrent validity section when someone with
library access confirms the authors. The DOI and the PMID are already in hand.

## 18 Dec 2026, the six PDFs the author sent

The five studies still behind a paywall, plus one from the correlation arm whose
author list was missing, arrived as PDFs sent by the author. All six were read in
full.

**Cysarz et al. 2015, *Physiol Meas* 36:643. Extracted.** A reanalysis of the
Pagani and Montano atropine protocol, ten healthy young adults, two bolus doses:
2 and 15 µg/kg. Table 1 publishes medians with quartiles of RR, SDNN, ln(LF),
ln(HF) and ln(LF/HF) for rest and both doses. Six new rows, three per dose, on a
logarithmic scale as with Cacioppo. At the high dose LF power is divided by 133
and HF by 469. At the low dose, which is vagomimetic, LF falls significantly
while HF does not move. It reports no posture and respiration was spontaneous.
Its unretrieved row was removed, because an extracted study is no longer
unretrieved.

**Beckers et al. 2006, *Clin Exp Pharmacol Physiol* 33:431. Extracted, and it is
the most serious objection in the corpus.** Thirteen male Wistar rats, three
blockades each with its own baseline: propranolol 4 mg/kg, phentolamine 10 mg/kg
and atropine sulphate 1 mg/kg, all intravenous. Table 2 publishes means with
standard deviation of the absolute power in ms², a detail almost no human study
gives. Twelve new rows. Cholinergic blockade reproduces the human pattern, but
propranolol **reduces** LF power by 69.9 % significantly, the reverse of the
human case. It is the first animal study of the pharmacological stratum, so the
count of independent studies is now made by intervention and by species: counted
together, the muscarinic subgroup would have appeared to reach the threshold of
five by mixing one rat with four humans. The blockade section gains a part on the
rat, the generalisation section narrows the extrapolation and the limitations
declare the objection.

**Akbari et al. 2014, *Clin Auton Res* 24:167. Extracted.** Eight healthy young
men, crossover and double blind, oral oxybutynin 2.5, 5 and 10 mg against
placebo, supine HRV every half hour for two hours. It publishes no absolute
spectral power, as its row said, but it does publish SDNN in ms with medians and
quartiles, which the row did not record. Two new rows, the 10 mg dose and the
placebo. SDNN rises in all four arms over the two hours, with no dose-response
order, so the study measures the drift of supine rest and not the drug. It enters
the manuscript as an argument about design.

**Fazeli et al. 2019, *J Pediatr Urol* 15:642.e1. Extracted with reservations.**
Ten children with overactive bladder, a median of 11.8 weeks of oral oxybutynin,
a before-and-after cohort with no control arm. The summary table publishes HF and
total power in ms²/Hz with medians and interquartile range. Two new rows. HF
falls 19.7 % (p = 0.047) and total power does not change. A paediatric sample,
chronic dosing and no control: all three reservations are in the row flags.

**Elstad et al. 2011, *J Hypertens* 29:1327. Read in full, not extractable.** Ten
healthy subjects supine, propranolol 0.2 mg/kg and then atropine 0.04 mg/kg.
Table 2 publishes RR LF power as a Wilcoxon median with a 96 % confidence
interval: 21 units of 10⁻⁴ s² at rest, 0 after double blockade, with an interval
of 0 to 0. At the article's rounding the quantity disappears, so there is no
ratio to compute and the row does not enter the data. The datum does enter the
text as the floor of the effect. Its unretrieved row is closed with the reason.

**DeBeck et al. 2010, *Am J Physiol Regul Integr Comp Physiol* 299:R80. Authors
verified.** It was already in the correlation arm with one row; what was missing
was the author list, which no accessible search engine returned. They are DeBeck,
Petersen, Jones and Stickland. With the key now in the bibliography, the
concurrent validity section can at last write the finding that matters: pacing
respiration at twenty cycles per minute did not alter MSNA and yet lowered
normalised LF significantly, and the authors themselves recommend caution in
using it as a sympathetic marker.

That leaves twenty-four rows in the unretrieved file and no study from the
original Maki batch still behind a paywall.

## 22 December 2026, broadening the literature and auditing the bibliography

**Why:** the review rested on a corpus assembled around four narrow streams, so
it cited the primary evidence it extracted and little of the field that evidence
sits in. Two things were done: every reference already in the bibliography was
checked against Crossref, and the corpus was widened on five fronts.

### The audit of the existing bibliography

Each entry with a DOI was resolved through the Crossref REST API and its author
list, title, journal, volume, pages and year compared with the stored record.
**Two DOIs pointed at a different article altogether and seven titles did not
match the DOI they were attached to.** The two wrong DOIs:

| Key | Stored DOI resolved to | Correct DOI |
| --- | --- | --- |
| `cacioppo1994` | "Two separate frontal components in the N1 wave…", *Psychophysiology* 31:611-615 | `10.1111/j.1469-8986.1994.tb02351.x` (31:586-598) |
| `zhang2002` | "Voltage- and cation-dependent inactivation of L-type Ca2+…", *J Physiol* 541:731-740 | `10.1113/jphysiol.2001.013398` (543:337-348) |

The seven titles that were paraphrases rather than the published title were
`carter2026`, `fontolliet2018`, `milovanovic2026`, `niewinski2025`,
`notarius1999`, `yuda2026` and the `malik2019` entry, which carried the DOI of
the *rebuttal* rather than of the CrossTalk proposal (`10.1113/jp277500`).
Eight entries had no DOI at all; seven of them were found and verified.
`kawadasugimachi2015` is dated 2016 by the publisher, matching volume 66.

**The remedy was structural rather than a list of corrections.** The whole
bibliography is now *generated* from Crossref metadata by a script, so that no
author, title, journal, volume, page or year in `references.bib` is typed by
hand. Only the verification markers `[TC]`, `[R]` and `[S]` and the explanatory
notes are written by a person. Two entries carry no DOI and say why in their
note: `bieberle2001`, which is not indexed, and for which the indexed German
companion `bieberle2001bmt` was added so the precedent is checkable.

One item needs the author's own confirmation: the bioRxiv record for `state2026`
gives the second author as **Diego** Mabe-Castro, while the entry said Matías.
The deposited record was followed.

### The five fronts the corpus was widened on

Fifty-seven references were added, each verified by DOI before being cited, and
the `nocite` block was removed because every entry in the bibliography is now
cited in the prose.

1. **Where the sympathetic reading came from**, so the critique names its target:
   Akselrod 1981, Pomeranz 1985, Pagani 1986, Malliani 1991 and the 1996 Task
   Force standard. Pagani 1986 was already in the extraction table with its DOI
   but had no bibliography entry.
2. **The criticism that was already made with the same method**: Jokkel 1995,
   Houle and Billman 1999, Goldberger 1994, 1999 and 2001, Ahmed 1994,
   Eckberg 1997 with the Malliani reply, and the 2006 Point:Counterpoint.
3. **The direct-measure and effector-bandwidth front**, which is where the two
   findings below came from: Hopf 1995, Skyschally 1996, Martelli 2014 with the
   letter and the reply, Jardine 2002, Kollai 1994, Esler 1990, Grassi 2009,
   and for the band itself de Boer 1987, Julien 2006 and 2019, Ang and
   Marina 2020, Saul 1989 and 1991, Mullen 1997 and Xiao 2005.
4. **The rate-dependence and node-biophysics line**: de Geus 2019, van Roon 2016,
   Jose 1970, Opthof 2000, D'Souza 2014, Lakatta 2010.
5. **The state of the art in 2024 to 2026**: Sassi 2015, Catai 2020,
   Shaffer 2017, Karemaker 2020 and 2022, Ajijola 2025, and from 2026 itself
   Banerjee, Ghazzal, Sinichi and Grossman, and Bigalke.

### The two findings worth separating out

**Hopf, Skyschally, Heusch and Peters 1995** (*Anesthesiology* 82:609-619,
doi 10.1097/00000542-199503000-00002). Ten subjects, preganglionic cardiac
sympathetic blockade by segmental thoracic epidural anaesthesia, sensory block
C6-T6. **Supine, LF and HF power were unchanged.** During tilt the blockade
attenuated the heart rate rise and lowered LF/HF. A human sympathetic blockade
that uses no receptor antagonist, so it closes the escape route that a drug may
act somewhere other than the effector. Read in abstract; the pre/post table was
not extracted, so it enters as prose and not as data.

**Martelli, Silvani, McAllen, May and Ramchandra 2014** (*Am J Physiol Heart
Circ Physiol* 307:H1005-H1012, doi 10.1152/ajpheart.00361.2014). Conscious
sheep, **direct recording of cardiac sympathetic nerve activity** by the
preparation of Jardine et al. 2002, in health and in pacing-induced heart
failure. LF power of HRV correlated with neither the cardiac sympathetic traffic
nor baroreflex sensitivity, and **the heart period itself outperformed it in
tracking the sympathetic traffic**. This is the thesis of the review obtained
independently, ten years earlier, with the nerve in hand: the first moment
carries the signal and the second does not. The published exchange that followed
(Pellegrino and Schiller 2015, and the authors' reply) is cited with it, so a
reader meets the objection inside the article. Species limits are declared, as
for the rat.

### A numerical inconsistency found in the kinetic parameters

Preparing the bandwidth figure exposed a contradiction between two rows of
`sa_node_kinetics.csv` that both come from the same secondary source: a vagal
corner of 0.12 to 0.15 Hz and a vagal gain of 80 % of direct current retained at
0.5 Hz. Under the first-order low-pass form the same literature assigns to the
vagal branch, that corner implies 23 % to 29 % at 0.5 Hz, not 80 %. Both rows
are kept with their `secondary` status, the figure plots the corners and omits
the 80 %, and the inconsistency is now declared as a third traceability warning
in the main text and in the supplement. It does not touch the argument, which
rests on the separation between the two corners, and that separation is
confirmed in the abstract of the primary source.

### Still open

The three full texts that could change a verdict are unchanged: Tygesen 2001 and
Kienzle 1992 for the correlation arm, and Zaza and Lombardi 2001, which now has
a verified DOI (`10.1016/s0008-6363(01)00240-1`) and is cited as the nearest
statement of this review's position from inside the opposing tradition, still at
`[S]`. Berntson et al. 1997 likewise now has a verified DOI and remains unread
in full. Hopf 1995 and Martelli 2014 were read in abstract only; neither
contributes a row to the extraction tables.

## 22 December 2026, second round: auditing what the markers claimed

**Why:** the bibliography had been regenerated from Crossref earlier the same
day, and regenerating it dropped the `note` field of every entry, so the
verification markers `[TC]`, `[R]` and `[S]` that the article's integrity claim
rests on had silently disappeared from all 111 entries. Restoring them meant
deciding, entry by entry, what had actually been read. That audit is recorded
here because several markers turned out to be wrong in the version before the
regeneration, in the direction that flatters the review.

### Markers corrected downward

Restoring the markers meant deciding each one again from what is on record,
and **37 entries that had claimed `[TC]`, full text read, could not support
it**. Twenty-six are now `[R]`, abstract read, and eleven are now `[S]`, not
read at all. The final counts are **[TC] 55, [R] 50, [S] 20** across 125
entries, every one of them marked.

The drift is almost entirely the expansion of the same morning rather than the
original corpus: of the 37, only Berger 1989 and Baumert 2009 belonged to the
53 entries the review began the day with, and both had already described
themselves as abstract-only in the body of their note while carrying `[TC]` at
the front of it. The other 35 were added that morning from abstracts, and 21
of them carried the self-contradictory marker `[TC resumen]`, full text and
abstract at once, which is how the inconsistency went unnoticed.

The eleven demoted to `[S]` are the ones where no abstract exists to read:
Skyschally 1996, the Pellegrino letter and the Martelli reply, the 1996 Task
Force standard, the Eckberg critique and the Malliani reply to it, Julien 2019,
van Roon 2016, Opthof 2000, Parati 2006 and Banerjee 2026. Each is now cited
for what its record and its title establish, and for nothing more.

### Fourteen works cited in prose or in data with no entry at all

`R/check-data.R` was extended to require that every entry be cited and every
citation have an entry, and it immediately found fourteen works that the
article named in prose, or whose rows sat in an extraction table, with no
bibliography entry of their own: Kviesulaitis 2017, Alcayaga 2018, Asghar 2017,
Marchi 2016, Pagani 1997, Bari 2021, Kingwell 1994, Valenza 2020, Tygesen 2001,
Kienzle 1992, Taylor 1998, Eckberg and Kuusela 2005, Piccirillo 2009 and
Bootsma 2003. All fourteen were resolved through Crossref and added, and the
supplement now prints each extraction row beside the citation of the work it
was read in, joined through the DOI stored in the row.

### Three claims the audit changed

1. **Two wrong DOIs were still in the extraction tables.** The audit of the
   bibliography earlier in the day had corrected `cacioppo1994` and `zhang2002`
   in `references.bib` but not in `blockade_extraction.csv`, which still
   pointed at the N1-wave paper and at the L-type calcium channel paper. Seven
   rows were corrected.
2. **A reference that does not exist.** The limitations section counted "three
   full texts" not obtained and listed Zaza and Lombardi 2001 twice, once in
   *Cardiovascular Research* and once in *Europace*. There is no Europace paper
   by those authors in that year; the count is two.
3. **Two abstracts that were obtainable after all.** Kienzle 1992, previously
   recorded as having no abstract, reports HRV related negatively to muscle
   sympathetic nerve activity in 23 patients with heart failure. Taylor 2001
   reports that beta blockade enhances respiratory sinus arrhythmia at every
   frequency, which is the mechanism behind the direction the blockade section
   reports. Both are now used in the text, and both full texts remain
   unretrieved.

Two sample sizes were checked against the coefficients their own articles
publish. Asghar 2017 states 15 participants in the abstract and 14 in the
results, while its four pairs of r and p agree only with 11 observations.
Marchi 2016 has seven subjects, and its coefficient agrees with about 35
observations, which is the five tilt angles pooled. Both are recorded in the
note of their entries rather than silently used.

### The check that replaces the audit

The audit itself is now a script, `R/check-references.R`, which resolves all
123 identifiers against Crossref again and compares the stored first author,
year and title with the deposited record. It reports 123 of 123 matching. A
second script, `R/check-functions.R`, tests the effect-size functions on
simulated data whose answer is known in advance and reads no extraction table,
so the computations can be audited by a reader who does not have the data.

## 23 December 2026, hunting the full texts that were still missing

Every entry in `data/unretrieved_studies.csv` was taken through the legal open
access routes in turn: Unpaywall and OpenAlex location records, PubMed Central,
Europe PMC, publisher free versions, and institutional or author repositories.
No source outside those routes was used.

### Two full texts obtained

1. **Zaza and Lombardi 2001**, the closest precedent on the node as a
   transducer, was found as an author copy mirrored on Zenodo (record
   14481831) and read in full. Oxford University Press offers it to
   subscribers only. It is an editorial built on a numerical model of the
   pacemaker potential, so it publishes no table from which a row could be
   taken, and its entry is now closed on that ground rather than on
   inaccessibility. Three claims from it are now used in the text: the
   intrinsic rate dependence of SDNN, CVNN, pNN50, total variance and the
   absolute power of both bands, against the rate independence of the
   normalised indices and of the LF to HF ratio; the agreement between the
   slope the model predicts, 0.16 ms of SDNN per 10 beats per minute, and the
   0.17 ms per 10 beats per minute that Tsuji and colleagues measured in the
   Framingham cohort; and the zatebradine example, in which a blocker of the
   funny current raised SDNN and baroreflex sensitivity with the LF to HF
   ratio unchanged. The paper reaches the opposite practical conclusion from
   this review, recommending the normalised indices precisely because they are
   free of the rate dependence, and the discussion now states that inversion.
2. **Koh et al. 1994** was read in full from the scanned PDF in PubMed Central
   (PMC1160339), which the earlier log recorded as serving the abstract only.
   The pre and post atropine powers are published only in three dimensional
   figures, so the study still yields no extraction row and its entry is closed
   for the reason Bolea, Miyabara and Silva were closed, namely figures only.
   What the running text does publish is usable in prose.

### What the publishers' own domains did

The American Physiological Society, Wiley, the American Heart Association and
Elsevier all served a bot verification page to the browser used here rather
than the article, so Baumert 2009, Berntson 1997, Taylor 1998, Kingwell 1994,
Pagani 1997, Berger 1989, Pomeranz 1985, Randall 1991, Jokkel 1995, Kienzle
1992 and Tygesen 2001 remain unretrieved. OpenAlex reports no open location
for any of them. The institutional repositories that hold the Melbourne and
Bologna records of Martelli 2014 expose metadata without a file, the Adelaide
repository that holds Baumert 2009 was returning a server error, and the
Amsterdam record of Berntson 1997 links only to the publisher.

Tygesen 2001 deserves a note of its own. PubMed record 11377364 confirms that
no abstract was published, so nothing of its result is known beyond the title,
and the correlational arm cannot use it even descriptively. It stays at the
top of the priority list.

### The sweep that closes the question for now

The sixteen entries still open were put to Europe PMC in two queries, by digital
object identifier and, for the three that had none recorded, by PubMed
identifier. Europe PMC indexes PubMed Central and the open repositories
together, so one answer settles whether a legal full text exists. All sixteen
come back with `isOpenAccess` N, `inPMC` N and `hasPDF` N. There is no open
version of any of them, and the remaining routes are the library and the
authors.

Three records were corrected in passing. Craft and Schwartz 1995 has the
identifier 10.1152/ajpheart.1995.268.4.h1441. Warren and colleagues 1997 has
10.1152/ajpregu.1997.273.2.r495, and its published title places the recording
during exercise. Bernardi and colleagues 1990 has 10.1093/cvr/24.12.969, and
its title places the recording during submaximal dynamic exercise in
transplanted and intact hearts. The last two therefore need their eligibility
at rest checked against the full text before anything is extracted from them.

## 23 December 2026: fifteen full texts supplied

Mati obtained fifteen of the sixteen remaining full texts through a university
library and supplied them directly. They are Jokkel 1995, Pomeranz 1985, Randall
1991, Berger 1989, Berntson 1997, Taylor 1998, Taylor 2001, Craft 1995, Warren
1997, Bernardi 1990, Kingwell 1994, Kienzle 1992, Tygesen 2001, Baumert 2009 and
Martelli 2014. Each was read in full. Every figure quoted in the manuscript was
read from the text layer of the article or, where the scan carried no text
layer, from the rendered page, and no number was read off a graph. Berntson 1997
is an image-only scan and was read page by page.

What each one yielded:

- Jokkel 1995: supine LF 1,458 ± 960 to 86 ± 122 ms² under atropine, n = 16.
  Extracted.
- Taylor 1998: Tables 2, 3 and 4 give VLF, LF and respiratory band power under
  atropine, atenolol and double blockade, each session against its own saline
  control, n = 10. Nine rows extracted.
- Taylor 2001: Table 2 gives respiratory band power under atenolol and double
  blockade at increasing and at constant tidal volume, n = 10. Four rows.
- Craft 1995: the Results give atropine alone on supine HF during metronome
  breathing, n = 11 young and 10 old, and Table 3 gives double blockade in both
  age groups and both breathing conditions. Twelve rows. The older group's
  77.6 % fall is a floor effect, its baseline being 0.584 (beats/min)². Table 2's
  footnote gives n = 9 for the older atropine subgroup against ten in the text;
  the text was followed and the discrepancy noted.
- Warren 1997: the exercise protocol carries a Rest column, so the resting rows
  are eligible. Three rows, in undeclared units, with the placebo day as the
  comparator. Esmolol lowers resting respiratory band power, which is the one
  newly extracted result that runs against the asymmetry.
- Randall 1991: six conscious dogs, means with standard deviations, so the
  dispersion and the n that the secondary citation lacked are now on record.
  Three rows. Its LF band is 0.003 to 0.09 Hz and is not the human band.
- Bernardi 1990: eligible at rest from the seated baseline. No measurable LF
  component in six transplant recipients against 56 ± 4 % of the shared power in
  nine sedentary controls, and RR variance 15.0 ± 2.3 against 4,132 ± 1,371 ms².
  Two rows in the surgical stratum, flagged as an unpaired control group.
- Pomeranz 1985: publishes percentage change with the standard error of the mean
  and no post blockade means, so it cannot be extracted. Its Table 1 and its
  prose disagree on the standing atropine fall, 79 % against 72 %. Prose only.
  *Corrected on 24 December 2026:* they do not disagree. The table was read again
  on the page image, not its text layer, and gives 72 %, as the prose does.
- Berger 1989: the sympathetic corner frequency of 0.01 to 0.02 Hz, the 1.7 s
  delay, the phase slope near 600 degrees per Hz and the 0.15 Hz limit are on
  page H147 and are now primary in the kinetics table. The vagal corner is given
  only as a family of curves and stays attributed to the secondary source.
- Berntson 1997: a committee report with no primary data, and the most important
  of the fifteen. It already states that LF power and the LF to HF ratio cannot
  be used as indices of cardiac sympathetic control, on pages 637, 640 and 641,
  citing the same evidence this review assembles. The claim to novelty was
  narrowed accordingly.
- Kingwell 1994: no relation between LF power and cardiac noradrenaline
  spillover in sixteen subjects, stated in the Results and drawn in Figure 5
  with no coefficient published. Two rows carrying a null and no value.
- Kienzle 1992: coefficients against muscle sympathetic nerve activity and
  noradrenaline, all negative. Eight rows. The recording is 24 to 48 h
  ambulatory, so they fail the resting criterion.
- Tygesen 2001: of sixteen coefficients, only the standing LF to HF ratio is
  significant, at r = 0.81 and p = 0.0003. Eight rows.
- Baumert 2009: Table 3 gives fourteen coefficients against cardiac noradrenaline
  spillover in 27 subjects, none significant, after twenty minutes of supine
  rest. Fourteen rows.
- Martelli 2014: full text confirms the prose already written. Sheep, so it
  enters no correlational row.

Still unread: Bari and colleagues 2021, 10.1109/embc46164.2021.9630873, a
conference communication reached only in abstract. A head-up tilt protocol does
not meet the resting criterion, so it is not expected to bear on the conclusion.

One metadata note. The Crossref record for Bernardi 1990 could not be fetched
while this entry was first written, so its bibliographic fields were taken from
the article's own first page. They have since been checked against the Crossref
record and match on author, year, journal, title, volume, issue and pages.
