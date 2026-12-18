testthat::test_that("Historical 13.5", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
p<-tempfile();writeLines('a',p);h<-e$dc_trace_file_hash(p);writeLines('b',p);
checks <- c(changed=h!=e$dc_trace_file_hash(p),object=e$dc_trace_match(1,e$dc_trace_hash(1)),invalid=fails(e$dc_trace_file_hash(tempfile())))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
