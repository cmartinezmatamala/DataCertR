

dc_link_join <- function(x,y,pairs) {
 dc_link_input(x); dc_link_input(y)
 if(!is.data.frame(pairs)||!all(c('left','right','status') %in% names(pairs))) stop('Invalid pairs')
 p <- pairs[!is.na(pairs$status)&pairs$status=='ACCEPT',,drop=FALSE]
 for(k in c('left','right')) if(!is.numeric(p[[k]])||anyNA(p[[k]])||any(!is.finite(p[[k]])|p[[k]]!=floor(p[[k]])|p[[k]]<1|p[[k]]>(if(k=='left') nrow(x) else nrow(y)))||anyDuplicated(p[[k]])) stop('Invalid accepted indices')
 if(any(names(x) %in% names(y))) stop('Rename overlapping columns explicitly')
 idx <- p$right[match(seq_len(nrow(x)),p$left)]; z <- y[idx,,drop=FALSE]; rownames(z)<-rownames(x); cbind(x,z)
}

