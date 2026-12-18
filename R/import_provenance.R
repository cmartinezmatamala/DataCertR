
dc_source_provenance <- function(path,origin=NA_character_) {
 path <- dc_import_path(path); stopifnot(length(origin)==1L,is.character(origin))
 if(!requireNamespace('digest',quietly=TRUE)) dc_import_error('Install digest.','DEPENDENCY_REQUIRED')
 a <- file.info(path); h <- digest::digest(file=path,algo='sha256',serialize=FALSE); b <- file.info(path)
 if(!identical(a$size,b$size)||!identical(a$mtime,b$mtime)) dc_import_error('Source changed during hashing.','SOURCE_CHANGED')
 data.frame(path=path,origin=origin,bytes=b$size,modified_utc=format(b$mtime,tz='UTC',usetz=TRUE),sha256=h,observed_utc=format(Sys.time(),tz='UTC',usetz=TRUE),stringsAsFactors=FALSE)
}
dc_verify_source <- function(record) {
 stopifnot(nrow(record)==1L); if(!file.exists(record$path)) return(FALSE)
 identical(dc_source_provenance(record$path)$sha256,record$sha256)
}

