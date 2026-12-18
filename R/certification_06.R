
dc_cert_verdict <- function(x,model='M01',custom=NULL) { w<-dc_ind_weights(model,custom); v<-dc_cert_level(x,w); c(v,list(model=model,core=dc_cert_core(x),metrics=dc_ind_metrics(dc_ind_mass(x,w[x$id])),protocol='experimental-03.7',scope='Internal computational assessment; not external accreditation')) }

