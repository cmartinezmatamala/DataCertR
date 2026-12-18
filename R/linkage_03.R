

dc_link_exact <- function(x,y,keys,max_pairs=1e6) {
 a <- dc_link_keys(x,keys); b <- dc_link_keys(y,keys)
 p <- dc_link_pairs(x,y,max_pairs); keep <- !a$missing[p$left]&!b$missing[p$right]
 for(k in keys) { eq <- x[[k]][p$left]==y[[k]][p$right]; keep <- keep & !is.na(eq)&eq }
 p <- p[keep,,drop=FALSE]; p$status <- ifelse(duplicated(p$left)|duplicated(p$left,fromLast=TRUE)|duplicated(p$right)|duplicated(p$right,fromLast=TRUE),'REVIEW','ACCEPT'); p
}

