
dc_trace_file_hash <- function(path) { if(!dc_trace_text(path)||!file.exists(path)||dir.exists(path))stop('Invalid file');digest::digest(file=path,algo='sha256',serialize=FALSE) }
dc_trace_match <- function(x,expected) identical(dc_trace_hash(x),expected)

