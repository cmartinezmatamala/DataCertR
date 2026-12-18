\name{dc_audit}
\alias{dc_audit_rule}
\alias{dc_audit_data}
\title{Create and execute audit rules}
\description{Declare audit rules and execute them against a data frame with hashed evidence.}
\usage{
dc_audit_rule(id, criterion, kind, params=list(), applicability='YES', run=TRUE)
dc_audit_data(x, rules)
}
\arguments{
  \item{id}{Unique rule identifier.}
  \item{criterion}{Criterion identifier C01 through C30; only scored criteria are eligible for the indicator engine.}
  \item{kind}{One of schema, domain, logic, unique or reference.}
  \item{params}{Named arguments passed to the selected rule evaluator.}
  \item{applicability}{YES, NO or UNDETERMINED.}
  \item{run}{Whether the rule should be executed.}
  \item{x}{Nonspatial data frame.}
  \item{rules}{List of audit rule objects with unique identifiers.}
}
\details{Rule arguments depend on the kind. For a domain rule use column and allowed or lower and upper. Applicability, execution and evaluability are recorded separately; missing or errored evaluation is not automatically a pass. The rule protocol is experimental.}
\value{A rule is a list. Audit execution returns a datacertr_audit object with records and a data hash.}
\examples{
x <- data.frame(age = c(19, 45, 90))
r <- dc_audit_rule("age_range", "C13", "domain",
                   list(column = "age", lower = 0, upper = 120))
a <- dc_audit_data(x, list(r))
a$records[[1]]$state
}
