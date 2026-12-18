
dc_trace_checkpoint <- function(x,path) { if(!dc_trace_text(path)||file.exists(path))stop('Invalid destination');tmp<-tempfile(tmpdir=dirname(path));on.exit(unlink(tmp));saveRDS(x,tmp,version=3);h<-dc_trace_file_hash(tmp);if(!file.rename(tmp,path))stop('Cannot commit checkpoint');list(sha256=h,object_hash=dc_trace_hash(x)) }
dc_trace_restore <- function(path,record) { if(!identical(dc_trace_file_hash(path),record$sha256))stop('Checkpoint hash mismatch');x<-readRDS(path);if(!dc_trace_match(x,record$object_hash))stop('Object hash mismatch');x }

