
dc_harm_dictionary <- function(d) {
 required <- c('source','target','relation','evidence','reviewer')
 if(!is.data.frame(d)||!all(required%in%names(d))||anyDuplicated(names(d))) stop('Invalid dictionary')
 if(any(!vapply(d[required],is.character,logical(1)))||anyNA(d[required])||any(!nzchar(trimws(unlist(d[required]))))) stop('Incomplete dictionary')
 if(anyDuplicated(d$source)||!all(d$relation%in%c('equivalent','partial','unknown','different'))) stop('Ambiguous relation')
 d$eligible <- d$relation=='equivalent'; d
}

