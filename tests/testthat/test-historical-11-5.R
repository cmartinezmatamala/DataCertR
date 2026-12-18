testthat::test_that("Historical 11.5", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
m <- c(p=3,f=1,u=2,n=2,a=0,q=2); b<-e$dc_ind_bounds(m); checks <- c(lower=b[['L']]==.3,upper=b[['U']]==.9,width=isTRUE(all.equal(b[['A']],b[['U']]-b[['L']])),empty=all(is.na(e$dc_ind_bounds(m*0))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
