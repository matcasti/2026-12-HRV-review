# Where to send this review

Checked on 23 December 2026, against each journal's own guide for authors.

The manuscript stands at about 17,200 words of body text and 129 references,
plus a 23-page supplement. That length, not the subject, is what rules most
journals out.

## Takes it as it stands

**Neuroscience & Biobehavioral Reviews** (Elsevier, impact factor 8.5,
CiteScore 15.7). Publishes reviews only, and states no word count for Review
Articles, asking instead that they be in depth and comprehensive. New analyses
of already published, publicly available data are allowed where they are
essential to the narrative, which is what the two quantitative syntheses here
are. It refuses re-analyses that bring no new conceptual or theoretical
framework, and the specification-error argument is that framework. It takes no
pre-submission inquiries and asks authors to submit straight to Editorial
Manager. Hybrid, so the subscription route costs nothing. The scope is
brain-behaviour and biobehavioural health, so the framing has to say why the
field's reading of the band matters there.

**Frontiers in Physiology, Autonomic Neuroscience section**. Unsolicited
reviews, no hard length limit, but a Review costs 3,150 Swiss francs and Chile
is upper-middle income, so the fee-support discount does not apply.

## Takes it after trimming

**Autonomic Neuroscience** (Elsevier, impact factor 2.7, the journal of the
International Society for Autonomic Neuroscience). The best fit by scope: all
aspects of the autonomic nervous system, human and animal, including
physiology, pharmacology and interdisciplinary work. Review articles are
listed with no invitation required and are described as exhaustive reviews on a
topic in autonomic neuroscience, typically 8,000 words "but this is flexible".
Hybrid, with a free subscription route; optional open access is 3,650 US
dollars.

## Weaker fits

**Clinical Autonomic Research** (Springer, impact factor 3.4, the journal of
the American Autonomic Society and the European Federation of Autonomic
Societies). It says unsolicited review articles are welcome, but it prioritises
systematic reviews and meta-analyses following PRISMA, accepts traditional
narrative reviews from established experts in the field, and caps reviews at
10,000 words and 100 references. Its guide also says that contributions using
heart rate variability as the only or main outcome have very low priority
there.

**American Journal of Physiology, Heart and Circulatory Physiology**. This is
where Carter and colleagues published the 2026 guidelines on rigour and
reproducibility in HRV, which state that HRV is not appropriate as a specific
marker of cardiac sympathetic outflow, so the argument of this review is live
in that journal. But its Review, Mini-Review and Systematic Review types are
by invitation only. Perspectives is not marked that way, and is short. The way
in is a proposal to the editor, not a submission.

## Chosen, 23 December 2026

Neuroscience & Biobehavioral Reviews, as a Review Article. The submission
package is built by `make submission` from the sources in
`manuscript/submission/nbr/`, and its README lists every requirement of the
journal and what the author still has to supply. Three things about the writing
changed for it: the abstract came down to 249 words, the Word output now
numbers its sections, and the figures are also saved as vector PDFs. The
earlier 488-word structured abstract is in the history of
`manuscript/manuscript.qmd`.
