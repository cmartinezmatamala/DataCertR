testthat::test_that("Historical 07.7", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(left=nrow(e$dc_link_join(data.frame(a=1:2),data.frame(b=3),data.frame(left=1,right=1,status='ACCEPT')))==2, unmatched=is.na(e$dc_link_join(data.frame(a=1:2),data.frame(b=3),data.frame(left=1,right=1,status='ACCEPT'))$b[2]), reject=fails(e$dc_link_join(data.frame(a=1),data.frame(a=2),data.frame(left=1,right=1,status='ACCEPT'))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
