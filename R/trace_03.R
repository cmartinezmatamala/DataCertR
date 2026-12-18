
dc_trace_verify <- function(t) { if(!inherits(t,'datacertr_trace')||!is.list(t$events))return(FALSE); prev<-NA_character_; for(i in seq_along(t$events)){r<-t$events[[i]]; h<-r$hash;r$hash<-NULL;if(!identical(r$index,i)||!identical(r$previous,prev)||!identical(h,dc_trace_hash(r)))return(FALSE);prev<-h};TRUE }
dc_trace_add <- function(t,operation,input,output,params=list()) { if(!dc_trace_verify(t)||!dc_trace_text(operation)||!is.list(params))stop('Invalid event'); i<-length(t$events)+1L; r<-list(index=i,previous=if(i==1L)NA_character_ else t$events[[i-1L]]$hash,operation=operation,input=dc_trace_hash(input),output=dc_trace_hash(output),params=params);r$hash<-dc_trace_hash(r);t$events[[i]]<-r;t }

