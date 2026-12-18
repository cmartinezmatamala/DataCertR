testthat::test_that("Historical 12.4", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x<-data.frame(id=e$dc_ind_catalog()$id,state='PASS'); w<-e$dc_ind_weights(); checks <- c(boundaries=identical(vapply(c(.5999,.6,.7499,.75,.8999,.9,1),e$dc_cert_threshold,character(1)),c("L0","L1","L1","L2","L2","L3","L3")),missing=e$dc_cert_threshold(NA_real_)=="L0",invalid=e$dc_cert_threshold(2)=="L0")
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
