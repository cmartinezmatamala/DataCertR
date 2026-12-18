testthat::test_that("Historical 05.1", {
 (function() {
 e <- asNamespace("DataCertR")
 x <- data.frame(a=c(1,2,3,NA),b=c('a','NA','b','a'),c=1:4); names(x)[3] <- 'a'; original <- x
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
 checks <- c(empty=nrow(e$dc_profile_input(data.frame()))==0,ratio=is.na(e$dc_profile_ratio(0,0)),valid=identical(e$dc_profile_input(x),x),reject=fails(e$dc_profile_input(list(a=1))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
