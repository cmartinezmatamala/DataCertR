
dc_trace_source <- function(path,id,origin) { if(!dc_trace_text(id)||!dc_trace_text(origin)||!dc_trace_text(path)||!file.exists(path)||dir.exists(path))stop('Invalid source'); list(id=id,origin=origin,path=normalizePath(path,winslash='/'),sha256=digest::digest(file=path,algo='sha256',serialize=FALSE),bytes=file.info(path)$size) }

