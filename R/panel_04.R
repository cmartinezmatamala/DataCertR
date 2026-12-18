
dc_panel_gaps <- function(x,id,time,periods,max_cells=1e6) {
 b <- dc_panel_balance(x,id,time,periods); if(b$expected>max_cells) stop('Calendar limit exceeded'); periods <- sort(periods)
 rows <- lapply(unique(x[[id]]),function(i) { v <- x[[time]][x[[id]]==i]; p <- setdiff(periods,v); data.frame(id=rep(i,length(p)),period=p,status=ifelse(p<min(v),'before_first',ifelse(p>max(v),'after_last','internal_gap'))) })
 if(!length(rows)) return(data.frame(id=character(),period=numeric(),status=character())); do.call(rbind,rows)
}

