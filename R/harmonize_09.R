
dc_harmonize_data <- function(x,rules,keep_original=FALSE) {
 x <- dc_harm_input(x); original <- x
 if(!is.list(rules)||!is.logical(keep_original)||length(keep_original)!=1L||is.na(keep_original)) stop('Invalid plan')
 events <- vector('list',length(rules))
 for(i in seq_along(rules)) {
 r <- rules[[i]]; if(!is.list(r)||!is.character(r$op)||length(r$op)!=1L||is.na(r$op)) stop('Invalid rule')
 before <- x
 if(r$op=='names') x <- dc_harm_names(x,r$mapping) else {
 v <- dc_harm_column(x,r$column)
 x[[r$column]] <- switch(r$op,type=dc_harm_type(v,r$target),categories=dc_harm_categories(v,r$mapping),date=dc_harm_date(v,r$format),period=dc_harm_period(v,r$unit),units=dc_harm_units(v,r$from,r$to,r$scale,if(is.null(r$offset)) 0 else r$offset),stop('Unknown operation'))
 }
 stopifnot(nrow(x)==nrow(original)); events[[i]] <- dc_harm_event(before,x,r)
 }
 structure(list(data=x,events=events,original=if(keep_original) original else NULL,original_hash=digest::digest(original,algo='sha256')),class='datacertr_harmonized')
}

