testthat::test_that("Historical 08.8", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(stable=local({x<-data.frame(w=1:3);s<-e$dc_survey_spec('w');identical(e$dc_survey_audit(x,s)$hash,e$dc_survey_audit(x,s)$hash)}), changed=local({s<-e$dc_survey_spec('w');e$dc_survey_audit(data.frame(w=1:3),s)$hash!=e$dc_survey_audit(data.frame(w=2:4),s)$hash}), singleton=e$dc_survey_audit(data.frame(w=1:2,p=1),e$dc_survey_spec('w',psu='p'))$status=='REVIEW')
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
