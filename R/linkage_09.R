

dc_link_integrate <- function(x,y,keys,max_pairs=1e6) {
 p <- dc_link_exact(x,y,keys,max_pairs); list(pairs=p,diagnostics=dc_link_diagnostics(x,y,p),source_hashes=c(left=digest::digest(x,algo='sha256'),right=digest::digest(y,algo='sha256')))
}

