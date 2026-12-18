testthat::test_that("Historical 07.9", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(exact=e$dc_link_integrate(data.frame(id='a'),data.frame(id='a'),'id')$diagnostics$accepted==1, ambiguous=e$dc_link_integrate(data.frame(id=c('a','a')),data.frame(id='a'),'id')$diagnostics$accepted==0, hashes=length(e$dc_link_integrate(data.frame(id='a'),data.frame(id='a'),'id')$source_hashes)==2)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
