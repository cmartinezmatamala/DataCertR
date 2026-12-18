
dc_report_sources <- function(b) { if(!dc_trace_bundle_verify(b))stop('Invalid trace bundle'); t<-data.frame(id=character(),origin=character(),sha256=character()); for(s in b$sources)t<-rbind(t,data.frame(id=s$id,origin=s$origin,sha256=s$sha256));dc_report_section('Sources (recorded provenance)',t) }

