
dc_trace_environment <- function(packages=character()) { if(!is.character(packages)||anyNA(packages)||anyDuplicated(packages))stop('Invalid packages');v<-vapply(packages,function(p)if(requireNamespace(p,quietly=TRUE))as.character(utils::packageVersion(p))else NA_character_,character(1));list(R=R.version.string,platform=R.version$platform,locale=Sys.getlocale(),packages=v) }
dc_trace_environment_match <- function(a,b) identical(a,b)

