testthat::test_that("Historical 08.5", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(design=inherits(e$dc_survey_design(data.frame(w=rep(2,4),y=1:4),e$dc_survey_spec('w')),'survey.design'), analytic=fails(e$dc_survey_design(data.frame(w=1:2),e$dc_survey_spec('w',weight_kind='analytic'))), fpc=fails(e$dc_survey_design(data.frame(w=1:2,f=0),e$dc_survey_spec('w',fpc='f'))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
