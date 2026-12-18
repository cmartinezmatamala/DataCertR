\name{dc_harmonize}
\alias{dc_harmonize_data}
\alias{dc_harm_restore}
\alias{dc_harm_dictionary}
\title{Harmonize data using explicit rules}
\description{Apply explicit transformations and record before-and-after integrity hashes.}
\usage{
dc_harmonize_data(x, rules, keep_original=FALSE)
dc_harm_restore(result)
dc_harm_dictionary(d)
}
\arguments{
  \item{x}{A data frame to harmonize.}
  \item{rules}{List of ordered rule lists. Each has an op; see the details.}
  \item{keep_original}{Whether to retain a copy of the input for restoration.}
  \item{result}{A harmonization result containing the original snapshot.}
  \item{d}{Documentary mapping data frame with source, target, relation, evidence and reviewer fields.}
}
\details{Rule operations are names (mapping), type (column and target), categories (column and mapping), date (column and format), period (column and unit), and units (column, from, to, scale and optional offset). Ambiguous conversions and unmapped categories are rejected. Documentary relations are equivalent, partial, unknown or different. The recorded relation is supplied by the reviewer; the function does not establish semantic equivalence.}
\value{Harmonization returns a datacertr_harmonized object with data, events and optional original snapshot. Restoration returns the original data frame after verification. The dictionary function validates the supplied mapping.}
\examples{
x <- data.frame(code = c("01", "02"), amount = c(2, 5))
rules <- list(list(op = "units", column = "amount", from = "m",
                   to = "cm", scale = 100))
z <- dc_harmonize_data(x, rules, keep_original = TRUE)
z$data
stopifnot(identical(dc_harm_restore(z), x))
}
