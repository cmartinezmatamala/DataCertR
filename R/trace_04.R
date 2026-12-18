
dc_trace_lineage <- function(edges) { if(!is.data.frame(edges)||!identical(names(edges),c('from','to'))||!is.character(edges$from)||!is.character(edges$to)||anyNA(edges)||any(!nzchar(edges$from))||any(!nzchar(edges$to))||anyDuplicated(edges))stop('Invalid lineage'); remaining<-edges;while(nrow(remaining)){roots<-setdiff(remaining$from,remaining$to);if(!length(roots))stop('Cycle');remaining<-remaining[!remaining$from%in%roots,,drop=FALSE]};edges }

