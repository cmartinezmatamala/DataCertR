
dc_inventory_sources <- function(directory,recursive=TRUE) {
 stopifnot(length(directory)==1L,dir.exists(directory))
 files <- sort(list.files(directory,recursive=recursive,full.names=TRUE,all.files=TRUE,no..=TRUE)); files <- files[!dir.exists(files)]
 rows <- lapply(files,function(p) {
  info <- file.info(p); d <- tryCatch(dc_detect_format(p),error=function(z) list(extension=NA_character_,format=NA_character_,status='ERROR',evidence=conditionMessage(z)))
  data.frame(path=normalizePath(p,winslash='/',mustWork=FALSE),bytes=info$size,modified_utc=format(info$mtime,tz='UTC',usetz=TRUE),extension=d$extension,format=d$format,status=d$status,evidence=d$evidence,stringsAsFactors=FALSE)
 })
 if(!length(rows)) return(data.frame(path=character(),bytes=numeric(),modified_utc=character(),extension=character(),format=character(),status=character(),evidence=character()))
 do.call(rbind,rows)
}

