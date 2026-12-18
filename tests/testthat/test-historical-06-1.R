testthat::test_that("Historical 06.1", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(valid=identical(e$dc_harm_input(data.frame(a=1)),data.frame(a=1)), reject=fails(e$dc_harm_input(list(a=1))), duplicate=fails(e$dc_harm_input(data.frame(a=1,a=2,check.names=FALSE))), missing=fails(e$dc_harm_column(data.frame(a=1),'b')), attributes=fails(e$dc_harm_plain(factor('a'))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
