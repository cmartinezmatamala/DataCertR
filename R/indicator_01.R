
dc_ind_catalog <- function() {
 i <- 1:30; keep <- !i %in% c(1,2,25:28)
 data.frame(id=sprintf('C%02d',i[keep]),dimension=sprintf('D%02d',ceiling(i[keep]/3)),critical=i[keep]%in%c(3,16,19,20,29))
}
dc_ind_input <- function(x) {
 if(!is.data.frame(x)||!all(c('id','state')%in%names(x))||!is.character(x$id)||anyNA(x$id)||anyDuplicated(x$id)||!is.character(x$state)||anyNA(x$state)||!all(x$state%in%c('PASS','FAIL','UNKNOWN','NOT_RUN','NOT_APPLICABLE','UNDETERMINED'))||!all(x$id%in%dc_ind_catalog()$id)) stop('Invalid criteria')
 x
}
dc_ind_mass <- function(x,w=rep(1,nrow(x))) {
 dc_ind_input(x); if(!is.numeric(w)||length(w)!=nrow(x)||any(!is.finite(w))||any(w<0)||!is.finite(sum(w))||sum(w)<=0) stop('Invalid weights')
 setNames(vapply(c('PASS','FAIL','UNKNOWN','NOT_RUN','NOT_APPLICABLE','UNDETERMINED'),function(s)sum(w[x$state==s]),numeric(1)),c('p','f','u','n','a','q'))
}
dc_ind_ratio <- function(a,b) if(b==0) NA_real_ else a/b


