# Contributing

File a reproducible report with the R version, platform, package versions,
expected behavior, observed behavior and a minimal synthetic example.

Do not include personal data, confidential records, unlicensed source data,
private paths or unpublished audit backups in issues, pull requests or commits.
Describe methodological assumptions and any changes to the supported scope.

For proposed changes, run the existing tests, add targeted regression tests
and run `R CMD build DataCertR` followed by
`R CMD check --no-manual DataCertR_0.1.0.tar.gz` from the parent directory.
Report failures and warnings rather than suppressing them.
