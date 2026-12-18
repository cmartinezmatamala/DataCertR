testthat::test_that("Historical 14.6", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
a<-e$dc_audit_data(data.frame(a=1:3),list(e$dc_audit_rule('r','C13','domain',list(column='a',lower=1))));
checks <- c(sections=length(e$dc_report_indicators(a))==3L,metrics=nrow(e$dc_report_indicators(a)[[1]]$table)==11L,weights=nrow(e$dc_report_indicators(a)[[3]]$table)==24L)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
