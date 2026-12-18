
dc_profile_indicators <- function(x,codes=list()) {
 x <- dc_profile_input(x); m <- dc_profile_missing(x,codes); c <- dc_profile_cardinality(x)
 list(rows=nrow(x),columns=ncol(x),completeness=dc_profile_ratio(sum(m$n-m$missing),sum(m$n)),constant_columns=sum(c$constant),duplicate_rows=sum(duplicated(x)),interpretation='Descriptive indicators; not certification scores.')
}

