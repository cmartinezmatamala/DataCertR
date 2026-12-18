
dc_profile_input <- function(x) {
 if(inherits(x,'datacertr_import_result')) x <- x$data
 if(!is.data.frame(x)) stop('Profile requires a data.frame; explicit conversion required.')
 if(inherits(x,'sf')) stop('Explicitly select non-spatial attributes before profiling.')
 if(any(!vapply(x,function(v) is.atomic(v)&&is.null(dim(v)),logical(1)))) stop('Unsupported column structure.')
 x
}
dc_profile_ratio <- function(n,d) if(d==0) NA_real_ else n/d

