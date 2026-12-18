
dc_survey_prepare <- function(x,s) {
 a <- dc_survey_audit(x,s); d <- dc_survey_design(x,s)
 structure(list(design=d,audit=a,spec=s),class='datacertr_survey_result')
}

