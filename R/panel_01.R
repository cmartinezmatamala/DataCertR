
dc_panel_input <- function(x,id,time) {
 if(!is.data.frame(x)||length(id)!=1L||length(time)!=1L||!is.character(c(id,time))||anyNA(c(id,time))||id==time||anyDuplicated(names(x))||!all(c(id,time)%in%names(x))) stop('Invalid panel')
 if(!is.character(x[[id]])||anyNA(x[[id]])||any(!nzchar(trimws(x[[id]])))) stop('Invalid identifier')
 v <- x[[time]]; if(!is.numeric(v)||is.object(v)||any(!is.finite(v))||any(v!=trunc(v))) stop('Integer periods required'); x
}

