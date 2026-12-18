testthat::test_that("Historical 06.4", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(map=identical(e$dc_harm_categories(c('a','b',NA),c(a='x',b='x')),c('x','x',NA_character_)), unknown=fails(e$dc_harm_categories('b',c(a='x'))), keep=identical(e$dc_harm_categories('b',c(a='x'),'keep'),'b'), duplicate=fails(e$dc_harm_categories('a',c(a='x',a='y'))), factor=fails(e$dc_harm_categories(factor('a'),c(a='x'))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
