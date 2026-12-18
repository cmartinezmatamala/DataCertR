
dc_audit_unique <- function(x,columns) {
 dc_audit_input(x); if(!is.character(columns)||!length(columns)||anyDuplicated(columns)||!all(columns%in%names(x))) stop('Invalid keys'); k <- x[columns]; m <- !stats::complete.cases(k); d <- !m & (duplicated(k)|duplicated(k,fromLast=TRUE)); list(ok=if(any(d)) FALSE else if(any(m)||!nrow(x)) NA else TRUE,details=list(duplicates=which(d),missing=which(m)))
}
dc_audit_reference <- function(x,column,reference,ref_column) {
 dc_audit_input(x); dc_audit_input(reference); if(length(column)!=1L||length(ref_column)!=1L||!column%in%names(x)||!ref_column%in%names(reference)) stop('Invalid reference'); a <- x[[column]]; b <- reference[[ref_column]]; if(!is.character(a)||!is.character(b)||anyNA(b)||anyDuplicated(b)) stop('Invalid reference keys'); m <- is.na(a); d <- !m & !a%in%b; list(ok=if(any(d)) FALSE else if(any(m)||!length(a)) NA else TRUE,details=list(unmatched=which(d),missing=which(m)))
}

