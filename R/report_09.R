
dc_report_build <- function(a,model='M01',custom=NULL,profile=NULL,trace=NULL) { s<-c(list(dc_report_audit(a)),dc_report_indicators(a,model,custom),dc_report_certification(a,model,custom));if(!is.null(profile))s<-c(s,dc_report_profile(profile));if(!is.null(trace))s<-c(s,list(dc_report_sources(trace)),dc_report_preparation(trace));structure(list(sections=s,hash=dc_trace_hash(s),scope='Internal computational assessment; optional records not cross-validated'),class='datacertr_report') }

