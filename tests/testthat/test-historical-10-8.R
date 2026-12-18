testthat::test_that("Historical 10.8", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(a=1:3,b=2:4)
r <- e$dc_audit_rule('r','C13','domain'); h <- digest::digest(x,algo='sha256'); a <- e$dc_audit_evidence(r,TRUE,TRUE,list(),h); checks <- c(state=a$state=='PASS', stable=identical(a,e$dc_audit_evidence(r,TRUE,TRUE,list(),h)), changed=a$evidence_hash!=e$dc_audit_evidence(r,TRUE,FALSE,list(),h)$evidence_hash)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
