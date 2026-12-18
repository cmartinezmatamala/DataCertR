testthat::test_that("Historical 08.3", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(counts=identical(as.integer(e$dc_survey_strata(data.frame(w=1:3,h=c('a','a','b')),e$dc_survey_spec('w','h'))),c(2L,1L)), missing=fails(e$dc_survey_strata(data.frame(w=1,h=NA_character_),e$dc_survey_spec('w','h'))), implicit=sum(e$dc_survey_strata(data.frame(w=1:2),e$dc_survey_spec('w')))==2)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
