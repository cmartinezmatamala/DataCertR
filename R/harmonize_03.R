
dc_harm_type <- function(v,target) {
 v <- dc_harm_plain(v); target <- match.arg(target,c('character','double','integer','logical'))
 if(!typeof(v)%in%c('character','double','integer','logical')) stop('Unsupported source type')
 if(is.numeric(v)&&any(is.nan(v)|is.infinite(v))) stop('Nonfinite values require explicit handling')
 if(target=='character') { y <- as.character(v); if(is.numeric(v)&&any(as.numeric(y)!=v,na.rm=TRUE)) stop('Precision loss'); return(y) }
 if(target=='logical') { if(is.logical(v)) return(v); if(!is.character(v)||any(!is.na(v)&!v%in%c('TRUE','FALSE'))) stop('Invalid logical'); return(as.logical(v)) }
 if(is.character(v)&&any(!is.na(v)&!grepl('^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?$',v))) stop('Invalid numeric text')
 if(is.character(v)&&any(grepl('^[+-]?0[0-9]',v),na.rm=TRUE)) stop('Leading zero requires explicit handling')
 y <- suppressWarnings(as.numeric(v)); if(any(!is.na(v)&!is.finite(y))) stop('Invalid numeric conversion')
 if(target=='integer') { if(any(y!=trunc(y)|abs(y)>.Machine$integer.max,na.rm=TRUE)) stop('Integer loss'); y <- as.integer(y) }; y
}

