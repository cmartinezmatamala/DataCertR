testthat::test_that("Historical 06.6", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(scale=identical(e$dc_harm_units(c(100,NA),'cm','m',.01),c(1,NA_real_)), offset=identical(e$dc_harm_units(0,'C','K',1,273.15),273.15), zero=fails(e$dc_harm_units(1,'a','b',0)), overflow=fails(e$dc_harm_units(1e308,'a','b',10)), identity=fails(e$dc_harm_units(1,'a','a',2)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
