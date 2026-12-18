testthat::test_that("Recovered import stage 04.5", {
 (function(){
 e <- asNamespace("DataCertR")
 out <- tempfile(); dir.create(out); dir.create(file.path(out,'Fixtures')); on.exit(unlink(out,recursive=TRUE),add=TRUE)

 deps <- c('jsonlite','xml2','arrow'); for(dep in deps) testthat::skip_if_not_installed(dep)
 fixture <- function(n) file.path(out,'Fixtures',n)
 fails <- function(expr) tryCatch({force(expr);FALSE},error=function(z) TRUE)
 j <- fixture('data.json'); writeLines('{"id":"001","nested":{"x":[1,null,true]},"big":9007199254740993}',j); a <- e$dc_read_structured(j)
 x <- fixture('data.xml'); writeLines('<root xmlns:p="urn:test" id="001"><p:item>value</p:item></root>',x); b <- e$dc_read_structured(x)
 q <- fixture('data.parquet'); arrow::write_parquet(data.frame(id=c('001','002'),value=c(1L,NA_integer_)),q); c <- e$dc_read_structured(q); tab <- as.data.frame(c$data)
 bad <- fixture('bad.json'); writeLines('{broken',bad); pdf <- fixture('bad.xml'); writeLines('%PDF-1.7',pdf); empty <- fixture('empty.json'); file.create(empty)
 checks <- c(json_nested=is.list(a$data$nested$x),json_null=is.null(a$data$nested$x[[2]]),json_id=identical(a$data$id,'001'),json_big=identical(a$data$big,'9007199254740993'),json_metadata=identical(a$metadata$type,'list'),xml_class=inherits(b$data,'xml_document'),xml_attr=identical(xml2::xml_attr(xml2::xml_root(b$data),'id'),'001'),xml_ns=any(as.character(b$metadata$namespaces)=='urn:test'),xml_text=identical(xml2::xml_text(xml2::xml_children(xml2::xml_root(b$data))),'value'),parquet_class=inherits(c$data,'Table'),parquet_id=identical(tab$id,c('001','002')),parquet_na=is.na(tab$value[2]),parquet_integer=is.integer(tab$value),parquet_rows=c$metadata$rows==2,parquet_schema=nzchar(c$metadata$schema),bad_json=fails(e$dc_read_structured(bad)),mismatch=fails(e$dc_read_structured(pdf)),empty=fails(e$dc_read_structured(empty)),result=inherits(a,'datacertr_import_result'),status=identical(c$status,'READ'))

 for(j in seq_along(checks)) testthat::expect_true(isTRUE(checks[[j]]),info=names(checks)[j])
 })()
})
