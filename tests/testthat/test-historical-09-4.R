testthat::test_that("Historical 09.4", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(id=c('a','a','b'),year=c(1,2,1)); d <- data.frame(variable='v',period=1:2,definition='same',unit='a',evidence='doc')
checks <- c(gap=e$dc_panel_gaps(x,'id','year',1:2)$status=='after_last', internal=e$dc_panel_gaps(data.frame(id=c('a','a'),year=c(1,3)),'id','year',1:3)$status=='internal_gap', limit=fails(e$dc_panel_gaps(x,'id','year',1:2,1)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
