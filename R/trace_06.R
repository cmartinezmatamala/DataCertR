
dc_trace_manifest <- function(root) { if(!dc_trace_text(root)||!dir.exists(root))stop('Invalid directory');f<-sort(list.files(root,recursive=TRUE,all.files=TRUE,no..=TRUE));data.frame(file=f,sha256=unname(vapply(file.path(root,f),dc_trace_file_hash,character(1))),stringsAsFactors=FALSE) }
dc_trace_diff <- function(old,new) { for(m in list(old,new))if(!is.data.frame(m)||!identical(names(m),c('file','sha256'))||anyNA(m)||anyDuplicated(m$file))stop('Invalid manifest');common<-intersect(old$file,new$file);list(added=setdiff(new$file,old$file),removed=setdiff(old$file,new$file),changed=common[old$sha256[match(common,old$file)]!=new$sha256[match(common,new$file)]]) }

