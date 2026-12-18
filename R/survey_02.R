
dc_survey_weights <- function(x,s) {
 dc_survey_input(x,s); w <- x[[s$weight]]
 if(!is.numeric(w)||is.object(w)||any(!is.finite(w))||any(w<=0)||!is.finite(sum(w))) stop('Weights must be finite and positive')
 p <- w/sum(w); list(n=length(w),sum=sum(w),kish=1/sum(p^2),kind=s$weight_kind)
}

