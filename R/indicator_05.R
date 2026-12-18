
dc_ind_bounds <- function(m) { p<-m[['p']]; u<-m[['u']]; n<-m[['n']]; q<-m[['q']]; T<-sum(m[c('p','f','u','n')]); c(I07=dc_ind_ratio(p,T),I08=dc_ind_ratio(p+u+n,T),L=dc_ind_ratio(p,T+q),U=dc_ind_ratio(p+u+n+q,T+q),A=dc_ind_ratio(u+n+q,T+q)) }

