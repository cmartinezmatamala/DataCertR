
dc_report_audit <- function(a) { dc_ind_from_audit(a);t<-data.frame(id=character(),criterion=character(),state=character(),evidence_hash=character());for(r in a$records)t<-rbind(t,data.frame(id=r$id,criterion=r$criterion,state=r$state,evidence_hash=r$evidence_hash));dc_report_section('Audit evidence',t) }

