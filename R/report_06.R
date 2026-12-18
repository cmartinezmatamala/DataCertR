
dc_report_indicators <- function(a,model='M01',custom=NULL) { i<-dc_ind_evaluate(a,model,custom);list(dc_report_section(paste('Indicators',model),data.frame(metric=names(i$metrics),value=unname(i$metrics))),dc_report_section('Dimensions',i$dimensions),dc_report_section('Weights',data.frame(id=names(i$weights),weight=unname(i$weights)))) }

