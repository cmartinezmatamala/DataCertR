testthat::test_that("Historical 06.3", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(integer=identical(e$dc_harm_type(c('1',NA),'integer'),c(1L,NA_integer_)), fractional=fails(e$dc_harm_type(1.5,'integer')), invalid=fails(e$dc_harm_type('x','double')), leading=fails(e$dc_harm_type('001','double')), logical=identical(e$dc_harm_type(c('TRUE','FALSE'),'logical'),c(TRUE,FALSE)), labelled=fails(e$dc_harm_type(structure(1,label='x'),'double')), infinite=fails(e$dc_harm_type(Inf,'character')))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
