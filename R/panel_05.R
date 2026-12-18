
dc_panel_comparability <- function(dictionary) {
 req <- c('variable','period','definition','unit','evidence'); if(!is.data.frame(dictionary)||!all(req%in%names(dictionary))||anyNA(dictionary[req])||anyDuplicated(dictionary[c('variable','period')])||any(!nzchar(trimws(as.character(unlist(dictionary[req])))))) stop('Invalid dictionary')
 v <- unique(as.character(dictionary$variable)); data.frame(variable=v,consistent=vapply(v,function(k) { d <- dictionary[dictionary$variable==k,]; length(unique(d$definition))==1L && length(unique(d$unit))==1L },logical(1)),row.names=NULL)
}

