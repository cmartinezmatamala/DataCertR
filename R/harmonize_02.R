
dc_harm_names <- function(x, mapping=NULL) {
 x <- dc_harm_input(x); old <- names(x)
 if(is.null(mapping)) { new <- tolower(gsub('[^A-Za-z0-9_]+','_',trimws(old))); new <- gsub('^_+|_+$','',new) } else {
 if(!is.character(mapping)||is.null(names(mapping))||anyDuplicated(names(mapping))||!all(names(mapping)%in%old)) stop('Invalid mapping')
 new <- old; new[match(names(mapping),old)] <- unname(mapping)
 }
 if(anyNA(new)||any(!nzchar(new))||anyDuplicated(new)) stop('Name collision or empty name')
 names(x) <- new; x
}

