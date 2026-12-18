
dc_cert_threshold <- function(score) { if(length(score)!=1L||!is.numeric(score)||is.na(score)||!is.finite(score)||score<0||score>1+1e-12)return('L0'); if(score>=.9-1e-12)'L3' else if(score>=.75-1e-12)'L2' else if(score>=.6-1e-12)'L1' else 'L0' }

