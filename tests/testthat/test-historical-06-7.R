testthat::test_that("Historical 06.7", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
d <- data.frame(source=c('a','b'),target=c('x','y'),relation=c('equivalent','partial'),evidence='manual review',reviewer='analyst'); checks <- c(eligible=identical(e$dc_harm_dictionary(d)$eligible,c(TRUE,FALSE)), missing=fails(e$dc_harm_dictionary(d[-4])), duplicate=fails(e$dc_harm_dictionary(rbind(d,d))), invalid=fails(e$dc_harm_dictionary(transform(d,relation='guess'))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
