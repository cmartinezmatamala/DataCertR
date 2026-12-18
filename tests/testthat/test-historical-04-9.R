testthat::test_that("Import dispatch fixtures", {
 (function(){
 e<-asNamespace("DataCertR")
  f <- tempfile(); dir.create(f); on.exit(unlink(f,recursive=TRUE),add=TRUE); writeLines(c('id,x','001,2'),file.path(f,'a.csv')); saveRDS(data.frame(x=1),file.path(f,'a.rds')); writeLines('{"id":"001"}',file.path(f,'a.json')); writeLines('%PDF-1.7',file.path(f,'bad.csv'))
 a <- e$dc_import_source(file.path(f,'a.csv')); b <- e$dc_import_source(file.path(f,'a.rds'),trusted=TRUE); c <- e$dc_import_source(file.path(f,'a.json'))
 fails <- function(x) tryCatch({force(x);FALSE},error=function(z) TRUE)
 checks <- c(csv=a$data$id=='001',rds=b$data$x==1,json=c$data$id=='001',provenance=e$dc_verify_source(a$provenance),trust=fails(e$dc_import_source(file.path(f,'a.rds'))),mismatch=fails(e$dc_import_source(file.path(f,'bad.csv'))))
 for(i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]),info=names(checks)[i])
 })()
})
