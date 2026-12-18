testthat::test_that("Historical 13.7", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
v<-e$dc_trace_environment(c('digest','datacertr_missing_fixture_xyz'));
checks <- c(version=nzchar(v$R),missing=is.na(v$packages[[2]]),match=e$dc_trace_environment_match(v,v))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
