# A reproducible synthetic workflow

All values below are synthetic. The package does not ship real microdata.
This example uses a local CSV, explicit codes and one audit rule; it does
not establish certification of any real source.

```r
library(DataCertR)

# 1. Import preserving lexical identifiers.
p <- tempfile(fileext = ".csv")
writeLines(c("code,age", "001,19", "002,45", "003,90"), p)
z <- dc_import_source(p, sep = ",", encoding = "UTF-8")
stopifnot(dc_verify_source(z$provenance))

# 2. Apply an explicit conversion; keep the unchanged snapshot.
h <- dc_harmonize_data(z$data,
      list(list(op = "type", column = "age", target = "integer")),
      keep_original = TRUE)
stopifnot(identical(dc_harm_restore(h), z$data))

# 3. Profile and audit; unassessed criteria remain unresolved.
pr <- dc_profile_data(h$data)
rule <- dc_audit_rule("range", "C13", "domain",
          list(column = "age", lower = 0, upper = 120))
a <- dc_audit_data(h$data, list(rule))
cert <- dc_certify(a)
stopifnot(dc_cert_verify(cert$record))

# 4. Record the transformation using hashes.
t <- dc_trace_add(dc_trace_new(), "age_conversion", z$data, h$data)
stopifnot(dc_trace_verify(t))
b <- dc_trace_bundle(t,
       list(dc_trace_source(p, "synthetic_csv", "synthetic example")),
       data.frame(from = "raw", to = "harmonized"),
       dc_trace_environment("DataCertR"))
stopifnot(dc_trace_bundle_verify(b))

# 5. Export a report. Optional records are not cross-validated by the report.
out <- tempfile(fileext = ".html")
dc_report_export(dc_report_build(a, profile = pr, trace = b), out)
stopifnot(file.exists(out))
unlink(c(p, out))
```

Survey weights, semantic mappings and time-varying boundaries require
documentary justification. The package cannot infer these from a file name.
