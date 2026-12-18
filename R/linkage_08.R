

dc_link_diagnostics <- function(x,y,pairs) {
 dc_link_input(x); dc_link_input(y)
 if(!is.data.frame(pairs)||!all(c('left','right','status') %in% names(pairs))||anyNA(pairs$status)||!all(pairs$status %in% c('ACCEPT','REVIEW','REJECT','CANDIDATE'))) stop('Invalid pairs')
 for(k in c('left','right')) if(!is.numeric(pairs[[k]])||anyNA(pairs[[k]])||any(!is.finite(pairs[[k]])|pairs[[k]]!=floor(pairs[[k]])|pairs[[k]]<1|pairs[[k]]>(if(k=='left') nrow(x) else nrow(y)))) stop('Invalid indices')
 p <- pairs[pairs$status=='ACCEPT',,drop=FALSE]; if(anyDuplicated(p$left)||anyDuplicated(p$right)) stop('Ambiguous accepted pairs')
 list(accepted=nrow(p),review=sum(pairs$status %in% c('REVIEW','CANDIDATE')),unmatched_left=setdiff(seq_len(nrow(x)),p$left),unmatched_right=setdiff(seq_len(nrow(y)),p$right),coverage_left=if(nrow(x)) nrow(p)/nrow(x) else NA_real_)
}

