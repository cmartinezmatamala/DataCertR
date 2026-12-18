testthat::test_that("Historical 08.4", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(count=sum(e$dc_survey_psu(data.frame(w=1:3,p=c(1,1,2)),e$dc_survey_spec('w',psu='p'))$counts)==2, cross=fails(e$dc_survey_psu(data.frame(w=1:2,h=1:2,p=1),e$dc_survey_spec('w','h','p'))), nested=length(e$dc_survey_psu(data.frame(w=1:2,h=1:2,p=1),e$dc_survey_spec('w','h','p',nest=TRUE))$singletons)==2)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
