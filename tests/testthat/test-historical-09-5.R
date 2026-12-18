testthat::test_that("Historical 09.5", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(id=c('a','a','b'),year=c(1,2,1)); d <- data.frame(variable='v',period=1:2,definition='same',unit='a',evidence='doc')
checks <- c(same=e$dc_panel_comparability(d)$consistent, changed=!e$dc_panel_comparability(transform(d,unit=c('a','b')))$consistent, duplicate=fails(e$dc_panel_comparability(rbind(d,d))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
