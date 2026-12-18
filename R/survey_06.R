
dc_survey_estimate <- function(design,variable,statistic=c('mean','total','proportion'),na_rm=FALSE) {
 statistic <- match.arg(statistic); if(!inherits(design,'survey.design')||length(variable)!=1L||!variable%in%names(design$variables)) stop('Invalid variable')
 v <- design$variables[[variable]]; if(!is.numeric(v)||is.object(v)||any(is.infinite(v))||all(is.na(v))) stop('Numeric variable required')
 if(statistic=='proportion'&&any(!v[!is.na(v)]%in%c(0,1))) stop('Binary variable required')
 if(!na_rm&&anyNA(v)) stop('Missing outcome; specify na_rm')
 f <- design$variables[variable]; if(statistic=='total') survey::svytotal(f,design,na.rm=na_rm) else survey::svymean(f,design,na.rm=na_rm)
}

