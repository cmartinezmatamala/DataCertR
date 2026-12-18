testthat::test_that("Historical 10.4", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(a=1:3,b=2:4)
checks <- c(valid=e$dc_audit_domain(x,'a',lower=1,upper=3)$ok, fail=identical(e$dc_audit_domain(x,'a',upper=2)$ok,FALSE), missing=is.na(e$dc_audit_domain(transform(x,a=c(1,NA,3)),'a',lower=1)$ok), invalid=fails(e$dc_audit_domain(x,'a',lower=3,upper=1)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
