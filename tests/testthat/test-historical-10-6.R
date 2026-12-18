testthat::test_that("Historical 10.6", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(a=1:3,b=2:4)
checks <- c(unique=e$dc_audit_unique(x,'a')$ok, duplicate=!e$dc_audit_unique(rbind(x,x[1,]),'a')$ok, reference=e$dc_audit_reference(data.frame(k='a'),'k',data.frame(k=c('a','b')),'k')$ok, orphan=!e$dc_audit_reference(data.frame(k='z'),'k',data.frame(k='a'),'k')$ok)
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
