testthat::test_that("Historical 14.3", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
p<-e$dc_profile_data(data.frame(a=c(1,NA),b=c('x','y')));
checks <- c(sections=length(e$dc_report_profile(p))==3L,rows=nrow(e$dc_report_profile(p)[[1]]$table)==2L,invalid=fails(e$dc_report_profile(list())))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
