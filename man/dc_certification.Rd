\name{dc_certification}
\alias{dc_ind_catalog}
\alias{dc_ind_evaluate}
\alias{dc_certify}
\alias{dc_cert_verify}
\alias{dc_cert_verdict}
\alias{dc_cert_sensitivity}
\title{Indicators and experimental certification}
\description{Compute methodological indicators, an internal verdict and sensitivity to weighting.}
\usage{
dc_ind_catalog()
dc_ind_evaluate(a, model='M01', custom=NULL)
dc_certify(a, model='M01', custom=NULL)
dc_cert_verify(r)
dc_cert_verdict(x, model='M01', custom=NULL)
dc_cert_sensitivity(x, custom=NULL)
}
\arguments{
  \item{a}{A datacertr_audit object.}
  \item{model}{Weighting model M01, M02, M03 or M04.}
  \item{custom}{Optional named criterion weights; required for M04.}
  \item{r}{Certification record, obtained from the record element of dc_certify.}
  \item{x}{Data frame with the complete scoring universe, with id and state columns.}
}
\details{The scoring universe is defined by dc_ind_catalog; some audit criteria are outside it. Unassessed criteria remain undetermined. Multiple rules for one scored criterion require explicit aggregation before evaluation. M01 uses uniform weights, M02 balances dimensions, M03 increases critical-criterion weights and M04 uses supplied weights. Results are an experimental internal computational assessment, not accreditation, statistical proof of data accuracy or a general guarantee.}
\value{The catalog returns a data frame. Indicator and certification functions return structured lists. Verification returns logical hash agreement. Verdict returns a list and sensitivity returns a data frame of model-level decisions.}
\examples{
x <- data.frame(age = c(19, 45, 90))
a <- dc_audit_data(x, list(
  dc_audit_rule("range", "C13", "domain",
                list(column = "age", lower = 0, upper = 120))
))
i <- dc_ind_evaluate(a)
i$metrics
c <- dc_certify(a)
stopifnot(dc_cert_verify(c$record))
}
