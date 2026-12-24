#!/usr/bin/env Rscript
# Effect sizes of the two quantitative strands ----------------------------
#
# Writes to output/ the tables the manuscript and the supplement read. No
# pooled estimate is computed anywhere: the reasons are in the manuscript and
# the count that decides it is written here.

source(here::here("R", "_functions.R"))

## The two strands, as they are published
blockade     <- load_blockade()
correlations <- read_data("correlations_extraction")

## Log response ratios with their paired variance, and Fisher z
blockade_effects    <- compute_blockade_effects(blockade)
correlation_effects <- compute_correlation_effects(correlations)

## Independent studies per intervention and species, which is what decides
## against pooling. The prespecified threshold was five.
study_counts <- count_independent_studies(blockade_effects)
study_counts[, enough_for_random_effects := n_studies >= 5]

dir.create(here::here("output"), showWarnings = FALSE)
fwrite(blockade_effects, here::here("output", "blockade_effects.csv"))
fwrite(correlation_effects, here::here("output", "correlation_effects.csv"))
fwrite(study_counts, here::here("output", "study_counts.csv"))

cat(sprintf("blockade_effects: %d rows, %d independent units\n",
            nrow(blockade_effects), uniqueN(blockade_effects$author)))
cat(sprintf("correlation_effects: %d rows, %d studies, %d clusters\n",
            nrow(correlation_effects), uniqueN(correlation_effects$study),
            uniqueN(correlation_effects$cluster_id)))
cat(sprintf("subgroups reaching five independent studies: %d\n",
            sum(study_counts$enough_for_random_effects)))
