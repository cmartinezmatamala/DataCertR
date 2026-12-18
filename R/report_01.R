
dc_report_section <- function(title,table) { if(!dc_trace_text(title)||!is.data.frame(table)||anyDuplicated(names(table))||any(!vapply(table,function(v)is.atomic(v)&&is.null(dim(v)),logical(1))))stop('Invalid section');list(title=title,table=table) }
dc_report_escape <- function(x) { x<-as.character(x);x[is.na(x)]<-'NA';x<-gsub('&','&amp;',x,fixed=TRUE);x<-gsub('<','&lt;',x,fixed=TRUE);x<-gsub('>','&gt;',x,fixed=TRUE);x<-gsub('"','&quot;',x,fixed=TRUE);x }
dc_report_table <- function(x) { if(!is.data.frame(x))stop('Invalid table'); row<-function(v,tag)paste0('<tr>',paste0('<',tag,'>',dc_report_escape(v),'</',tag,'>',collapse=''),'</tr>'); paste0('<table><thead>',row(names(x),'th'),'</thead><tbody>',paste(vapply(seq_len(nrow(x)),function(i)row(unlist(x[i,,drop=FALSE],use.names=FALSE),'td'),character(1)),collapse=''),'</tbody></table>') }

