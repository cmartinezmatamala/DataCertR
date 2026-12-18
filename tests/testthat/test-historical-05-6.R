testthat::test_that("Historical 05.6", {
 (function() {
 e <- asNamespace("DataCertR")
 x <- data.frame(a=c(1,2,3,NA),b=c('a','NA','b','a'),c=1:4); names(x)[3] <- 'a'; original <- x
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
 checks <- c(outlier=identical(e$dc_profile_anomalies(data.frame(a=c(1:9,100)))[[1]]$rows,10L),small=e$dc_profile_anomalies(x)[[1]]$status=='INSUFFICIENT',zero=e$dc_profile_anomalies(data.frame(a=rep(1,5)))[[1]]$status=='ZERO_IQR')
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
