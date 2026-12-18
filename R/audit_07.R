
dc_audit_state <- function(applicability,executed,ok=NA) {
 if(length(applicability)!=1L||!applicability%in%c('YES','NO','UNDETERMINED')||!is.logical(executed)||length(executed)!=1L||is.na(executed)||!is.logical(ok)||length(ok)!=1L||executed&&applicability!='YES'||!executed&&!is.na(ok)) stop('Invalid state')
 if(applicability=='NO') return('NOT_APPLICABLE'); if(applicability=='UNDETERMINED') return('UNKNOWN'); if(!executed) return('NOT_RUN'); if(is.na(ok)) 'UNKNOWN' else if(ok) 'PASS' else 'FAIL'
}

