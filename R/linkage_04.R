

dc_link_approx <- function(x,y,key,threshold=0.85,max_pairs=1e6) {
 if(length(key)!=1L||length(threshold)!=1L||!is.finite(threshold)||threshold<0||threshold>1) stop('Invalid parameters')
 a <- dc_link_keys(x,key); b <- dc_link_keys(y,key); p <- dc_link_pairs(x,y,max_pairs)
 p <- p[!a$missing[p$left]&!b$missing[p$right],,drop=FALSE]
 u <- x[[key]][p$left]; v <- y[[key]][p$right]
 p$score <- vapply(seq_along(u),function(i) 1-as.numeric(utils::adist(u[i],v[i]))/max(nchar(u[i]),nchar(v[i])),numeric(1))
 p$status <- ifelse(p$score>=threshold,'REVIEW','REJECT'); p
}

