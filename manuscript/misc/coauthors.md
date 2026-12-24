# Adding co-authors

The manuscript is written so that people can be added to the byline without
rewriting the argument. Everything below is what depends on the number of
authors, and nothing else does.

## 1. The bylines

`manuscript/manuscript.qmd` and `manuscript/supplement.qmd` each carry an
`author:` list in their YAML header. Add one entry per person, with name, ORCID
and affiliation, and keep `attributes: corresponding: true` on whoever
corresponds. The two bylines have to match.

## 2. The three single-reviewer sentences

These describe the screening as it was carried out, so they stay true whatever
the byline says. There is one in the abstract ("one reviewer screened"), one in
@sec-methods ("Screening was carried out by a single reviewer, there was no
independent double extraction") and one in @sec-limitations ("Screening and
extraction were carried out by a single reviewer, without independent
duplication"). The cover letter carries the same statement.

They change only if the new people re-screen. If a co-author duplicates
screening over a sample of the records, say how many records were screened twice
and report the agreement, and the review loses the heaviest limitation it
carries. If nobody re-screens, leave the three sentences exactly as they are;
adding authors does not make the screening independent.

The same holds for the extraction. @sec-limitations states that there was no
independent double extraction, and a second extractor on a sample of the rows
would retire that clause too.

## 3. The declaration of intellectual interest

At the end of @sec-limitations the declaration attributes the class of models to
"its corresponding author". If a co-author shares that modelling programme, name
them in the declaration; if not, say which of the authors it covers. The
criterion stated for containing the bias does not change.

## 4. The self-citation

The self priority part of @sec-discussion calls @state2026 "a preprint of our
own", and the novelty check counts "our own earlier work". Both stay correct
while the authors of this review include the authors of that preprint. If the
overlap changes, say whose preprint it is.

## 5. Author contributions

There is none here, because a contributions statement for one author says
nothing. Add one as a short section just before the declaration of intellectual
interest once the byline grows, and read the chosen journal's own requirement for
it at that point, since most publishers ask the corresponding author for the
contributions of each co-author.
