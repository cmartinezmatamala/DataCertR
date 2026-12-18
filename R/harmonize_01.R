
dc_harm_input <- function(x) {
 if(!is.data.frame(x)||inherits(x,'sf')||anyDuplicated(names(x))||anyNA(names(x))||any(!nzchar(names(x)))) stop('Unique named non-spatial data.frame required')
 if(any(!vapply(x,function(v) is.atomic(v)&&is.null(dim(v)),logical(1)))) stop('Unsupported columns')
 x
}
dc_harm_column <- function(x,n) { if(!is.character(n)||length(n)!=1L||is.na(n)||!n %in% names(x)) stop('Unknown column'); x[[n]] }
dc_harm_plain <- function(x) { if(is.object(x)||!is.null(attributes(x))) stop('Explicit attribute handling required'); x }


