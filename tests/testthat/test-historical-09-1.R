testthat::test_that("Historical 09.1", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(id=c('a','a','b'),year=c(1,2,1)); d <- data.frame(variable='v',period=1:2,definition='same',unit='a',evidence='doc')
checks <- c(valid=nrow(e$dc_panel_input(x,'id','year'))==3, bad=fails(e$dc_panel_input(x,'id','id')), missing=fails(e$dc_panel_input(transform(x,year=NA_real_),'id','year')))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
