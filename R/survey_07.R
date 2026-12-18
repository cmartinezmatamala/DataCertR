
dc_survey_precision <- function(design,estimate,level=.95) {
 if(!inherits(design,'survey.design')||!inherits(estimate,'svystat')||length(level)!=1L||!is.finite(level)||level<=0||level>=1) stop('Invalid precision input')
 df <- survey::degf(design); se <- sqrt(diag(stats::vcov(estimate))); value <- as.numeric(stats::coef(estimate)); q <- if(df>0) stats::qt((1+level)/2,df) else NA_real_
 data.frame(estimate=value,se=se,df=df,lower=value-q*se,upper=value+q*se)
}

