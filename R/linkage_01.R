

dc_link_input <- function(x) {
 if(!is.data.frame(x)||inherits(x,'sf')||anyNA(names(x))||anyDuplicated(names(x))||any(!nzchar(names(x)))||any(!vapply(x,function(v) is.atomic(v)&&is.null(dim(v)),logical(1)))) stop('Invalid data.frame')
 x
}
dc_link_pairs <- function(x,y,max_pairs=1e6) {
 dc_link_input(x); dc_link_input(y)
 if(length(max_pairs)!=1L||!is.finite(max_pairs)||max_pairs<0||as.double(nrow(x))*nrow(y)>max_pairs) stop('Pair limit exceeded')
 expand.grid(left=seq_len(nrow(x)),right=seq_len(nrow(y)),KEEP.OUT.ATTRS=FALSE)
}

