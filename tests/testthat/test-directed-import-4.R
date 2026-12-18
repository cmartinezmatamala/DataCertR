testthat::test_that("Recovered import stage 04.4", {
 (function(){
 e <- asNamespace("DataCertR")
 out <- tempfile(); dir.create(out); dir.create(file.path(out,'Fixtures')); on.exit(unlink(out,recursive=TRUE),add=TRUE)

 fixture <- function(n) file.path(out,'Fixtures',n)
 err <- function(expr,code) tryCatch({force(expr);FALSE},datacertr_import_error=function(z) identical(z$code,code))
 x <- data.frame(id=c(1,2),date=as.Date(c('2020-01-01','2020-01-02'))); attr(x$id,'label') <- 'Identifier'
 r <- fixture('data.rds'); saveRDS(x,r); obj <- e$dc_read_statistical(r,trusted=TRUE)
 bad <- fixture('bad.rds'); saveRDS(1,bad); pdf <- fixture('bad.sav'); writeBin(charToRaw('%PDF-1.7'),pdf)
 checks <- c(rds=identical(obj$data,x),trust=err(e$dc_read_statistical(r),'TRUST_REQUIRED'),object=err(e$dc_read_statistical(bad,trusted=TRUE),'OBJECT_UNSUPPORTED'),pdf=err(e$dc_read_statistical(pdf),'FORMAT_REJECTED'),metadata=identical(obj$metadata$variables[[1]]$attributes$label,'Identifier'),date=inherits(obj$data$date,'Date'),result=inherits(obj,'datacertr_import_result'),status=obj$status=='READ')
 formats <- data.frame(format=c('sav','zsav','dta','sas7bdat','rds'),status=c(rep('NOT_RUN',4),'PASS'))
 if(requireNamespace('haven',quietly=TRUE)) {
  s <- data.frame(v=haven::labelled_spss(c(1,9),labels=c(Yes=1,Missing=9),na_values=9,label='Response'))
  for(fmt in c('sav','zsav')) {
   p <- fixture(paste0('data.',fmt)); haven::write_sav(s,p,compress=if(fmt=='zsav') 'zsav' else 'byte'); y <- e$dc_read_statistical(p)
   z <- c(inherits(y$data$v,'haven_labelled_spss'),identical(as.numeric(attr(y$data$v,'na_values')),9),identical(attr(y$data$v,'label'),'Response'),identical(as.numeric(attr(y$data$v,'labels')),c(1,9)))
   checks <- c(checks,setNames(z,paste0(fmt,c('_class','_missing','_label','_values')))); formats$status[formats$format==fmt] <- if(all(z)) 'PASS' else 'FAIL'
  }
  p <- fixture('data.dta'); haven::write_dta(data.frame(v=haven::labelled(c(1,haven::tagged_na('a')),c(Yes=1),label='Response')),p); y <- e$dc_read_statistical(p)
  z <- c(identical(attr(y$data$v,'label'),'Response'),haven::is_tagged_na(y$data$v[2]),identical(haven::na_tag(y$data$v[2]),'a')); checks <- c(checks,setNames(z,c('dta_label','dta_missing','dta_tag'))); formats$status[3] <- if(all(z)) 'PASS' else 'FAIL'
  p <- fixture('data.sas7bdat'); haven::write_sas(data.frame(id=c(1,2)),p); y <- e$dc_read_statistical(p); z <- identical(as.numeric(y$data$id),c(1,2)); checks <- c(checks,sas=z); formats$status[4] <- if(z) 'PASS' else 'FAIL'
 }

 for(j in seq_along(checks)) testthat::expect_true(isTRUE(checks[[j]]),info=names(checks)[j])
 })()
})
