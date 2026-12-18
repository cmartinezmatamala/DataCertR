testthat::test_that("Historical 05.2", {
 (function() {
 e <- asNamespace("DataCertR")
 x <- data.frame(a=c(1,2,3,NA),b=c('a','NA','b','a'),c=1:4); names(x)[3] <- 'a'; original <- x
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
 checks <- c(rows=nrow(e$dc_profile_types(x))==ncol(x),numeric=e$dc_profile_types(x)$candidate[1]=='numeric_candidate',duplicate=identical(e$dc_profile_types(x)$name,names(x)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
