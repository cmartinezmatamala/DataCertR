
dc_ind_coverage <- function(m) { p<-m[['p']]; f<-m[['f']]; u<-m[['u']]; n<-m[['n']]; T<-p+f+u+n; c(I03=dc_ind_ratio(p+f+u,T),I04=dc_ind_ratio(p+f,T)) }

