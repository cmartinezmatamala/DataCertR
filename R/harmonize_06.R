
dc_harm_units <- function(v,from,to,scale,offset=0) {
 v <- dc_harm_plain(v)
 if(!is.numeric(v)||any(is.infinite(v)|is.nan(v))||!is.character(from)||length(from)!=1L||is.na(from)||!nzchar(from)||!is.character(to)||length(to)!=1L||is.na(to)||!nzchar(to)) stop('Invalid units or values')
 if(!is.numeric(scale)||length(scale)!=1L||!is.finite(scale)||scale==0||!is.numeric(offset)||length(offset)!=1L||!is.finite(offset)) stop('Invalid affine conversion')
 if(from==to&&(scale!=1||offset!=0)) stop('Same unit requires identity')
 y <- v*scale+offset; if(any(!is.na(v)&!is.finite(y))) stop('Overflow'); y
}

