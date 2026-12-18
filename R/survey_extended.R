dc_survey_extended <- function(x, weight, ids, strata=NULL, fpc=NULL, nest=FALSE) {
 dc_link_input(x); k <- length(ids)
 if(k<1L || length(weight)!=1L || !is.character(ids) || anyDuplicated(ids)) stop("Invalid ids or weight")
 if(!is.null(strata) && length(strata)!=k) stop("strata must specify each stage; NA means unstratified")
 if(!is.null(fpc) && length(fpc)!=k) stop("FPC requires explicit values for every stage")
 if(!is.logical(nest)||length(nest)!=1L||is.na(nest)) stop("Invalid nest")
 fields <- c(weight,ids,strata[!is.na(strata)],fpc)
 if(!is.character(fields)||anyNA(fields)||!all(fields %in% names(x))||!nrow(x)) stop("Invalid fields")
 if(anyNA(x[unique(fields)])||!is.numeric(x[[weight]])||any(!is.finite(x[[weight]])|x[[weight]]<=0)) stop("Invalid survey values")
 if(!is.null(fpc)&&!all(vapply(x[fpc],function(v) is.numeric(v)&&all(is.finite(v)&v>0),logical(1)))) stop("Invalid FPC")
 z <- as.data.frame(x); nm <- function(v) { if(is.null(v)) return(NULL); a <- paste0(".dc_",seq_along(v),"_",ncol(z)); while(any(a %in% names(z))) a <- paste0(a,"_"); for(i in seq_along(v)) z[[a[i]]] <<- if(is.na(v[i])) rep(1,nrow(z)) else z[[v[i]]]; stats::reformulate(a) }
 i <- nm(ids); h <- nm(strata); w <- nm(weight); p <- nm(fpc)
 survey::svydesign(ids=i,strata=h,weights=w,fpc=p,data=z,nest=nest)
}
dc_survey_weight_diagnostics <- function(w) {
 if(!is.numeric(w)||!length(w)||any(!is.finite(w)|w<=0)) stop("Invalid weights")
 a <- w/max(w); p <- a/sum(a); ne <- 1/sum(p^2); c(n=length(w),effective_n=ne,kish_deff=length(w)/ne,max_share=max(p))
}
dc_survey_domain <- function(design, domain, value) {
 if(!domain %in% names(design$variables)||length(value)!=1L||is.na(value)) stop("Invalid domain")
 keep <- !is.na(design$variables[[domain]]) & design$variables[[domain]]==value
 if(!any(keep)) stop("Empty domain")
 design[keep,]
}
dc_survey_replicates <- function(design,type="auto",...) {
 if(!type %in% c("auto","JK1","JKn","BRR","Fay","bootstrap","subbootstrap","mrbbootstrap")) stop("Invalid replicate type")
 survey::as.svrepdesign(design,type=type,...)
}
dc_survey_calibrate <- function(design,formula,population,method="linear",...) {
 if(!method %in% c("linear","raking","logit")) stop("Invalid calibration method")
 survey::calibrate(design,formula,population,calfun=method,...)
}
dc_survey_poststratify <- function(design,strata,population) survey::postStratify(design,strata,population)
dc_survey_rake <- function(design,sample_margins,population_margins,...) survey::rake(design,sample_margins,population_margins,...)
dc_survey_precision_extended <- function(design,variable,level=.95,lonely="fail") {
 if(!variable %in% names(design$variables)||!is.numeric(design$variables[[variable]])||length(level)!=1L||!is.finite(level)||level<=0||level>=1) stop("Invalid estimation specification")
 if(!lonely %in% c("fail","adjust","average","certainty","remove")) stop("Invalid lonely PSU policy")
 old <- options(survey.lonely.psu=lonely); on.exit(options(old))
 if(make.names(variable)!=variable) stop("Use syntactic outcome name")
 a <- survey::svymean(stats::reformulate(variable),design,na.rm=FALSE,deff="replace"); b <- as.numeric(stats::coef(a)); se <- sqrt(as.numeric(stats::vcov(a))); df <- survey::degf(design); q <- if(df>0) stats::qt((1+level)/2,df) else NA_real_
 list(estimate=b,se=se,df=df,lower=b-q*se,upper=b+q*se,cv=if(b!=0) se/abs(b) else NA_real_,deff=as.numeric(attr(a,"deff")),lonely=lonely)
}
