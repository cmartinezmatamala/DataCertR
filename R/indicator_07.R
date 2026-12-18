
dc_ind_metrics <- function(m) c(dc_ind_basic(m),dc_ind_coverage(m),dc_ind_uncertainty(m),dc_ind_bounds(m))
dc_ind_dimensions <- function(x,w) {
 dc_ind_input(x); d<-dc_ind_catalog(); if(!setequal(x$id,d$id)||!is.numeric(w)||anyDuplicated(names(w))||!setequal(names(w),d$id)||any(!is.finite(w))||any(w<0)||!is.finite(sum(w))||sum(w)<=0)stop('Invalid universe or weights')
 do.call(rbind,lapply(unique(d$dimension),function(k){ y<-x[x$id%in%d$id[d$dimension==k],,drop=FALSE]; v<-w[y$id]; m<-if(sum(v)==0)setNames(rep(0,6),c('p','f','u','n','a','q')) else dc_ind_mass(y,v); data.frame(dimension=k,as.list(dc_ind_metrics(m))) }))
}

