testthat::test_that("Historical 05.3", {
 (function() {
 e <- asNamespace("DataCertR")
 x <- data.frame(a=c(1,2,3,NA),b=c('a','NA','b','a'),c=1:4); names(x)[3] <- 'a'; original <- x
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
 checks <- c(mean=e$dc_profile_describe(x)[[1]]$mean==2,empty=is.na(e$dc_profile_describe(data.frame(a=numeric()))[[1]]$mean),freq=sum(e$dc_profile_describe(x)[[2]]$frequencies)==4)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
