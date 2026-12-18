testthat::test_that("Historical 13.4", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
d<-data.frame(from=c('source:a','source:b'),to=c('result:c','result:c'));
checks <- c(valid=identical(e$dc_trace_lineage(d),d),cycle=fails(e$dc_trace_lineage(data.frame(from=c("a","b"),to=c("b","a")))),duplicate=fails(e$dc_trace_lineage(rbind(d,d))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
