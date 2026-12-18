
dc_profile_anomalies <- function(x,k=1.5) {
 x <- dc_profile_input(x); stopifnot(is.numeric(k),length(k)==1,is.finite(k),k>0)
 lapply(x,function(v) {
 if(!is.numeric(v)||is.complex(v)||inherits(v,c('Date','POSIXt','haven_labelled','integer64'))) return(list(status='NOT_APPLICABLE',rows=integer()))
 ok <- is.finite(v); z <- v[ok]; if(length(z)<4) return(list(status='INSUFFICIENT',rows=integer()))
 q <- stats::quantile(z,c(.25,.75),names=FALSE); i <- diff(q); if(i==0) return(list(status='ZERO_IQR',rows=integer()))
 lo <- q[1]-k*i; hi <- q[2]+k*i; list(status='EVALUATED',rows=which(ok & (v<lo|v>hi)),lower=lo,upper=hi,k=k)
 })
}

