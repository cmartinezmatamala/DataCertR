
dc_audit_domain <- function(x,column,allowed=NULL,lower=NULL,upper=NULL) {
 dc_audit_input(x); if(length(column)!=1L||!column%in%names(x)||is.null(allowed)&&is.null(lower)&&is.null(upper)) stop('Invalid domain')
 v <- x[[column]]; if(!is.atomic(v)||!is.null(dim(v))) stop('Invalid column'); bad <- rep(FALSE,length(v)); missing <- is.na(v)
 if(!is.null(allowed)) {if(!is.atomic(allowed)||anyNA(allowed)||typeof(allowed)!=typeof(v)) stop('Invalid allowed values'); bad <- bad|(!missing & !v%in%allowed)}
 for(b in list(lower,upper)) if(!is.null(b)&&(!is.numeric(v)||is.object(v)||!is.numeric(b)||length(b)!=1L||!is.finite(b))) stop('Invalid bound')
 if(!is.null(lower)&&!is.null(upper)&&lower>upper) stop('Reversed bounds')
 if(!is.null(lower)) bad <- bad|(!missing & v<lower); if(!is.null(upper)) bad <- bad|(!missing & v>upper)
 list(ok=if(any(bad)) FALSE else if(!length(v)||any(missing)) NA else TRUE,details=list(violations=which(bad),missing=which(missing)))
}

