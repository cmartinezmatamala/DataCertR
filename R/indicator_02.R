
dc_ind_basic <- function(m) { p<-m[['p']]; f<-m[['f']]; c(I01=dc_ind_ratio(p,p+f),I02=dc_ind_ratio(f,p+f)) }

