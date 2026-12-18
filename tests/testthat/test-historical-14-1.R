testthat::test_that("Historical 14.1", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)

checks <- c(section=e$dc_report_section('A',data.frame(x=1))$title=='A',escape=e$dc_report_escape('<x>')=='&lt;x&gt;',invalid=fails(e$dc_report_section('',data.frame())))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
