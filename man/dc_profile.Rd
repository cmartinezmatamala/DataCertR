\name{dc_profile}
\alias{dc_profile_data}
\title{Profile data and missingness}
\description{Describe data structure, distributions, missingness and anomalies without changing data.}
\usage{
dc_profile_data(x, codes=list(), k=1.5)
}
\arguments{
  \item{x}{A tabular data frame.}
  \item{codes}{List of explicit missing codes named by column position, as character strings.}
  \item{k}{Positive finite multiplier for interquartile-range anomaly fences.}
}
\details{Native and user-defined missing values are distinguished from explicitly configured codes. Anomaly flags are descriptive and do not establish errors. Codes must be supplied by the analyst, not inferred from a variable name.}
\value{A datacertr_profile list containing types, descriptive statistics, missingness, cardinality, anomalies, semantics, indicators and parameters.}
\examples{
x <- data.frame(code = c("01", "02", "03"), value = c(1, -9, NA))
p <- dc_profile_data(x, codes = list("2" = -9))
p$missing
}
