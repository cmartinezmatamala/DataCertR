testthat::test_that("Historical 07.8", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(coverage=e$dc_link_diagnostics(data.frame(a=1:2),data.frame(b=1),data.frame(left=1,right=1,status='ACCEPT'))$coverage_left==.5, review=e$dc_link_diagnostics(data.frame(a=1),data.frame(b=1),data.frame(left=1,right=1,status='REVIEW'))$review==1, empty=is.na(e$dc_link_diagnostics(data.frame(a=integer()),data.frame(b=1),data.frame(left=integer(),right=integer(),status=character()))$coverage_left))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
