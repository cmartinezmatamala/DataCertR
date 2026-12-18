e <- asNamespace("DataCertR")
testthat::test_that('report serialization regression', {
 a <- e$dc_audit_data(data.frame(a=1:3),list(e$dc_audit_rule('r','C13','domain',list(column='a',lower=1)))); r <- e$dc_report_build(a); testthat::expect_true(jsonlite::validate(jsonlite::toJSON(unclass(r),auto_unbox=TRUE))); testthat::expect_s3_class(r,'datacertr_report')
})
