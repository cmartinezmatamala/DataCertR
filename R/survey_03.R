
dc_survey_strata <- function(x,s) {
 dc_survey_input(x,s); v <- if(is.null(s$strata)) rep('all',nrow(x)) else x[[s$strata]]
 if(anyNA(v)||any(!nzchar(as.character(v)))) stop('Missing stratum')
 table(v)
}

