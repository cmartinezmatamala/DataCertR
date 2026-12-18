testthat::test_that("Historical 14.7", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
a<-e$dc_audit_data(data.frame(a=1:3),list(e$dc_audit_rule('r','C13','domain',list(column='a',lower=1))));
checks <- c(level=e$dc_report_certification(a)[[1]]$table$level=='L0',criteria=nrow(e$dc_report_certification(a)[[2]]$table)==24L,invalid=fails(e$dc_report_certification(list())))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
