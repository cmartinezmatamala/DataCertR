
dc_survey_spec <- function(weight, strata=NULL, psu=NULL, fpc=NULL, weight_kind='expansion', nest=FALSE) {
 fields <- c(weight,strata,psu,fpc)
 if(!is.character(fields)||anyNA(fields)||any(!nzchar(fields))||anyDuplicated(fields)||length(weight)!=1L||any(lengths(list(strata,psu,fpc))>1L)||!weight_kind %in% c('expansion','sampling','analytic')||length(weight_kind)!=1L||!is.logical(nest)||length(nest)!=1L||is.na(nest)) stop('Invalid specification')
 structure(list(weight=weight,strata=strata,psu=psu,fpc=fpc,weight_kind=weight_kind,nest=nest),class='datacertr_survey_spec')
}
dc_survey_input <- function(x,s) {
 dc_link_input(x); if(!inherits(s,'datacertr_survey_spec')||!all(c(s$weight,s$strata,s$psu,s$fpc)%in%names(x))||!nrow(x)) stop('Invalid survey input'); x
}

