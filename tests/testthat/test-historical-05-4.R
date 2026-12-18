testthat::test_that("Historical 05.4", {
 (function() {
 e <- asNamespace("DataCertR")
 x <- data.frame(a=c(1,2,3,NA),b=c('a','NA','b','a'),c=1:4); names(x)[3] <- 'a'; original <- x
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
 checks <- c(native=e$dc_profile_missing(x)$native[1]==1,explicit=e$dc_profile_missing(x,list('2'='NA'))$explicit[2]==1,zero=is.na(e$dc_profile_missing(data.frame(a=numeric()))$rate))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
