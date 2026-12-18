testthat::test_that("Historical 14.5", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
a<-e$dc_audit_data(data.frame(a=1:3),list(e$dc_audit_rule('r','C13','domain',list(column='a',lower=1))));
checks <- c(pass=e$dc_report_audit(a)$table$state=='PASS',hash=nchar(e$dc_report_audit(a)$table$evidence_hash)==64,tamper=local({b<-a;b$records[[1]]$state<-'FAIL';fails(e$dc_report_audit(b))}))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
