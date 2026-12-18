testthat::test_that("Historical 14.9", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
a<-e$dc_audit_data(data.frame(a=1:3),list(e$dc_audit_rule('r','C13','domain',list(column='a',lower=1))));r<-e$dc_report_build(a);
checks <- c(class=inherits(r,'datacertr_report'),sections=length(r$sections)==6L,tamper=local({r$sections[[1]]$title<-'changed';fails(e$dc_report_export(r,tempfile(),'rds'))}))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
