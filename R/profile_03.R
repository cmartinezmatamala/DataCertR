
dc_profile_describe <- function(x) {
 x <- dc_profile_input(x)
 lapply(x,function(v) {
 if(is.numeric(v)&&!is.complex(v)&&!inherits(v,c('Date','POSIXt','haven_labelled','integer64'))) {
 z <- v[is.finite(v)]; return(list(n=length(z),mean=if(length(z)) mean(z) else NA_real_,sd=if(length(z)>1) stats::sd(z) else NA_real_,quantiles=if(length(z)) stats::quantile(z) else rep(NA_real_,5))) }
 list(frequencies=if(is.character(v)||is.factor(v)||is.logical(v)) table(v,useNA='ifany') else NULL)
 })
}

