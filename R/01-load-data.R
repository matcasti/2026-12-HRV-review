# 01-load-data.R -- read the extraction tables. No transformation happens here.

load_blockade <- function() {
  dt <- data.table::fread(project_path(PATHS$raw, "blockade_extraction.csv"))
  dt[, sd_pre  := harmonise_dispersion(disp_pre,  n, disp_type)]
  dt[, sd_post := harmonise_dispersion(disp_post, n, disp_type)]
  dt[]
}

load_correlations <- function() {
  data.table::fread(project_path(PATHS$raw, "correlations_extraction.csv"))
}

load_prevalence_counts   <- function() data.table::fread(project_path(PATHS$raw, "prevalence_counts.csv"))
load_prevalence_examples <- function() data.table::fread(project_path(PATHS$raw, "prevalence_examples.csv"))
load_kinetics            <- function() data.table::fread(project_path(PATHS$raw, "sa_node_kinetics.csv"))
load_risk_of_bias        <- function() data.table::fread(project_path(PATHS$raw, "risk_of_bias.csv"))
load_unretrieved         <- function() data.table::fread(project_path(PATHS$raw, "unretrieved_studies.csv"))
