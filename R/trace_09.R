
dc_trace_bundle <- function(trace,sources,lineage,environment) { if(!dc_trace_verify(trace)||!is.list(sources)||!is.list(environment))stop('Invalid trace bundle');ids<-vapply(sources,function(s){if(!dc_trace_text(s$id)||!dc_trace_text(s$sha256)||!grepl('^[0-9a-f]{64}$',s$sha256))stop('Invalid source');s$id},character(1));if(anyDuplicated(ids))stop('Duplicate source');r<-list(trace=trace,sources=sources,lineage=dc_trace_lineage(lineage),environment=environment);r$hash<-dc_trace_hash(r);structure(r,class='datacertr_trace_bundle') }
dc_trace_bundle_verify <- function(b) { if(!inherits(b,'datacertr_trace_bundle'))return(FALSE);class(b)<-NULL;h<-b$hash;b$hash<-NULL;dc_trace_verify(b$trace)&&identical(h,dc_trace_hash(b)) }

