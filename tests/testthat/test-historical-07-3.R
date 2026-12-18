testthat::test_that("Historical 07.3", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(exact=nrow(e$dc_link_exact(data.frame(id=c('01','1')),data.frame(id='01'),'id'))==1, missing=nrow(e$dc_link_exact(data.frame(id=NA_character_),data.frame(id=NA_character_),'id'))==0, ambiguous=all(e$dc_link_exact(data.frame(id=c('a','a')),data.frame(id='a'),'id')$status=='REVIEW'))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
