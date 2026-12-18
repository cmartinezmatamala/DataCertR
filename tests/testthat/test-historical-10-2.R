testthat::test_that("Historical 10.2", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(a=1:3,b=2:4)
r <- e$dc_audit_rule('r','C13','domain'); checks <- c(valid=length(e$dc_audit_registry(list(r)))==1, duplicate=fails(e$dc_audit_registry(list(r,r))), empty=fails(e$dc_audit_registry(list())))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
