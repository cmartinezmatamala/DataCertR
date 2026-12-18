
dc_cert_core <- function(x) { dc_cert_input(x); d<-dc_ind_catalog(); x[match(d$id[d$critical],x$id),,drop=FALSE] }

