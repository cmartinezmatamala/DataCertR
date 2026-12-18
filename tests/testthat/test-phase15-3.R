e <- asNamespace("DataCertR")
testthat::test_that('profiling and harmonization', {
 x <- data.frame(a=1:3,b=c('a','b',NA)); testthat::expect_s3_class(e$dc_profile_data(x),'datacertr_profile'); testthat::expect_equal(e$dc_profile_ratio(1,2),.5); testthat::expect_true(is.na(e$dc_profile_ratio(0,0)))
})
