testthat::test_that("Recovered import stage 04.2", {
 (function(){
 e <- asNamespace("DataCertR")
 out <- tempfile(); dir.create(out); dir.create(file.path(out,'Fixtures')); on.exit(unlink(out,recursive=TRUE),add=TRUE)

 fixtures <- file.path(out,'Fixtures')
 make <- function(name,b) {p <- file.path(fixtures,name); writeBin(b,p); p}
 detect <- function(name,b) e$dc_detect_format(make(name,b))
 txt <- charToRaw
 a <- detect('a.csv',txt('x,y\n1,2\n')); b <- detect('b.tsv',txt('x\ty\n1\t2\n'))
 c <- detect('c.csv',txt('%PDF-1.7')); d <- detect('d.pdf',txt('%PDF-1.7'))
 z <- detect('empty.csv',raw()); j <- detect('j.json',txt('{"x":1}')); g <- detect('g.geojson',txt('{"type":"FeatureCollection"}'))
 x <- detect('x.xml',txt('<?xml version="1.0"?><x/>')); p <- detect('p.parquet',txt('PAR1'))
 k <- detect('k.xlsx',as.raw(c(80,75,3,4))); u <- detect('u.bin',as.raw(c(0,255,0,1)))
 s <- detect('s.sav',txt('$FL2')); zz <- detect('s.zsav',txt('$FL3')); r <- detect('r.rds',as.raw(c(31,139,8)))
 sh <- detect('s.shp',as.raw(c(0,0,39,10))); db <- detect('g.gpkg',c(txt('SQLite format 3'),as.raw(0)))
 ol <- detect('o.xls',as.raw(c(208,207,17,224,161,177,26,225))); dt <- detect('d.dta',txt('<stata_dta>'))
 checks <- c(csv=a$status=='PROBABLE' && a$format=='csv',tsv=b$structure=='tsv_like',pdf_mismatch=c$status=='MISMATCH',pdf_unsupported=d$status=='UNSUPPORTED',empty=z$status=='EMPTY',json=j$status=='PROBABLE',geojson=g$status=='PROBABLE',xml=x$status=='PROBABLE',parquet=p$signature=='parquet',zip_ambiguous=k$status=='AMBIGUOUS',unknown=u$status=='UNKNOWN',sav=s$signature=='sav',zsav=zz$signature=='zsav',gzip_ambiguous=r$status=='AMBIGUOUS',shp=sh$signature=='shp',sqlite_ambiguous=db$status=='AMBIGUOUS',ole_ambiguous=ol$status=='AMBIGUOUS',dta=dt$signature=='dta',class=inherits(a,'datacertr_format_detection'),upper_extension=e$dc_detect_extension('A.CSV')=='csv',unknown_extension=is.na(e$dc_detect_extension('a.bin')),extension_only=detect('a.sas7bdat',as.raw(c(0,1)))$status=='AMBIGUOUS',bom=detect('bom.csv',c(as.raw(c(239,187,191)),txt('x,y\n1,2')))$status=='PROBABLE',no_false_confirmation=all(vapply(list(a,b,c,d,z,j,g,x,p,k,u,s,zz,r,sh,db,ol,dt),function(v) v$status!='CONFIRMED',logical(1))))

 for(j in seq_along(checks)) testthat::expect_true(isTRUE(checks[[j]]),info=names(checks)[j])
 })()
})
