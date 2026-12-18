
dc_audit_logic <- function(x,left,right,op) {
 dc_audit_input(x); if(length(left)!=1L||length(right)!=1L||!all(c(left,right)%in%names(x))||length(op)!=1L||!op%in%c('==','!=','<','<=','>','>=')) stop('Invalid comparison')
 a <- x[[left]]; b <- x[[right]]; if(!is.atomic(a)||!is.atomic(b)||is.object(a)||is.object(b)||!is.null(dim(a))||!is.null(dim(b))||!(typeof(a)==typeof(b)||is.numeric(a)&&is.numeric(b))) stop('Incompatible columns')
 v <- do.call(op,list(a,b)); list(ok=if(any(!v,na.rm=TRUE)) FALSE else if(!length(v)||anyNA(v)) NA else TRUE,details=list(violations=which(!v),unknown=which(is.na(v))))
}

