
dc_audit_input <- function(x) {
 if(!is.data.frame(x)||inherits(x,'sf')||anyDuplicated(names(x))||any(!nzchar(names(x)))||anyNA(names(x))) stop('Invalid data')
 x
}
dc_audit_rule <- function(id,criterion,kind,params=list(),applicability='YES',run=TRUE) {
 if(!is.character(id)||length(id)!=1L||is.na(id)||!nzchar(id)||!is.character(criterion)||length(criterion)!=1L||is.na(criterion)||!criterion%in%sprintf('C%02d',1:30)||!is.character(kind)||length(kind)!=1L||is.na(kind)||!kind%in%c('schema','domain','logic','unique','reference')||!is.list(params)||!is.character(applicability)||length(applicability)!=1L||is.na(applicability)||!applicability%in%c('YES','NO','UNDETERMINED')||!is.logical(run)||length(run)!=1L||is.na(run)) stop('Invalid rule')
 list(id=id,criterion=criterion,kind=kind,params=params,applicability=applicability,run=run)
}

