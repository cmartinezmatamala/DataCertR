testthat::test_that("Historical 06.8", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(a=1); y <- data.frame(a=2); z <- e$dc_harm_event(x,y,list(op='test')); checks <- c(changed=z$changed, hashes=z$before_hash!=z$after_hash, stable=!e$dc_harm_event(x,x,list())$changed, restore=fails(e$dc_harm_restore(list())))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
