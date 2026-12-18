
dc_profile_cardinality <- function(x) {
 x <- dc_profile_input(x)
 data.frame(position=seq_along(x),observed=vapply(x,function(v) sum(!is.na(v)),integer(1)),distinct=vapply(x,function(v) length(unique(v[!is.na(v)])),integer(1)),row.names=NULL) -> z
 z$constant <- z$distinct==1L; z$unique_candidate <- z$observed==nrow(x)&z$distinct==nrow(x)&nrow(x)>0; z
}

