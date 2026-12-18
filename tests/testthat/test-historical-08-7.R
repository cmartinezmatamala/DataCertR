testthat::test_that("Historical 08.7", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(precision=local({d<-e$dc_survey_design(data.frame(w=rep(2,4),y=1:4),e$dc_survey_spec('w')); p<-e$dc_survey_precision(d,e$dc_survey_estimate(d,'y')); p$se>0&&p$lower<2.5&&p$upper>2.5}), invalid=fails(e$dc_survey_precision(NULL,NULL)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
