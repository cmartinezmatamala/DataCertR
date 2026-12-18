
dc_spatial_layers <- function(path) {
 if(!requireNamespace('sf',quietly=TRUE)) dc_import_error('Install sf.','DEPENDENCY_REQUIRED')
 sf::st_layers(dc_import_path(path))
}
dc_shapefile_components <- function(path) {
 path <- dc_import_path(path)
 stem <- tools::file_path_sans_ext(basename(path))
 files <- list.files(dirname(path),full.names=TRUE)
 files <- files[tolower(tools::file_path_sans_ext(basename(files)))==tolower(stem)]
 ext <- tolower(tools::file_ext(files))
 required <- c('shp','shx','dbf'); optional <- c('prj','cpg')
 if(anyDuplicated(ext[ext %in% c(required,optional)])) dc_import_error('Ambiguous components.','COMPONENT_AMBIGUOUS')
 data.frame(extension=c(required,optional),required=c(rep(TRUE,3),rep(FALSE,2)),path=files[match(c(required,optional),ext)],stringsAsFactors=FALSE)
}
dc_validate_geometry <- function(data) {
 stopifnot(inherits(data,'sf'))
 valid <- sf::st_is_valid(data,NA_on_exception=TRUE)
 list(valid=valid,invalid=sum(!valid,na.rm=TRUE),unknown=sum(is.na(valid)),empty=sum(sf::st_is_empty(data),na.rm=TRUE))
}
dc_validate_crs <- function(data) {
 crs <- sf::st_crs(data)
 list(known=!is.na(crs),epsg=crs$epsg,wkt=crs$wkt)
}
dc_extract_spatial_metadata <- function(data) {
 list(rows=nrow(data),columns=ncol(data),geometry_types=unique(as.character(sf::st_geometry_type(data))),bbox=sf::st_bbox(data),crs=dc_validate_crs(data),geometry=dc_validate_geometry(data))
}
dc_read_spatial <- function(path,layer=NULL) {
 path <- dc_import_path(path); d <- dc_detect_format(path)
 if(is.na(d$extension) || !d$extension %in% c('gpkg','shp','geojson') || d$status %in% c('EMPTY','MISMATCH','UNKNOWN','UNSUPPORTED')) dc_import_error('Not an eligible spatial source.','FORMAT_REJECTED')
 components <- NULL
 if(d$extension=='shp') { components <- dc_shapefile_components(path); if(any(is.na(components$path[components$required]))) dc_import_error('Missing shapefile components.','COMPONENT_MISSING') }
 warnings <- character()
 data <- withCallingHandlers({
 layers <- dc_spatial_layers(path)
 expected <- switch(d$extension,gpkg='GPKG',shp='ESRI Shapefile',geojson='GeoJSON')
 if(!identical(layers$driver,expected)) dc_import_error('Unexpected GDAL driver.','FORMAT_REJECTED')
 if(is.null(layer)) { if(length(layers$name)!=1L) dc_import_error('Select one layer explicitly.','LAYER_REQUIRED'); layer <- layers$name[1L] }
 if(!is.character(layer)||length(layer)!=1L||is.na(layer)||!layer %in% layers$name) dc_import_error('Unknown layer.','LAYER_INVALID')
 sf::st_read(path,layer=layer,quiet=TRUE,stringsAsFactors=FALSE,promote_to_multi=FALSE,int64_as_string=TRUE)
 },warning=function(w){warnings <<- c(warnings,conditionMessage(w)); invokeRestart('muffleWarning')})
 if(!inherits(data,'sf')) dc_import_error('Layer has no spatial geometry.','OBJECT_UNSUPPORTED')
 result <- dc_import_result(path,d$extension,data,warnings); result$source$detection <- d; result$source$layer <- layer; result$source$components <- components; result$metadata <- dc_extract_spatial_metadata(data); result
}

