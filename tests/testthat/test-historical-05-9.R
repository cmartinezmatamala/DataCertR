testthat::test_that("Historical 05.9", {
 (function() {
 e <- asNamespace("DataCertR")
 x <- data.frame(a=c(1,2,3,NA),b=c('a','NA','b','a'),c=1:4); names(x)[3] <- 'a'; original <- x
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
 checks <- c(class=inherits(e$dc_profile_data(x),'datacertr_profile'),unchanged=identical(x,original),import=inherits(e$dc_profile_data(structure(list(data=x),class='datacertr_import_result')),'datacertr_profile'),empty=e$dc_profile_data(data.frame())$indicators$rows==0)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
