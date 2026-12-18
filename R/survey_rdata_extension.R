dc_read_rdata <- function(path, trusted=FALSE, object=NULL) {
 if (!identical(trusted,TRUE)) dc_import_error("Explicit trust required for R serialization.","TRUST_REQUIRED")
 e <- new.env(parent=emptyenv()); n <- load(dc_import_path(path),envir=e)
 eligible <- n[vapply(n,function(k) is.data.frame(get(k,e,inherits=FALSE)),logical(1))]
 if (is.null(object)) { if(length(eligible)!=1L) dc_import_error("Specify one tabular object.","OBJECT_SELECTION"); object <- eligible }
 if (!is.character(object)||length(object)!=1L||is.na(object)||!object %in% eligible) dc_import_error("Unknown tabular object.","OBJECT_UNSUPPORTED")
 get(object,e,inherits=FALSE)
}
dc_survey_multistage <- function(x, weight, ids, strata=NULL, fpc=NULL, nest=FALSE) {
 dc_link_input(x); k <- length(ids); fields <- c(weight,ids,strata,fpc)
 if(!is.null(strata)&&length(strata)!=k) stop("Specify strata for each stage or NULL")
 if(!is.null(fpc)&&length(fpc)!=k) stop("Specify FPC for each stage or NULL")
 if(k<2L||length(weight)!=1L||!is.character(fields)||anyNA(fields)||anyDuplicated(fields)||!all(fields %in% names(x))||!nrow(x)) stop("Invalid multistage fields")
 if(!is.logical(nest)||length(nest)!=1L||is.na(nest)) stop("Invalid nest")
 if(anyNA(x[fields])||!is.numeric(x[[weight]])||any(!is.finite(x[[weight]])|x[[weight]]<=0)) stop("Invalid survey values")
 if(!is.null(fpc)&&!all(vapply(x[fpc],function(v) is.numeric(v)&&all(is.finite(v)&v>0),logical(1)))) stop("Invalid FPC")
 if(any(make.names(fields)!=fields)) stop("Use syntactic survey field names")
 if(!requireNamespace("survey",quietly=TRUE)) stop("Install survey")
 survey::svydesign(ids=stats::reformulate(ids),strata=if(is.null(strata)) NULL else stats::reformulate(strata),weights=stats::reformulate(weight),fpc=if(is.null(fpc)) NULL else stats::reformulate(fpc),data=as.data.frame(x),nest=nest)
}
