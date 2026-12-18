testthat::test_that("Historical 11.4", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
m <- c(p=3,f=1,u=2,n=2,a=0,q=1); checks <- c(unknown=e$dc_ind_uncertainty(m)[[1]]==.25,pending=e$dc_ind_uncertainty(m)[[2]]==.25,empty=all(is.na(e$dc_ind_uncertainty(m*0))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
