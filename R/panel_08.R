
dc_spacetime_join <- function(x,g,id,time,geometry_time=NULL) {
 if(inherits(x,'sf')) stop('Panel must be nonspatial'); if(!dc_panel_keys(x,id,time)$valid) stop('Duplicate panel keys'); dc_spatial_input(g,id)
 if(!is.null(geometry_time)) { if(!dc_panel_keys(sf::st_drop_geometry(g),id,geometry_time)$valid) stop('Duplicate geometry keys') } else if(anyDuplicated(g[[id]])) stop('Duplicate territory')
 idx <- vapply(seq_len(nrow(x)),function(i) { k <- which(g[[id]]==x[[id]][i]); if(!is.null(geometry_time)) k <- k[g[[geometry_time]][k]==x[[time]][i]]; if(length(k)) k else NA_integer_ },integer(1))
 list(data=sf::st_sf(x[!is.na(idx),,drop=FALSE],geometry=sf::st_geometry(g)[idx[!is.na(idx)]]),unmatched=which(is.na(idx)),geometry_index=idx,static_geometry=is.null(geometry_time))
}

