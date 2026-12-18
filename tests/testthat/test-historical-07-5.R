testthat::test_that("Historical 07.5", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(score=e$dc_link_fs(matrix(TRUE,1),.8,.2,-1,1)$score==2, candidate=e$dc_link_fs(matrix(TRUE,1),.8,.2,-1,1)$status=='CANDIDATE', missing=e$dc_link_fs(matrix(NA,1),.8,.2,-1,1)$status=='REVIEW', invalid=fails(e$dc_link_fs(matrix(TRUE,1),1,.2,-1,1)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
