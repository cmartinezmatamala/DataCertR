testthat::test_that("Historical 10.9", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(a=1:3,b=2:4)
r <- list(e$dc_audit_rule('a','C13','domain',list(column='a',lower=1)),e$dc_audit_rule('b','C14','logic',list(left='a',right='b',op='>')),e$dc_audit_rule('c','C13','domain',list(column='z',lower=1)),e$dc_audit_rule('d','C15','unique',run=FALSE),e$dc_audit_rule('e','C15','unique',applicability='NO')); a <- e$dc_audit_data(x,r); checks <- c(class=inherits(a,'datacertr_audit'), states=identical(vapply(a$records,function(v)v$state,character(1)),c('PASS','FAIL','UNKNOWN','NOT_RUN','NOT_APPLICABLE')), unchanged=identical(a$data_hash,digest::digest(x,algo='sha256')), duplicate=fails(e$dc_audit_data(x,c(r,r))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
