
dc_report_profile <- function(p) { if(!inherits(p,'datacertr_profile'))stop('Invalid profile');list(dc_report_section('Variable types',p$types),dc_report_section('Missingness',p$missing),dc_report_section('Cardinality',p$cardinality)) }

