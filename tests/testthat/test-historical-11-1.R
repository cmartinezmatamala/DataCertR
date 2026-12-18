testthat::test_that("Historical 11.1", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(id=c('C03','C04'),state=c('PASS','FAIL')); checks <- c(catalog=nrow(e$dc_ind_catalog())==24, mass=e$dc_ind_mass(x)[['p']]==1, duplicate=fails(e$dc_ind_input(rbind(x,x))), invalid=fails(e$dc_ind_mass(x,c(0,0))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
