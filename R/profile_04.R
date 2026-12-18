
dc_profile_missing <- function(x,codes=list()) {
 x <- dc_profile_input(x)
 if(length(codes)&& (is.null(names(codes))||any(!names(codes)%in%as.character(seq_along(x))))) stop('Codes must be named by column position.')
 rows <- lapply(seq_along(x),function(i) {
 v <- x[[i]]; native <- is.na(v); raw <- is.na(unclass(v)); special <- !raw & native
 explicit <- !native & v %in% codes[[as.character(i)]]
 data.frame(position=i,n=length(v),native=sum(raw),user_defined=sum(special),explicit=sum(explicit),missing=sum(native|explicit),rate=dc_profile_ratio(sum(native|explicit),length(v)))
 }); if(!length(rows)) return(data.frame(position=integer(),n=integer(),native=integer(),user_defined=integer(),explicit=integer(),missing=integer(),rate=numeric())); do.call(rbind,rows)
}

