testthat::test_that("Historical 05.5", {
 (function() {
 e <- asNamespace("DataCertR")
 x <- data.frame(a=c(1,2,3,NA),b=c('a','NA','b','a'),c=1:4); names(x)[3] <- 'a'; original <- x
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
 checks <- c(distinct=e$dc_profile_cardinality(x)$distinct[1]==3,constant=e$dc_profile_cardinality(data.frame(a=c(1,1)))$constant,not_key=!e$dc_profile_cardinality(x)$unique_candidate[1])
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
