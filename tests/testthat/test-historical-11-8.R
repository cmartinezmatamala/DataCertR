testthat::test_that("Historical 11.8", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
d<-e$dc_ind_catalog(); x<-data.frame(id=d$id,state='PASS'); a<-e$dc_ind_sensitivity(x); checks<-c(models=nrow(a$values)==3,stable=all(a$span==0),custom=nrow(e$dc_ind_sensitivity(x,setNames(rep(1,24),d$id))$values)==4)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
