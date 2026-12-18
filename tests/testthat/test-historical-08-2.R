testthat::test_that("Historical 08.2", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(equal=e$dc_survey_weights(data.frame(w=c(2,2)),e$dc_survey_spec('w'))$kish==2, zero=fails(e$dc_survey_weights(data.frame(w=0),e$dc_survey_spec('w'))), missing=fails(e$dc_survey_weights(data.frame(w=NA_real_),e$dc_survey_spec('w'))), unequal=e$dc_survey_weights(data.frame(w=c(1,3)),e$dc_survey_spec('w'))$kish<2)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
