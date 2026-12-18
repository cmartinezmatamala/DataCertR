testthat::test_that("Historical 12.3", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x<-data.frame(id=e$dc_ind_catalog()$id,state='PASS'); w<-e$dc_ind_weights(); checks <- c(pass=e$dc_cert_decision(x)=="ELIGIBLE",invalid=e$dc_cert_decision(x[-1,])=="INVALID", exhaustive=local({g<-expand.grid(rep(list(c("PASS","FAIL","UNKNOWN","NOT_RUN","NOT_APPLICABLE","UNDETERMINED")),5),stringsAsFactors=FALSE); ids<-match(e$dc_cert_core(x)$id,x$id); v<-apply(g,1,function(s){y<-x;y$state[ids]<-s;e$dc_cert_decision(y)}); identical(as.integer(table(factor(v,levels=c("ELIGIBLE","BLOCKED","INDETERMINATE","INCOMPLETE","INVALID")))),c(1L,4651L,3093L,31L,0L))}))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
