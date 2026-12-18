testthat::test_that("Historical 11.6", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
d<-e$dc_ind_catalog(); w<-e$dc_ind_weights('M02'); checks <- c(uniform=isTRUE(all.equal(sum(e$dc_ind_weights()),1)),dimension=length(unique(round(tapply(w,d$dimension,sum),12)))==1,critical=e$dc_ind_weights('M03')[['C03']]==2*e$dc_ind_weights('M03')[['C04']],custom=identical(e$dc_ind_weights('M04',setNames(rep(1,24),d$id)),e$dc_ind_weights()),invalid=fails(e$dc_ind_weights('M04')))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
