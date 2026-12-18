testthat::test_that("Historical 10.1", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(a=1:3,b=2:4)
checks <- c(valid=identical(e$dc_audit_input(x),x), duplicate=fails(e$dc_audit_input(setNames(x,c('a','a')))), rule=e$dc_audit_rule('r','C13','domain')$id=='r', invalid=fails(e$dc_audit_rule('r','C99','domain')))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
