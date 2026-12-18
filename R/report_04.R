
dc_report_preparation <- function(b) { if(!dc_trace_bundle_verify(b))stop('Invalid trace bundle');t<-data.frame(index=integer(),operation=character(),input=character(),output=character());for(r in b$trace$events)t<-rbind(t,data.frame(index=r$index,operation=r$operation,input=r$input,output=r$output));list(dc_report_section('Recorded transformations',t),dc_report_section('Variable lineage',b$lineage)) }

