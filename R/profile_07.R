
dc_profile_semantics <- function(x) {
 x <- dc_profile_input(x)
 lapply(seq_along(x),function(i) { v <- x[[i]]; list(position=i,name=names(x)[i],label=attr(v,'label',exact=TRUE),value_labels=attr(v,'labels',exact=TRUE),levels=levels(v),na_values=attr(v,'na_values',exact=TRUE),na_range=attr(v,'na_range',exact=TRUE)) })
}

