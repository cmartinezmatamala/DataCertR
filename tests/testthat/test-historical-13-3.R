testthat::test_that("Historical 13.3", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
t<-e$dc_trace_add(e$dc_trace_new(),'test',1,2);t<-e$dc_trace_add(t,'test2',2,3);
checks <- c(valid=e$dc_trace_verify(t),chain=identical(t$events[[2]]$previous,t$events[[1]]$hash),tamper=local({b<-t;b$events[[1]]$operation<-"changed";!e$dc_trace_verify(b)}))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
