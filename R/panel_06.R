
dc_spatial_input <- function(x,id) {
 if(!requireNamespace('sf',quietly=TRUE)||!inherits(x,'sf')||length(id)!=1L||!id%in%names(x)||anyDuplicated(names(x))||!is.character(x[[id]])||anyNA(x[[id]])||any(!nzchar(trimws(x[[id]])))||is.na(sf::st_crs(x))) stop('Invalid spatial input or missing CRS'); x
}

