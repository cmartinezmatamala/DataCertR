testthat::test_that("Historical 05.7", {
 (function() {
 e <- asNamespace("DataCertR")
 x <- data.frame(a=c(1,2,3,NA),b=c('a','NA','b','a'),c=1:4); names(x)[3] <- 'a'; original <- x
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
 checks <- c(label=identical(e$dc_profile_semantics(data.frame(a=I(structure(1:2,label='Age'))))[[1]]$label,'Age'),levels=identical(e$dc_profile_semantics(data.frame(a=factor('a')))[[1]]$levels,'a'),positions=length(e$dc_profile_semantics(x))==3)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
