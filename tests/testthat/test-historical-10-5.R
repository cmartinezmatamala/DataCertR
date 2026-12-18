testthat::test_that("Historical 10.5", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(a=1:3,b=2:4)
checks <- c(valid=e$dc_audit_logic(x,'a','b','<=')$ok, fail=identical(e$dc_audit_logic(x,'a','b','>')$ok,FALSE), missing=is.na(e$dc_audit_logic(transform(x,b=c(2,NA,4)),'a','b','<=')$ok), invalid=fails(e$dc_audit_logic(x,'a','b','+')))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
