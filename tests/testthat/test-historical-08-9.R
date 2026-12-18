testthat::test_that("Historical 08.9", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(result=local({x<-data.frame(w=rep(2,4),y=1:4);r<-e$dc_survey_prepare(x,e$dc_survey_spec('w'));inherits(r,'datacertr_survey_result')&&identical(r$design$variables,x)}), invalid=fails(e$dc_survey_prepare(data.frame(w=0),e$dc_survey_spec('w'))))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
