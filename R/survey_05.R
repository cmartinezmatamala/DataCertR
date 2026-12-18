
dc_survey_design <- function(x,s) {
 dc_survey_weights(x,s); dc_survey_psu(x,s)
 if(s$weight_kind=='analytic') stop('Analytic weights are not sampling weights')
 if(!requireNamespace('survey',quietly=TRUE)) stop('Install survey')
 # Use vectors directly to avoid formula parsing of arbitrary column names.
 ids <- if(is.null(s$psu)) stats::as.formula('~1') else x[s$psu]
 strata <- if(is.null(s$strata)) NULL else x[s$strata]
 fpc <- if(is.null(s$fpc)) NULL else x[s$fpc]
 if(!is.null(fpc)&&(!is.numeric(fpc[[1]])||any(!is.finite(fpc[[1]]))||any(fpc[[1]]<=0))) stop('Invalid FPC')
 survey::svydesign(ids=ids,strata=strata,weights=x[s$weight],fpc=fpc,data=x,nest=s$nest)
}

