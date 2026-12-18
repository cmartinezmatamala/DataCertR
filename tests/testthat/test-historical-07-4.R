testthat::test_that("Historical 07.4", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(same=e$dc_link_approx(data.frame(id='abc'),data.frame(id='abc'),'id')$score==1, near=abs(e$dc_link_approx(data.frame(id='abc'),data.frame(id='abd'),'id')$score-2/3)<1e-10, review=e$dc_link_approx(data.frame(id='abc'),data.frame(id='abc'),'id')$status=='REVIEW', invalid=fails(e$dc_link_approx(data.frame(id='a'),data.frame(id='a'),'id',2)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
