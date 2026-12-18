testthat::test_that("Historical 12.8", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x<-data.frame(a=1:3); a<-e$dc_audit_data(x,list(e$dc_audit_rule('r','C13','domain',list(column='a',lower=1)))); r<-e$dc_cert_record(a); checks <- c(valid=e$dc_cert_verify(r),tamper=local({b<-r;b$verdict$level<-"L4";!e$dc_cert_verify(b)}),stable=identical(r,e$dc_cert_record(a)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
