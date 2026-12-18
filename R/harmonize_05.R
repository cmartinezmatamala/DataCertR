
dc_harm_date <- function(v,format='%Y-%m-%d') {
 if(inherits(v,'Date')) return(v)
 v <- dc_harm_plain(v); if(!is.character(v)||!format%in%c('%Y-%m-%d','%d/%m/%Y','%m/%d/%Y','%Y%m%d')) stop('Explicit supported date format required')
 y <- as.Date(v,format=format); if(any(!is.na(v)&(is.na(y)|format(y,format)!=v))) stop('Invalid or noncanonical date'); y
}
dc_harm_period <- function(v,unit=c('year','month','quarter')) {
 unit <- match.arg(unit); if(!inherits(v,'Date')) stop('Date required')
 if(unit=='year') return(format(v,'%Y')); if(unit=='month') return(format(v,'%Y-%m'))
 y <- paste0(format(v,'%Y'),'-Q', (as.integer(format(v,'%m'))-1L)%/%3L+1L); y[is.na(v)] <- NA_character_; y
}

