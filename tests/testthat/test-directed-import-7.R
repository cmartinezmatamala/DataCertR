testthat::test_that("Recovered import stage 04.7", {
 (function(){
 e <- asNamespace("DataCertR")
 out <- tempfile(); dir.create(out); dir.create(file.path(out,'Fixtures')); on.exit(unlink(out,recursive=TRUE),add=TRUE)

 f <- file.path(out,'Fixtures'); writeLines(c('a,b','1,2'),file.path(f,'a.csv')); writeLines('%PDF-1.7',file.path(f,'b.csv')); file.create(file.path(f,'empty.csv')); writeLines('abc',file.path(f,'other.bin'))
 x <- e$dc_inventory_sources(f)
 checks <- c(count=nrow(x)==4,unique=!anyDuplicated(x$path),probable=x$status[basename(x$path)=='a.csv']=='PROBABLE',mismatch=x$status[basename(x$path)=='b.csv']=='MISMATCH',empty=x$status[basename(x$path)=='empty.csv']=='EMPTY',unknown=is.na(x$extension[basename(x$path)=='other.bin']),sizes=all(x$bytes>=0))

 for(j in seq_along(checks)) testthat::expect_true(isTRUE(checks[[j]]),info=names(checks)[j])
 })()
})
