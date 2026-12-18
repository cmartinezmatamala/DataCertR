testthat::test_that("Historical 11.3", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
m <- c(p=3,f=1,u=2,n=2,a=0,q=1); checks <- c(execution=e$dc_ind_coverage(m)[[1]]==.75,resolution=e$dc_ind_coverage(m)[[2]]==.5,empty=all(is.na(e$dc_ind_coverage(m*0))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
