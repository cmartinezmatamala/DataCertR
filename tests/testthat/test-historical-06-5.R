testthat::test_that("Historical 06.5", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(date=identical(e$dc_harm_date('2024-02-29'),as.Date('2024-02-29')), invalid=fails(e$dc_harm_date('2023-02-29')), trailing=fails(e$dc_harm_date('2024-01-01x')), explicit=identical(e$dc_harm_date('01/02/2024','%d/%m/%Y'),as.Date('2024-02-01')), quarter=identical(e$dc_harm_period(as.Date(c('2024-04-01',NA)),'quarter'),c('2024-Q2',NA_character_)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
