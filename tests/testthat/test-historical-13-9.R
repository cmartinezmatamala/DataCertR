testthat::test_that("Historical 13.9", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
t<-e$dc_trace_add(e$dc_trace_new(),'test',1,2);d<-data.frame(from='a',to='b');b<-e$dc_trace_bundle(t,list(),d,e$dc_trace_environment());
checks <- c(valid=e$dc_trace_bundle_verify(b),class=inherits(b,"datacertr_trace_bundle"),tamper=local({b$lineage$to<-"c";!e$dc_trace_bundle_verify(b)}))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
