testthat::test_that("Historical 14.4", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
b<-e$dc_trace_bundle(e$dc_trace_add(e$dc_trace_new(),'merge',1,2),list(),data.frame(from='a',to='b'),e$dc_trace_environment());
checks <- c(events=nrow(e$dc_report_preparation(b)[[1]]$table)==1L,lineage=nrow(e$dc_report_preparation(b)[[2]]$table)==1L,invalid=fails(e$dc_report_preparation(list())))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
