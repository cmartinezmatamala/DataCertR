e <- asNamespace("DataCertR")
testthat::test_that('invalid inputs', {
 testthat::expect_error(e$dc_profile_data(1)); testthat::expect_error(e$dc_audit_data(data.frame(a=1),list())); testthat::expect_error(e$dc_harm_input(data.frame(a=1,a=2,check.names=FALSE)))
})
