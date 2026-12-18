

dc_link_stack <- function(sources) {
 if(!is.list(sources)||!length(sources)||is.null(names(sources))||anyNA(names(sources))||anyDuplicated(names(sources))||any(!nzchar(names(sources)))) stop('Named sources required')
 lapply(sources,dc_link_input); ref <- sources[[1]]
 for(x in sources) { if(!identical(names(x),names(ref))||'.dc_source' %in% names(x)) stop('Schema mismatch'); for(k in names(ref)) if(!identical(typeof(x[[k]]),typeof(ref[[k]]))||!identical(attributes(x[[k]]),attributes(ref[[k]]))) stop('Column mismatch') }
 out <- do.call(rbind,lapply(seq_along(sources),function(i) { x <- sources[[i]]; x$.dc_source <- rep(names(sources)[i],nrow(x)); x })); rownames(out)<-NULL; out
}

