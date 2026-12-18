\name{dc_survey_advanced}
\alias{dc_survey_extended}
\alias{dc_survey_multistage}
\alias{dc_survey_weight_diagnostics}
\alias{dc_survey_domain}
\alias{dc_survey_replicates}
\alias{dc_survey_calibrate}
\alias{dc_survey_poststratify}
\alias{dc_survey_rake}
\alias{dc_survey_precision_extended}
\title{Extended survey design operations}
\description{Construct extended designs and use domain, replication, and calibration operations.}
\usage{
dc_survey_extended(x, weight, ids, strata=NULL, fpc=NULL, nest=FALSE)
dc_survey_multistage(x, weight, ids, strata=NULL, fpc=NULL, nest=FALSE)
dc_survey_weight_diagnostics(w)
dc_survey_domain(design, domain, value)
dc_survey_replicates(design, type="auto", ...)
dc_survey_calibrate(design, formula, population, method="linear", ...)
dc_survey_poststratify(design, strata, population)
dc_survey_rake(design, sample_margins, population_margins, ...)
dc_survey_precision_extended(design, variable, level=.95, lonely="fail")
}
\arguments{
  \item{x}{Survey microdata as a data frame.}
  \item{weight}{Name of the positive numeric weight column.}
  \item{ids}{Column names for sampling units in stage order.}
  \item{strata}{Stage-specific stratum names or NULL in design constructors; NA means unstratified only in dc_survey_extended. A formula or suitable design variables are used for poststratification.}
  \item{fpc}{Finite population correction column names, one per stage, or NULL.}
  \item{nest}{Whether units are nested.}
  \item{w}{Positive finite numeric weights.}
  \item{design}{A compatible survey design object.}
  \item{domain}{Name of a domain variable.}
  \item{value}{Single nonmissing domain value.}
  \item{type}{Replicate design type: auto, JK1, JKn, BRR, Fay, bootstrap, subbootstrap or mrbbootstrap.}
  \item{...}{Additional arguments passed to the corresponding survey backend.}
  \item{formula}{Calibration formula.}
  \item{population}{Known population totals or poststratification table, as required by the backend.}
  \item{method}{Calibration method: linear, raking or logit.}
  \item{sample_margins}{List of sample margin formulas.}
  \item{population_margins}{List of population margin tables.}
  \item{variable}{Syntactically valid numeric outcome column name.}
  \item{level}{Confidence level between zero and one.}
  \item{lonely}{Singleton-PSU policy: fail, adjust, average, certainty or remove.}
}
\details{These operations delegate survey calculations to the survey package. The extended constructor accepts one or more stages; the multistage constructor requires two or more and complete stratum specification or NULL. FPCs, when provided, must cover every stage. Weight diagnostics are based on weight dispersion, not the actual estimator variance. Replicate methods and calibration depend on design suitability; some methods may use only first-stage sampling under with-replacement assumptions. Extended precision estimates a mean without removing missing outcomes and restores the prior singleton-PSU option after evaluation.}
\value{Design constructors and design adjustments return survey objects. Weight diagnostics return a numeric vector. Extended precision returns a list with estimate, standard error, degrees of freedom, limits, coefficient of variation, design effect and policy.}
\examples{
dc_survey_weight_diagnostics(c(1, 2, 3, 4))
if (requireNamespace("survey", quietly = TRUE)) {
  x <- data.frame(y = 1:6, w = rep(2, 6), psu = 1:6)
  d <- dc_survey_extended(x, "w", "psu")
  dc_survey_precision_extended(d, "y")
}
}
