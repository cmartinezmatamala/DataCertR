
dc_import_source <- function(path,...) {
 d <- dc_detect_format(path); reg <- dc_import_registry(); family <- reg$family[match(d$extension,reg$format)]
 if (identical(d$format,"spreadsheetml")) {
   before <- dc_source_provenance(path); x <- dc_read_spreadsheetml(path,...)
   if (!dc_verify_source(before)) dc_import_error("Source changed during import.","SOURCE_CHANGED")
   result <- dc_import_result(path,"spreadsheetml",x$data); x$data <- NULL
   result$source$detection <- d; result$spreadsheetml <- x; result$provenance <- before; result$component_provenance <- list(); return(result)
 }
 if(is.na(family)||d$status %in% c('EMPTY','MISMATCH','UNKNOWN','UNSUPPORTED')) dc_import_error('Unsupported source.','FORMAT_REJECTED')
 before <- dc_source_provenance(path)
 components <- if(identical(d$extension,'shp')) dc_shapefile_components(path) else NULL
 side <- if(!is.null(components)) lapply(components$path[!is.na(components$path)],dc_source_provenance) else list()
 result <- switch(family,tabular=dc_read_tabular(path,...),statistical=dc_read_statistical(path,...),structured=dc_read_structured(path,...),spatial=dc_read_spatial(path,...))
 if(!dc_verify_source(before)||!all(vapply(side,dc_verify_source,logical(1)))) dc_import_error('Source changed during import.','SOURCE_CHANGED')
 result$provenance <- before; result$component_provenance <- side; result
}

