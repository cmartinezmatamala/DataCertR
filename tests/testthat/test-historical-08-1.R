testthat::test_that("Historical 08.1", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(valid=inherits(e$dc_survey_spec('w'),'datacertr_survey_spec'), duplicate=fails(e$dc_survey_spec('w','w')), missing=fails(e$dc_survey_input(data.frame(a=1),e$dc_survey_spec('w'))), empty=fails(e$dc_survey_input(data.frame(w=numeric()),e$dc_survey_spec('w'))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
