e <- asNamespace("DataCertR")
testthat::test_that('audit to report', {
 a <- e$dc_audit_data(data.frame(a=1:3),list(e$dc_audit_rule('r','C13','domain',list(column='a',lower=1)))); testthat::expect_s3_class(e$dc_report_build(a),'datacertr_report'); testthat::expect_s3_class(e$dc_ind_evaluate(a),'datacertr_indicators')
})
