testthat::test_that("Historical 05.8", {
 (function() {
 e <- asNamespace("DataCertR")
 x <- data.frame(a=c(1,2,3,NA),b=c('a','NA','b','a'),c=1:4); names(x)[3] <- 'a'; original <- x
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
 checks <- c(complete=e$dc_profile_indicators(x)$completeness==11/12,empty=is.na(e$dc_profile_indicators(data.frame())$completeness),duplicates=e$dc_profile_indicators(data.frame(a=c(1,1)))$duplicate_rows==1)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
