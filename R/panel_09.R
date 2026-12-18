
dc_panel_spatial_audit <- function(x,id,time,periods,g=NULL,geometry_time=NULL,dictionary=NULL) {
 keys <- dc_panel_keys(x,id,time); if(!keys$valid) stop('Duplicate panel keys'); structure(list(keys=keys,balance=dc_panel_balance(x,id,time,periods),gaps=dc_panel_gaps(x,id,time,periods),comparability=if(!is.null(dictionary)) dc_panel_comparability(dictionary) else NULL,spatial=if(!is.null(g)) dc_spatial_integrity(g,id) else NULL,linkage=if(!is.null(g)) dc_spacetime_join(x,g,id,time,geometry_time) else NULL,source_hash=digest::digest(x,algo='sha256'),geometry_hash=if(!is.null(g)) digest::digest(g,algo='sha256') else NULL),class='datacertr_panel_audit')
}

