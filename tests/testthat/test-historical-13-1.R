testthat::test_that("Historical 13.1", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)

checks <- c(empty=length(e$dc_trace_new()$events)==0L,stable=identical(e$dc_trace_hash(1),e$dc_trace_hash(1)),invalid=!e$dc_trace_text(NA_character_))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
