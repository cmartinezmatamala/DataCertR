testthat::test_that("Historical 13.8", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
p<-tempfile();x<-data.frame(a=1:3);r<-e$dc_trace_checkpoint(x,p);
checks <- c(restore=identical(e$dc_trace_restore(p,r),x),overwrite=fails(e$dc_trace_checkpoint(x,p)),tamper=local({writeLines("bad",p);fails(e$dc_trace_restore(p,r))}))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
