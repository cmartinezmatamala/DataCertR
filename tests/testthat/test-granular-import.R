testthat::test_that("Granular import checks", {
 e<-asNamespace("DataCertR")
p<-tempfile(); dir.create(p); 
expect_error(e$dc_import_path('')); expect_error(e$dc_import_path(file.path(p,'absent')))
expect_equal(nrow(e$dc_inventory_sources(p)),0)
f<-file.path(p,'x.csv'); writeLines(c('a,b','1,2'),f); expect_error(e$dc_read_signature(f,0)); expect_error(e$dc_read_delimited(f,encoding=NA_character_)); expect_error(e$dc_read_delimited(f,sep='xx'))
r<-e$dc_source_provenance(f); unlink(f); expect_false(e$dc_verify_source(r))
expect_identical(e$dc_detect_signature(charToRaw('X\n')),'r_serialization'); expect_true(is.na(e$dc_detect_structure(as.raw(1)))); expect_true(is.na(e$dc_detect_structure(as.raw(255)))); expect_true(is.na(e$dc_detect_structure(charToRaw('   '))))
for(i in seq_along(c('UTF-8-BOM','UTF-16LE','UTF-16BE'))) { b<-list(c(239,187,191),c(255,254),c(254,255))[[i]]; writeBin(as.raw(b),f); expect_identical(e$dc_detect_encoding(f),c('UTF-8-BOM','UTF-16LE','UTF-16BE')[i]) }
writeLines('{"a":1}',f); expect_identical(e$dc_detect_format(f)$status,'MISMATCH')
f<-file.path(p,'x.rds'); saveRDS(data.frame(a=1),f,compress=FALSE); expect_identical(e$dc_detect_format(f)$signature,'r_serialization')

unlink(p,recursive=TRUE)

})
