
dc_cert_input <- function(x) { dc_ind_input(x); if(!setequal(x$id,dc_ind_catalog()$id))stop('Incomplete universe'); x }
dc_cert_weight <- function(x,w) { dc_cert_input(x); if(!is.numeric(w)||anyDuplicated(names(w))||!setequal(names(w),x$id)||any(!is.finite(w))||any(w<0)||!is.finite(sum(w))||sum(w)<=0)stop('Invalid weights'); w[x$id] }

