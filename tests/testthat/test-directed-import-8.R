testthat::test_that("Recovered import stage 04.8", {
 (function(){
 e <- asNamespace("DataCertR")
 out <- tempfile(); dir.create(out); dir.create(file.path(out,'Fixtures')); on.exit(unlink(out,recursive=TRUE),add=TRUE)

 f <- file.path(out,'Fixtures','data.csv'); writeLines(c('a,b','1,2'),f); a <- e$dc_source_provenance(f,'synthetic'); b <- e$dc_source_provenance(f,'synthetic'); writeLines('changed',f)
 checks <- c(hash=nchar(a$sha256)==64,stable=identical(a$sha256,b$sha256),changed=!e$dc_verify_source(a),current=e$dc_verify_source(e$dc_source_provenance(f)),origin=a$origin=='synthetic',bytes=a$bytes>0)

 for(j in seq_along(checks)) testthat::expect_true(isTRUE(checks[[j]]),info=names(checks)[j])
 })()
})
