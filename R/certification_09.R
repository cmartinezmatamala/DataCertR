
dc_certify <- function(a,model='M01',custom=NULL) { r<-dc_cert_record(a,model,custom); if(!dc_cert_verify(r))stop('Invalid record'); structure(list(record=r),class='datacertr_certification') }

