
dc_ind_weights <- function(model='M01',custom=NULL) {
 d<-dc_ind_catalog(); w<-switch(model,M01=rep(1,nrow(d)),M02=1/as.numeric(table(d$dimension)[d$dimension]),M03=ifelse(d$critical,2,1),M04={if(!is.numeric(custom)||anyDuplicated(names(custom))||!setequal(names(custom),d$id))stop('Named custom weights required'); unname(custom[d$id])},stop('Invalid model'))
 if(any(!is.finite(w))||any(w<0)||!is.finite(sum(w))||sum(w)<=0)stop('Invalid weights'); setNames(w/sum(w),d$id)
}

