\name{dc_import}
\alias{dc_detect_format}
\alias{dc_inventory_sources}
\alias{dc_import_source}
\alias{dc_source_provenance}
\alias{dc_verify_source}
\alias{dc_read_rdata}
\title{Import and source integrity}
\description{Detect source formats, inventory files, import data and record file integrity.}
\usage{
dc_detect_format(path)
dc_inventory_sources(directory, recursive=TRUE)
dc_import_source(path, ...)
dc_source_provenance(path, origin=NA_character_)
dc_verify_source(record)
dc_read_rdata(path, trusted=FALSE, object=NULL)
}
\arguments{
  \item{path}{Path to an existing local source file.}
  \item{directory}{Directory to inventory.}
  \item{recursive}{Whether nested directories are included.}
  \item{...}{Arguments forwarded to the selected reader. For delimited files use explicit sep and encoding when needed; for workbooks select sheet. Trusted R serialization requires trusted = TRUE.}
  \item{origin}{Character description of source provenance when known.}
  \item{record}{One-row source provenance record.}
  \item{trusted}{Explicit permission to deserialize a trusted RData file.}
  \item{object}{Name of a tabular object in the RData file; required if there is not exactly one eligible data frame.}
}
\details{The dispatcher rejects unsupported or ambiguous formats, with explicit support for recognized SpreadsheetML content. Reader-specific optional packages may be required. Delimited data are read as character by default, preserving lexical identifiers. RData files are loaded into a separate environment, but only trusted serialization should be read; environment isolation is not a security sandbox. A matching hash checks byte identity, not source authenticity or substantive validity.}
\value{Detection and inventory return structured metadata. Import returns a result containing data, source metadata and provenance. Source provenance returns a one-row data frame; verification returns a logical value. The RData reader returns the selected data frame.}
\examples{
p <- tempfile(fileext = ".csv")
writeLines(c("code,value", "001,4", "002,5"), p)
z <- dc_import_source(p, sep = ",", encoding = "UTF-8")
z$data
stopifnot(dc_verify_source(z$provenance))
unlink(p)
}
