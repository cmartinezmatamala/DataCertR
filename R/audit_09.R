
dc_audit_data <- function(x,rules) {
 dc_audit_input(x); rules <- dc_audit_registry(rules); h <- digest::digest(x,algo='sha256'); records <- lapply(rules,function(r) {
 if(r$applicability!='YES'||!r$run) return(dc_audit_evidence(r,FALSE,data_hash=h))
 fn <- switch(r$kind,schema=dc_audit_schema,domain=dc_audit_domain,logic=dc_audit_logic,unique=dc_audit_unique,reference=dc_audit_reference)
 result <- tryCatch(do.call(fn,c(list(x=x),r$params)),error=function(err) list(ok=NA,details=list(error=conditionMessage(err))))
 dc_audit_evidence(r,TRUE,result$ok,result$details,h)
 }); structure(list(records=records,data_hash=h),class='datacertr_audit')
}

