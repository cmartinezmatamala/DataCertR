testthat::test_that("Historical 07.2", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
checks <- c(unique=e$dc_link_keys(data.frame(id=c('01','1')),'id')$unique, missing=all(e$dc_link_keys(data.frame(id=c(NA_character_,'')),'id')$missing), duplicate=all(e$dc_link_keys(data.frame(id=c('a','a')),'id')$duplicate), reject=fails(e$dc_link_keys(data.frame(id=1),'id')))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
