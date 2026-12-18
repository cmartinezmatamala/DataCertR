testthat::test_that("Historical 12.9", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x<-data.frame(a=1:3); a<-e$dc_audit_data(x,list(e$dc_audit_rule('r','C13','domain',list(column='a',lower=1)))); original<-a; r<-e$dc_cert_record(a); checks <- c(class=inherits(e$dc_certify(a),"datacertr_certification"),partial=e$dc_certify(a)$record$verdict$level=="L0",tamper=local({b<-a;b$records[[1]]$state<-"FAIL";fails(e$dc_certify(b))}),unchanged=identical(a,original))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
