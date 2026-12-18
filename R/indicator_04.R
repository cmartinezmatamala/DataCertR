
dc_ind_uncertainty <- function(m) { T<-sum(m[c('p','f','u','n')]); c(I05=dc_ind_ratio(m[['u']],T),I06=dc_ind_ratio(m[['n']],T)) }

