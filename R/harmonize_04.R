
dc_harm_categories <- function(v,mapping,unmapped=c('error','keep')) {
 v <- dc_harm_plain(v); unmapped <- match.arg(unmapped)
 if(!is.character(v)||!is.character(mapping)||is.null(names(mapping))||anyNA(names(mapping))||anyDuplicated(names(mapping))||anyNA(mapping)) stop('Explicit character mapping required')
 i <- match(v,names(mapping)); missing <- !is.na(v)&is.na(i)
 if(any(missing)&&unmapped=='error') stop('Unmapped category')
 y <- v; hit <- !is.na(i)&!is.na(v); y[hit] <- unname(mapping[i[hit]]); y
}

