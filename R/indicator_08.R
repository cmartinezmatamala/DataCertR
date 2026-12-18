
dc_ind_sensitivity <- function(x,custom=NULL) {
 dc_ind_input(x); if(!setequal(x$id,dc_ind_catalog()$id))stop('Incomplete universe'); models<-c('M01','M02','M03',if(!is.null(custom))'M04'); values<-do.call(rbind,lapply(models,function(k){w<-dc_ind_weights(k,custom); data.frame(model=k,as.list(dc_ind_metrics(dc_ind_mass(x,w[x$id]))))})); span<-vapply(values[-1],function(v)if(all(is.na(v)))NA_real_ else diff(range(v,na.rm=TRUE)),numeric(1)); list(values=values,span=span)
}

