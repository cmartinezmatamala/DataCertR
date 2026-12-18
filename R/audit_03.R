
dc_audit_schema <- function(x,types,min_rows=0L) {
 dc_audit_input(x); if(!is.character(types)||is.null(names(types))||anyNA(types)||anyDuplicated(names(types))||any(!nzchar(names(types)))||!length(types)||length(min_rows)!=1L||!is.numeric(min_rows)||!is.finite(min_rows)||min_rows<0||min_rows!=trunc(min_rows)) stop('Invalid schema')
 absent <- setdiff(names(types),names(x)); present <- intersect(names(types),names(x)); wrong <- present[!vapply(present,function(k) inherits(x[[k]],types[[k]]),logical(1))]; list(ok=!length(absent)&&!length(wrong)&&nrow(x)>=min_rows,details=list(absent=absent,wrong=wrong,rows=nrow(x)))
}

