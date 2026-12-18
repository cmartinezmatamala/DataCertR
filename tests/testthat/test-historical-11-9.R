testthat::test_that("Historical 11.9", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x<-data.frame(a=1:3); r<-e$dc_audit_rule('r','C13','domain',list(column='a',lower=1)); a<-e$dc_audit_data(x,list(r)); b<-e$dc_ind_evaluate(a); bad<-a; bad$records[[1]]$state<-'FAIL'; r2<-r; r2$id<-'r2'; checks<-c(class=inherits(b,'datacertr_indicators'),unknown=b$counts[['q']]==23,pass=b$counts[['p']]==1,tamper=fails(e$dc_ind_evaluate(bad)),duplicate=fails(e$dc_ind_evaluate(e$dc_audit_data(x,list(r,r2)))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
