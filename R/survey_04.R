
dc_survey_psu <- function(x,s) {
 dc_survey_strata(x,s); h <- if(is.null(s$strata)) rep('all',nrow(x)) else as.character(x[[s$strata]])
 p <- if(is.null(s$psu)) seq_len(nrow(x)) else x[[s$psu]]
 if(anyNA(p)||any(!nzchar(as.character(p)))) stop('Missing PSU')
 pairs <- unique(data.frame(h=h,p=as.character(p))); if(!s$nest&&anyDuplicated(pairs$p)) stop('PSU crosses strata; declare nesting explicitly')
 counts <- table(pairs$h); list(counts=counts,singletons=names(counts)[counts==1L])
}

