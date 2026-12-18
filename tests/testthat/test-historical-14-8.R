testthat::test_that("Historical 14.8", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
r<-structure(list(sections=list(e$dc_report_section('Test',data.frame(a='<script>')))),class='datacertr_report');r$hash<-e$dc_trace_hash(r$sections);p<-tempfile();e$dc_report_export(r,p,'html');
checks <- c(escaped=any(grepl('&lt;script&gt;',readLines(p),fixed=TRUE)),overwrite=fails(e$dc_report_export(r,p,'html')),formats=all(vapply(c('md','csv','json','rds'),function(f){q<-tempfile();e$dc_report_export(r,q,f);file.exists(q)},logical(1))))
 qj<-tempfile(); qr<-tempfile(); e$dc_report_export(r,qj,"json"); e$dc_report_export(r,qr,"rds"); j<-jsonlite::read_json(qj,simplifyVector=FALSE); checks<-c(checks,json_content=identical(j$hash,r$hash)&&identical(j$sections[[1]]$title,"Test"),rds_class=identical(readRDS(qr),r)); unlink(c(qj,qr))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
