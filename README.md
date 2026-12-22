# DataCertR <img src="man/figures/logo.png" align="right" width="120" alt="DataCertR logo" />

**Secondary data harmonization and computational assessment**

DataCertR is an experimental R package for preparing, documenting and auditing
secondary research data. It records explicit decisions rather than assuming
that data sets are comparable or that missingness represents data failure.

Development candidate: 0.1.0. Not a CRAN release. The computational functions
are unchanged from the internally evaluated 0.0.1 source.

## Features

- File format detection, import, structural profiling and source integrity.
- Explicit harmonization rules, exact and approximate linkage, panel keys and spatial checks.
- Survey design specification, estimation and design-adjustment wrappers using the survey package.
- Audit rules, methodological indicators, experimental certification levels, traceability and report export.

## Installation from GitHub (development snapshot)

```r
install.packages("remotes")
remotes::install_github("cmartinezmatamala/DataCertR")
```

The package is not yet available from CRAN. The first submission is in preparation.

## Installation from a local source tree

Run in R from the parent directory of the DataCertR package:

```r
install.packages("digest")
install.packages("DataCertR", repos = NULL, type = "source")
library(DataCertR)
datacertr_info()
```

Optional formats and survey/spatial operations require the corresponding
packages listed in DESCRIPTION. Use a compatible R installation (R 4.1 or later
is declared; only the environments actually tested are covered).

## Example

```r
library(DataCertR)
x <- data.frame(code = c("01", "02", "03"), age = c(19, 45, 90))
profile <- dc_profile_data(x)
rule <- dc_audit_rule("age_range", "C13", "domain",
                      list(column = "age", lower = 0, upper = 120))
audit <- dc_audit_data(x, list(rule))
indicators <- dc_ind_evaluate(audit)
assessment <- dc_certify(audit)
stopifnot(dc_cert_verify(assessment$record))
dc_report_export(dc_report_build(audit, profile = profile),
                 tempfile(fileext = ".html"))
```

Unassessed criteria remain undetermined. The single rule in this example is
not sufficient to certify a data set.

See the function manuals via `help(package = "DataCertR")` and the synthetic
tutorial in `system.file("tutorials/workflow.md", package = "DataCertR")`.

## Evidence and limitations

See [VALIDATION.md](https://github.com/cmartinezmatamala/DataCertR/blob/2790a52a321a442ea5f3de6e9e75072de816fabb/VALIDATION.md). The earlier internal restricted-scope
empirical assessment and task-level comparison do not establish universal
validity or superiority. No external accreditation is claimed. Weights,
dictionary mappings and document provenance must be justified by the analyst.
Only trusted R serialization should be read. SHA-256 hashes detect changes
against trusted references; they do not establish semantic accuracy or authorship.

## Citation and license

Use `citation("DataCertR")` for the source-package citation. MIT license.
No remote release, DOI or CRAN acceptance is implied.

<!-- CMM-SWH-v0.1.0 -->
## Software Heritage
[![Software Heritage](https://archive.softwareheritage.org/badge/swh:1:rev:aab229cd480701cc3b4b81b0902e8af847c5d410/)](https://archive.softwareheritage.org/swh:1:rev:aab229cd480701cc3b4b81b0902e8af847c5d410)
Preserved source revision: version 0.1.0.
<!-- /CMM-SWH-v0.1.0 -->
