
dc_cert_decision <- function(x) { s<-tryCatch(dc_cert_core(x)$state,error=function(e)NULL); if(is.null(s))return('INVALID'); if(any(s=='FAIL'))return('BLOCKED'); if(any(s%in%c('UNKNOWN','UNDETERMINED','NOT_APPLICABLE')))return('INDETERMINATE'); if(any(s=='NOT_RUN'))return('INCOMPLETE'); 'ELIGIBLE' }

