

dc_link_fs <- function(agreement,m,u,lower,upper) {
 if(!is.matrix(agreement)||!is.logical(agreement)||ncol(agreement)<1L||length(m)!=ncol(agreement)||length(u)!=ncol(agreement)||any(!is.finite(c(m,u)))||any(c(m,u)<=0|c(m,u)>=1)||any(m<=u)||length(lower)!=1L||length(upper)!=1L||!all(is.finite(c(lower,upper)))||lower>=upper) stop('Invalid Fellegi-Sunter parameters')
 w <- matrix(0,nrow(agreement),ncol(agreement)); for(j in seq_len(ncol(w))) w[,j] <- ifelse(agreement[,j],log2(m[j]/u[j]),log2((1-m[j])/(1-u[j])))
 score <- rowSums(w); data.frame(score=score,status=ifelse(is.na(score),'REVIEW',ifelse(score>=upper,'CANDIDATE',ifelse(score<=lower,'REJECT','REVIEW'))))
}

