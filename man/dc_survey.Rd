\name{dc_survey}
\alias{dc_survey_spec}
\alias{dc_survey_design}
\alias{dc_survey_prepare}
\alias{dc_survey_audit}
\alias{dc_survey_estimate}
\alias{dc_survey_precision}
\title{Survey specifications and estimation}
\description{Specify a survey design, audit its declared features and estimate supported statistics.}
\usage{
dc_survey_spec(
  weight,
  strata=NULL,
  psu=NULL,
  fpc=NULL,
  weight_kind='expansion',
  nest=FALSE
)
dc_survey_design(x, s)
dc_survey_prepare(x, s)
dc_survey_audit(x, s)
dc_survey_estimate(
  design,
  variable,
  statistic=c('mean','total','proportion'),
  na_rm=FALSE
)
dc_survey_precision(design, estimate, level=.95)
}
\arguments{
  \item{weight}{Name of the positive numeric weight column.}
  \item{strata}{Optional name of the stratum column.}
  \item{psu}{Optional name of the primary sampling unit column.}
  \item{fpc}{Optional name of the finite population correction column.}
  \item{weight_kind}{Declared weight type, expansion, sampling or analytic; analytic weights cannot be used to construct a design.}
  \item{nest}{Whether sampling units are declared nested within strata.}
  \item{x}{Survey microdata as a data frame.}
  \item{s}{Survey specification created by dc_survey_spec.}
  \item{design}{A survey.design object.}
  \item{variable}{Name of the numeric outcome column.}
  \item{statistic}{Mean, total or proportion; a proportion requires a binary numeric outcome.}
  \item{na_rm}{Whether missing outcomes may be removed.}
  \item{estimate}{Survey statistic returned by dc_survey_estimate.}
  \item{level}{Confidence level strictly between zero and one.}
}
\details{The optional survey package is the computational backend. Design variables, weights, finite population corrections and the appropriate estimand must come from the survey documentation. The core estimator requires a survey.design object, not a replicate-weight design. Precision uses design degrees of freedom and a t critical value; it is not a universal guarantee of interval coverage.}
\value{Survey specification, design and audit objects; the combined preparation returns design, audit and specification. Estimation returns a svystat object. Precision returns estimate, standard error, degrees of freedom and interval limits.}
\examples{
if (requireNamespace("survey", quietly = TRUE)) {
  x <- data.frame(y = c(2, 4, 6, 8), w = rep(2, 4))
  s <- dc_survey_spec("w")
  d <- dc_survey_design(x, s)
  a <- dc_survey_estimate(d, "y")
  dc_survey_precision(d, a)
}
}
