testthat::test_that("Historical 14.2", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
p<-tempfile();writeLines('a',p);b<-e$dc_trace_bundle(e$dc_trace_new(),list(e$dc_trace_source(p,'s','origin')),data.frame(from=character(),to=character()),e$dc_trace_environment());
checks <- c(count=nrow(e$dc_report_sources(b)$table)==1L,hash=nchar(e$dc_report_sources(b)$table$sha256)==64,invalid=fails(e$dc_report_sources(list())))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
