testthat::test_that("Historical 09.3", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(id=c('a','a','b'),year=c(1,2,1)); d <- data.frame(variable='v',period=1:2,definition='same',unit='a',evidence='doc')
checks <- c(unbalanced=!e$dc_panel_balance(x,'id','year',1:2)$balanced, coverage=e$dc_panel_balance(x,'id','year',1:2)$coverage==.75, invalid=fails(e$dc_panel_balance(x,'id','year',1)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
