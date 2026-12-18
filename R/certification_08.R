
dc_cert_record <- function(a,model='M01',custom=NULL) { i<-dc_ind_evaluate(a,model,custom); v<-dc_cert_verdict(i$criteria,model,custom); r<-list(verdict=v,criteria=i$criteria,weights=i$weights,data_hash=i$data_hash,audit_hash=digest::digest(a,algo='sha256'),sensitivity=dc_cert_sensitivity(i$criteria,custom)); r$record_hash<-digest::digest(r,algo='sha256'); r }
dc_cert_verify <- function(r) { h<-r$record_hash;r$record_hash<-NULL;is.character(h)&&length(h)==1L&&identical(h,digest::digest(r,algo='sha256')) }

