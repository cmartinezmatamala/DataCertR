
dc_trace_hash <- function(x) digest::digest(x,algo='sha256',serialize=TRUE)
dc_trace_text <- function(x) is.character(x)&&length(x)==1L&&!is.na(x)&&nzchar(trimws(x))
dc_trace_new <- function() structure(list(events=list()),class='datacertr_trace')

