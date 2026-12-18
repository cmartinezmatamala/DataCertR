testthat::test_that("Historical 08.6", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(mean=abs(as.numeric(stats::coef(e$dc_survey_estimate(e$dc_survey_design(data.frame(w=rep(2,4),y=1:4),e$dc_survey_spec('w')),'y')))-2.5)<1e-8, total=abs(as.numeric(stats::coef(e$dc_survey_estimate(e$dc_survey_design(data.frame(w=rep(2,4),y=1:4),e$dc_survey_spec('w')),'y','total')))-20)<1e-8, binary=fails(e$dc_survey_estimate(e$dc_survey_design(data.frame(w=rep(2,4),y=1:4),e$dc_survey_spec('w')),'y','proportion')))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
