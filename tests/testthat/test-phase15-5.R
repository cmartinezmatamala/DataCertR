e <- asNamespace("DataCertR")
testthat::test_that('indicator mass and decision invariants', {
 d <- e$dc_ind_catalog(); x <- data.frame(id=d$id,state='PASS'); m <- e$dc_ind_mass(x); testthat::expect_equal(unname(m['p']),nrow(x)); testthat::expect_equal(sum(m),nrow(x)); testthat::expect_equal(e$dc_ind_ratio(2,4),.5); testthat::expect_true(is.na(e$dc_ind_ratio(0,0)))
})
