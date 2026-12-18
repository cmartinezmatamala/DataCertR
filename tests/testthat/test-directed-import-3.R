testthat::test_that("Recovered import stage 04.3", {
 (function(){
 e <- asNamespace("DataCertR")
 out <- tempfile(); dir.create(out); dir.create(file.path(out,'Fixtures')); on.exit(unlink(out,recursive=TRUE),add=TRUE)

 make <- function(n,s) {p <- file.path(out,'Fixtures',n); writeBin(charToRaw(s),p); p}
 a <- make('a.csv','id,id,value\n001,002,NA\n003,004,\n'); b <- make('b.tsv','x\ty\n1\t2\n'); c <- make('c.txt','x;y\n1;2,5\n'); q <- make('q.csv','x,y\n"a,b",c\n'); bad <- make('bad.csv','x,y\n1,2\n3\n'); pdf <- make('pdf.csv','%PDF-1.7'); empty <- make('empty.csv','')
 err <- function(expr,code) tryCatch({force(expr);FALSE},datacertr_import_error=function(z) identical(z$code,code))
 x <- e$dc_read_tabular(a); y <- e$dc_read_tabular(b); z <- e$dc_read_tabular(c,sep=';',colClasses=c('character','numeric'),dec=',')
 checks <- c(csv=inherits(x,'datacertr_import_result'),names=identical(names(x$data),c('id','id','value')),leading_zero=x$data[[1]][1]=='001',literal_na=x$data[[3]][1]=='NA',empty_string=x$data[[3]][2]=='',tsv=y$data[[2]][1]=='2',decimal=z$data[[2]][1]==2.5,quoted=e$dc_read_tabular(q)$data[[1]][1]=='a,b',irregular=err(e$dc_read_tabular(bad,sep=','),'IRREGULAR_RECORDS'),pdf=err(e$dc_read_tabular(pdf),'FORMAT_REJECTED'),empty=err(e$dc_read_tabular(empty),'FORMAT_REJECTED'),encoding=e$dc_detect_encoding(a)=='UTF-8',delimiter=e$dc_detect_delimiter(b)=='\t',source=identical(x$source$format,'csv'),status=x$status=='READ')
 # Actual Excel fixtures from readxl, when available. No synthetic signature counts as a workbook.
 excel <- data.frame(format=c('xlsx','xls'),status='NOT_RUN',reason='readxl or example unavailable')
 if(requireNamespace('readxl',quietly=TRUE)) for(i in seq_len(nrow(excel))) {
  p <- system.file('extdata',paste0('datasets.',excel$format[i]),package='readxl')
  if(nzchar(p) && file.exists(p)) {
   dest <- file.path(out,'Fixtures',basename(p)); stopifnot(file.copy(p,dest))
   sheets <- e$dc_excel_sheets(dest); obj <- e$dc_read_tabular(dest,sheet=sheets[1]); ok <- length(sheets)>0 && is.data.frame(obj$data) && nrow(obj$data)>0
   checks <- c(checks,setNames(ok,paste0('excel_',excel$format[i])))
   if(length(sheets)>1L) checks <- c(checks,setNames(err(e$dc_read_tabular(dest),'SHEET_REQUIRED'),paste0('sheet_required_',excel$format[i])))
   excel$status[i] <- if(ok) 'PASS' else 'FAIL'; excel$reason[i] <- 'readxl bundled example'
  }
 }

 for(j in seq_along(checks)) testthat::expect_true(isTRUE(checks[[j]]),info=names(checks)[j])
 })()
})
