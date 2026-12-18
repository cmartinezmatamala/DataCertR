testthat::test_that("Historical 06.9", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(A=c('1','2'),B=c('a','b')); plan <- list(list(op='names',mapping=c(A='a',B='b')),list(op='type',column='a',target='integer'),list(op='categories',column='b',mapping=c(a='x',b='y'))); z <- e$dc_harmonize_data(x,plan,TRUE); checks <- c(result=identical(z$data,data.frame(a=1:2,b=c('x','y'))), original=identical(x,data.frame(A=c('1','2'),B=c('a','b'))), events=length(z$events)==3L, restore=identical(e$dc_harm_restore(z),x), reject=fails(e$dc_harmonize_data(x,list(list(op='bad',column='A')))), no_snapshot=fails(e$dc_harm_restore(e$dc_harmonize_data(x,list()))), empty=identical(e$dc_harmonize_data(data.frame(),list())$data,data.frame()))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
