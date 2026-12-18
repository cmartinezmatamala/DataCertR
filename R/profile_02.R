
dc_profile_types <- function(x) {
 x <- dc_profile_input(x)
 data.frame(position=seq_along(x),name=names(x),storage=vapply(x,typeof,character(1)),class=vapply(x,function(v) paste(class(v),collapse=';'),character(1)),candidate=vapply(x,function(v) if(inherits(v,c('Date','POSIXt'))) 'temporal' else if(is.ordered(v)) 'ordinal_candidate' else if(is.factor(v)||is.character(v)||is.logical(v)) 'categorical_candidate' else if(is.numeric(v)&&!is.complex(v)) 'numeric_candidate' else 'undetermined',character(1)),row.names=NULL)
}

