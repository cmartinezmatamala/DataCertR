
dc_cert_sensitivity <- function(x,custom=NULL) { models<-c('M01','M02','M03',if(!is.null(custom))'M04'); do.call(rbind,lapply(models,function(m){v<-dc_cert_verdict(x,m,custom); data.frame(model=m,decision=v$decision,level=v$level,score=v$score)})) }

