testthat::test_that("Historical 11.7", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
d<-e$dc_ind_catalog(); x<-data.frame(id=d$id,state='PASS'); a<-e$dc_ind_dimensions(x,e$dc_ind_weights()); checks<-c(allpass=all(a$I01==1),dimensions=nrow(a)==9,partial=fails(e$dc_ind_dimensions(x[-1,],e$dc_ind_weights())))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
