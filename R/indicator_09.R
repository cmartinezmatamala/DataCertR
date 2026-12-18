
dc_ind_from_audit <- function(a) {
 if(!inherits(a,'datacertr_audit')||!is.list(a$records))stop('Invalid audit'); d<-dc_ind_catalog(); x<-data.frame(id=d$id,state='UNDETERMINED'); seen<-character()
 for(r in a$records){ h<-r$evidence_hash; r$evidence_hash<-NULL; if(!identical(h,digest::digest(r,algo='sha256'))||!identical(r$data_hash,a$data_hash))stop('Invalid evidence'); if(!r$criterion%in%d$id)stop('Criterion outside scoring universe'); if(r$criterion%in%seen)stop('Multiple rules per criterion require explicit aggregation'); seen<-c(seen,r$criterion); ok<-switch(r$state,PASS=TRUE,FAIL=FALSE,NA); if(!identical(dc_audit_state(r$applicability,r$executed,ok),r$state))stop('Invalid state'); x$state[x$id==r$criterion]<-if(r$applicability=='UNDETERMINED')'UNDETERMINED' else r$state }
 dc_ind_input(x)
}
dc_ind_evaluate <- function(a,model='M01',custom=NULL) { x<-dc_ind_from_audit(a); w<-dc_ind_weights(model,custom); m<-dc_ind_mass(x,w[x$id]); structure(list(criteria=x,counts=dc_ind_mass(x),weights=w,model=model,metrics=dc_ind_metrics(m),dimensions=dc_ind_dimensions(x,w),sensitivity=dc_ind_sensitivity(x,custom),data_hash=a$data_hash),class='datacertr_indicators') }

