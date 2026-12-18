
dc_panel_balance <- function(x,id,time,periods) {
 if(!dc_panel_keys(x,id,time)$valid) stop('Duplicate keys')
 if(!is.numeric(periods)||!length(periods)||any(!is.finite(periods))||any(periods!=trunc(periods))||anyDuplicated(periods)||!all(x[[time]]%in%periods)) stop('Invalid calendar')
 ids <- unique(x[[id]]); counts <- tabulate(match(x[[id]],ids),nbins=length(ids)); expected <- as.double(length(ids))*length(periods)
 list(balanced=if(length(ids)) all(counts==length(periods)) else NA, expected=expected, observed=nrow(x), coverage=if(expected>0) nrow(x)/expected else NA_real_, counts=data.frame(id=ids,n=counts))
}

