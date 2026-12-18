testthat::test_that("Historical 10.7", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(a=1:3,b=2:4)
checks <- c(pass=e$dc_audit_state('YES',TRUE,TRUE)=='PASS', fail=e$dc_audit_state('YES',TRUE,FALSE)=='FAIL', unknown=e$dc_audit_state('YES',TRUE)=='UNKNOWN', undetermined=e$dc_audit_state('UNDETERMINED',FALSE)=='UNKNOWN', na=e$dc_audit_state('NO',FALSE)=='NOT_APPLICABLE', notrun=e$dc_audit_state('YES',FALSE)=='NOT_RUN', invalid=fails(e$dc_audit_state('NO',TRUE,TRUE)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
