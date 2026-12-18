testthat::test_that("Historical 07.1", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(valid=identical(e$dc_link_input(data.frame(a=1)),data.frame(a=1)), reject=fails(e$dc_link_input(list())), pairs=nrow(e$dc_link_pairs(data.frame(a=1:2),data.frame(a=1:3)))==6, limit=fails(e$dc_link_pairs(data.frame(a=1:2),data.frame(a=1:3),5)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
