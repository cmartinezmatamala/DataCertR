
dc_read_json <- function(path) {
 if(!requireNamespace('jsonlite',quietly=TRUE)) dc_import_error('Install jsonlite.','DEPENDENCY_REQUIRED')
 jsonlite::fromJSON(dc_import_path(path),simplifyVector=FALSE,simplifyDataFrame=FALSE,simplifyMatrix=FALSE,bigint_as_char=TRUE)
}
dc_read_xml <- function(path) {
 if(!requireNamespace('xml2',quietly=TRUE)) dc_import_error('Install xml2.','DEPENDENCY_REQUIRED')
 xml2::read_xml(dc_import_path(path),options='NONET')
}
dc_read_parquet <- function(path) {
 if(!requireNamespace('arrow',quietly=TRUE)) dc_import_error('Install arrow.','DEPENDENCY_REQUIRED')
 arrow::read_parquet(dc_import_path(path),as_data_frame=FALSE)
}
dc_validate_structure <- function(data,format) {
 ok <- switch(format,json=TRUE,xml=inherits(data,'xml_document'),parquet=inherits(data,'Table'),FALSE)
 if(!isTRUE(ok)) dc_import_error('Unexpected parsed structure.','OBJECT_UNSUPPORTED')
 invisible(TRUE)
}
dc_extract_structured_metadata <- function(data,format) {
 switch(format,json=list(type=typeof(data),length=length(data),names=names(data)),xml=list(root=xml2::xml_name(xml2::xml_root(data)),namespaces=xml2::xml_ns(data)),parquet=list(schema=data$schema$ToString(),rows=data$num_rows,columns=data$num_columns))
}
dc_read_structured <- function(path) {
 path <- dc_import_path(path); d <- dc_detect_format(path)
 if(is.na(d$extension) || !d$extension %in% c('json','xml','parquet') || d$status %in% c('EMPTY','MISMATCH','UNKNOWN','UNSUPPORTED')) dc_import_error('Not an eligible structured source.','FORMAT_REJECTED')
 warnings <- character()
 data <- withCallingHandlers(switch(d$extension,json=dc_read_json(path),xml=dc_read_xml(path),parquet=dc_read_parquet(path)),warning=function(w) {warnings <<- c(warnings,conditionMessage(w)); invokeRestart('muffleWarning')})
 dc_validate_structure(data,d$extension)
 result <- dc_import_result(path,d$extension,data,warnings); result$source$detection <- d; result$metadata <- dc_extract_structured_metadata(data,d$extension); result
}

