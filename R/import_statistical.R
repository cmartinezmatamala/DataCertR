
dc_read_spss <- function(path, ...) {
 if(!requireNamespace('haven',quietly=TRUE)) dc_import_error('Install haven.','DEPENDENCY_REQUIRED')
 haven::read_sav(dc_import_path(path),user_na=TRUE,.name_repair='minimal',...)
}
dc_read_stata <- function(path, ...) {
 if(!requireNamespace('haven',quietly=TRUE)) dc_import_error('Install haven.','DEPENDENCY_REQUIRED')
 haven::read_dta(dc_import_path(path),.name_repair='minimal',...)
}
dc_read_sas <- function(path, catalog_file=NULL, ...) {
 if(!requireNamespace('haven',quietly=TRUE)) dc_import_error('Install haven.','DEPENDENCY_REQUIRED')
 if(!is.null(catalog_file)) catalog_file <- dc_import_path(catalog_file)
 haven::read_sas(dc_import_path(path),catalog_file=catalog_file,.name_repair='minimal',...)
}
dc_read_rds <- function(path, trusted=FALSE) {
 if(!identical(trusted,TRUE)) dc_import_error('Explicit trust required for R serialization.','TRUST_REQUIRED')
 x <- readRDS(dc_import_path(path))
 if(!is.data.frame(x)) dc_import_error('Only data frames are supported.','OBJECT_UNSUPPORTED')
 x
}
dc_extract_stat_metadata <- function(data) {
 list(dataset_attributes=attributes(data)[setdiff(names(attributes(data)),c('names','row.names'))], variables=lapply(seq_along(data),function(i) list(index=i,name=names(data)[i],type=typeof(data[[i]]),class=class(data[[i]]),attributes=attributes(data[[i]]))))
}
dc_read_statistical <- function(path, ...) {
 path <- dc_import_path(path); d <- dc_detect_format(path)
 if(is.na(d$extension) || !d$extension %in% c('sav','zsav','dta','sas7bdat','rds','rdata') || d$status %in% c('EMPTY','MISMATCH','UNKNOWN','UNSUPPORTED')) dc_import_error('Not an eligible statistical source.','FORMAT_REJECTED')
 warnings <- character()
 data <- withCallingHandlers(switch(d$extension,sav=dc_read_spss(path,...),zsav=dc_read_spss(path,...),dta=dc_read_stata(path,...),sas7bdat=dc_read_sas(path,...),rds=dc_read_rds(path,...),rdata=dc_read_rdata(path,...)),warning=function(w) {warnings <<- c(warnings,conditionMessage(w)); invokeRestart('muffleWarning')})
 result <- dc_import_result(path,d$extension,data,warnings); result$source$detection <- d; result$metadata <- dc_extract_stat_metadata(data); result
}

