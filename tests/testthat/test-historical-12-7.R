testthat::test_that("Historical 12.7", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x<-data.frame(id=e$dc_ind_catalog()$id,state='PASS'); w<-e$dc_ind_weights(); checks <- c(models=nrow(e$dc_cert_sensitivity(x))==3,stable=all(e$dc_cert_sensitivity(x)$level=="L4"),custom=nrow(e$dc_cert_sensitivity(x,w))==4)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
