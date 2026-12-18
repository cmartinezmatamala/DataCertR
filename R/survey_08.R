
dc_survey_audit <- function(x,s) {
 w <- dc_survey_weights(x,s); p <- dc_survey_psu(x,s); fields <- c(s$weight,s$strata,s$psu,s$fpc)
 list(weights=w,psu=p,hash=digest::digest(x[fields],algo='sha256'),status=if(length(p$singletons)) 'REVIEW' else 'PASS',scope='structural checks only')
}

