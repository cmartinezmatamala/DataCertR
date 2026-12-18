testthat::test_that("Historical 13.2", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
p<-tempfile();writeLines('abc',p);s<-e$dc_trace_source(p,'s1','declared');
checks <- c(hash=nchar(s$sha256)==64,bytes=s$bytes==file.info(p)$size,invalid=fails(e$dc_trace_source(p,"","origin")))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
