testthat::test_that("Historical 06.2", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(normal=identical(names(e$dc_harm_names(data.frame('A B'=1,check.names=FALSE))),'a_b'), explicit=identical(names(e$dc_harm_names(data.frame(a=1),c(a='z'))),'z'), collision=fails(e$dc_harm_names(data.frame(A=1,a=2))), unknown=fails(e$dc_harm_names(data.frame(a=1),c(b='z'))), empty=fails(e$dc_harm_names(data.frame(a=1),c(a=''))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
