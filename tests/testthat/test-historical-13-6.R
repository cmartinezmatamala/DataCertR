testthat::test_that("Historical 13.6", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
d<-tempfile();dir.create(d);writeLines('a',file.path(d,'a'));m<-e$dc_trace_manifest(d);writeLines('b',file.path(d,'a'));writeLines('c',file.path(d,'b'));v<-e$dc_trace_diff(m,e$dc_trace_manifest(d));
checks <- c(changed=identical(v$changed,"a"),added=identical(v$added,"b"),removed=identical(e$dc_trace_diff(e$dc_trace_manifest(d),m)$removed,"b"))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
