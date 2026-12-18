testthat::test_that("Historical 07.6", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(rows=nrow(e$dc_link_stack(list(a=data.frame(id='a'),b=data.frame(id='b'))))==2, source=identical(e$dc_link_stack(list(a=data.frame(id='a')))$.dc_source,'a'), reject=fails(e$dc_link_stack(list(a=data.frame(id='a'),b=data.frame(id=1)))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
