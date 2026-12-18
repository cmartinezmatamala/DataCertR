
dc_spatial_integrity <- function(x,id) {
 dc_spatial_input(x,id); valid <- sf::st_is_valid(x); empty <- sf::st_is_empty(x); wkb <- sf::st_as_binary(sf::st_geometry(x)); h <- vapply(wkb,function(v) digest::digest(v,algo='sha256'),character(1)); list(invalid=which(!is.na(valid)&!valid),unknown=which(is.na(valid)),empty=which(empty),duplicate_id=which(duplicated(x[[id]])|duplicated(x[[id]],fromLast=TRUE)),duplicate_binary=which(duplicated(h)|duplicated(h,fromLast=TRUE)))
}

