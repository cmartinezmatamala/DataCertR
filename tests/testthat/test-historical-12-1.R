testthat::test_that("Historical 12.1", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x<-data.frame(id=e$dc_ind_catalog()$id,state='PASS'); w<-e$dc_ind_weights(); checks <- c(valid=nrow(e$dc_cert_input(x))==24,partial=fails(e$dc_cert_input(x[-1,])),weights=length(e$dc_cert_weight(x,w))==24,invalid=fails(e$dc_cert_weight(x,-w)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
