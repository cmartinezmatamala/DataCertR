testthat::test_that("Historical 12.5", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x<-data.frame(id=e$dc_ind_catalog()$id,state='PASS'); w<-e$dc_ind_weights(); checks <- c(full=e$dc_cert_level(x,w)$level=="L4",unknown=local({y<-x;y$state[y$id=="C04"]<-"UNDETERMINED";e$dc_cert_level(y,w)$level=="L0"}),zero=local({y<-x;y$state[y$id=="C04"]<-"FAIL";v<-w;v["C04"]<-0;e$dc_cert_level(y,v)$level=="L3"}),blocked=local({y<-x;y$state[y$id=="C03"]<-"FAIL";e$dc_cert_level(y,w)$level=="L0"}))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
