testthat::test_that("Historical 10.3", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(a=1:3,b=2:4)
checks <- c(valid=e$dc_audit_schema(x,c(a='integer'))$ok, absent=!e$dc_audit_schema(x,c(z='integer'))$ok, wrong=!e$dc_audit_schema(x,c(a='character'))$ok, rows=!e$dc_audit_schema(x,c(a='integer'),4)$ok)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
