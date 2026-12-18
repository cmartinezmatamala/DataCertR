testthat::test_that("Historical 12.2", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x<-data.frame(id=e$dc_ind_catalog()$id,state='PASS'); w<-e$dc_ind_weights(); checks <- c(count=nrow(e$dc_cert_core(x))==5,ids=setequal(e$dc_cert_core(x)$id,c("C03","C16","C19","C20","C29")),pass=all(e$dc_cert_core(x)$state=="PASS"))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
