

dc_link_keys <- function(x,keys) {
 dc_link_input(x)
 if(!is.character(keys)||!length(keys)||anyNA(keys)||anyDuplicated(keys)||!all(keys %in% names(x))) stop('Invalid keys')
 k <- x[keys]; if(any(!vapply(k,function(v) is.character(v)&&!is.object(v),logical(1)))) stop('Keys must be plain character')
 missing <- !stats::complete.cases(k)|Reduce(`|`,lapply(k,function(v) !is.na(v)&!nzchar(v)))
 dup <- rep(FALSE,nrow(x)); z <- k[!missing,,drop=FALSE]; dup[!missing] <- duplicated(z)|duplicated(z,fromLast=TRUE)
 list(missing=missing,duplicate=dup,unique=!any(dup|missing))
}

