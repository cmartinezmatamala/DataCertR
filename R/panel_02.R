
dc_panel_keys <- function(x,id,time) {
 dc_panel_input(x,id,time); k <- x[c(id,time)]; d <- duplicated(k)|duplicated(k,fromLast=TRUE); list(valid=!any(d),duplicate_rows=which(d))
}

