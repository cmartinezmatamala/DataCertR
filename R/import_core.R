dc_import_error <- function(message, code) {
  stop(structure(list(message=message, call=NULL, code=code),
    class=c("datacertr_import_error", "error", "condition")))
}
dc_import_path <- function(path) {
  if (!is.character(path) || length(path)!=1L || is.na(path) || !nzchar(path))
    dc_import_error("Expected one nonempty local path.", "INVALID_PATH")
  if (!file.exists(path) || dir.exists(path))
    dc_import_error("Source is not an existing file.", "SOURCE_NOT_FILE")
  if (file.access(path, 4L)!=0L)
    dc_import_error("Source is not readable.", "SOURCE_UNREADABLE")
  normalizePath(path, winslash="/", mustWork=TRUE)
}
dc_import_registry <- function() {
  data.frame(format=c("csv","tsv","txt","xlsx","xls","sav","zsav","dta","sas7bdat","rds","rdata","json","xml","parquet","gpkg","shp","geojson"),
    family=c(rep("tabular",5),rep("statistical",6),rep("structured",3),rep("spatial",3)),
    status="PLANNED", stringsAsFactors=FALSE)
}
dc_import_result <- function(path, format, data, warnings=character()) {
  structure(list(data=data, source=list(path=path, format=format),
    warnings=warnings, status="READ"), class="datacertr_import_result")
}
