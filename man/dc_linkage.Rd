\name{dc_linkage}
\alias{dc_link_exact}
\alias{dc_link_approx}
\alias{dc_link_integrate}
\alias{dc_link_stack}
\alias{dc_link_join}
\title{Link and consolidate records}
\description{Link records by exact keys, identify approximate candidates, and consolidate compatible tables.}
\usage{
dc_link_exact(x, y, keys, max_pairs=1e6)
dc_link_approx(x, y, key, threshold=0.85, max_pairs=1e6)
dc_link_integrate(x, y, keys, max_pairs=1e6)
dc_link_stack(sources)
dc_link_join(x, y, pairs)
}
\arguments{
  \item{x}{Left data frame.}
  \item{y}{Right data frame.}
  \item{keys}{Character vector of common key column names, with plain character values.}
  \item{key}{Single common character key column.}
  \item{max_pairs}{Upper limit on the number of candidate Cartesian pairs.}
  \item{threshold}{Normalized edit-distance similarity threshold between zero and one.}
  \item{sources}{Named list of data frames with matching schemas and attributes.}
  \item{pairs}{Data frame of left and right row indices and status; only ACCEPT pairs are joined.}
}
\details{Missing or empty keys cannot form accepted links. Exact duplicate matches require review; approximate matches never automatically receive ACCEPT status. Joining requires one-to-one accepted indices and explicitly distinct column names in the two input tables. The pair limit prevents unrestricted Cartesian expansion; these are not large-scale indexed joins.}
\value{Exact and approximate linkage return candidate-pair data frames. Integration returns pairs, diagnostics and source hashes. Stacking and joining return consolidated data frames.}
\examples{
a <- data.frame(code = c("01", "02"), x = 1:2)
b <- data.frame(code = c("01", "03"), y = c(5, 6))
p <- dc_link_exact(a, b, "code")
p
names(b)[1] <- "right_code"
dc_link_join(a, b, p)
}
