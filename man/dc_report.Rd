\name{dc_report}
\alias{dc_report_build}
\alias{dc_report_export}
\title{Build and export audit reports}
\description{Assemble an audit report and export it with an integrity check.}
\usage{
dc_report_build(a, model='M01', custom=NULL, profile=NULL, trace=NULL)
dc_report_export(report, path, format=c('html','md','csv','json','rds'))
}
\arguments{
  \item{a}{A datacertr_audit object.}
  \item{model}{Weighting model.}
  \item{custom}{Optional custom criterion weights.}
  \item{profile}{Optional separately generated profile.}
  \item{trace}{Optional separately generated trace bundle.}
  \item{report}{Report created by dc_report_build.}
  \item{path}{New output file path; existing files are not overwritten.}
  \item{format}{Output format: html, md, csv, json or rds.}
}
\details{Optional profile and trace inputs are not cross-validated against the audit dataset. JSON export requires jsonlite. Reports are internal computational assessments, not external certification. Review output for sensitive material before sharing.}
\value{Report construction returns a datacertr_report object with sections and a hash. Export invisibly returns the file hash.}
\examples{
x <- data.frame(age = c(19, 45, 90))
a <- dc_audit_data(x, list(
  dc_audit_rule("range", "C13", "domain",
                list(column = "age", lower = 0, upper = 120))
))
p <- tempfile(fileext = ".html")
dc_report_export(dc_report_build(a), p)
stopifnot(file.exists(p))
unlink(p)
}
