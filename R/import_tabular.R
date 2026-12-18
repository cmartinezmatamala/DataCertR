
dc_detect_encoding <- function(path) {
 b <- dc_read_signature(path)
 if (length(b)>=3L && identical(b[1:3],as.raw(c(239,187,191)))) return('UTF-8-BOM')
 if (length(b)>=2L && identical(b[1:2],as.raw(c(255,254)))) return('UTF-16LE')
 if (length(b)>=2L && identical(b[1:2],as.raw(c(254,255)))) return('UTF-16BE')
 if (!any(b==as.raw(0)) && validUTF8(rawToChar(b))) return('UTF-8')
 NA_character_
}
dc_detect_delimiter <- function(path, encoding='UTF-8') {
 con <- file(dc_import_path(path),open='rt',encoding=encoding); on.exit(close(con))
 lines <- readLines(con,n=50L,warn=FALSE)
 candidates <- c(',', ';', '\t', '|')
 good <- vapply(candidates,function(s) {
  tc <- textConnection(lines); on.exit(close(tc))
  z <- tryCatch(utils::count.fields(tc,sep=s,quote='"',comment.char='',blank.lines.skip=TRUE),error=function(e) integer())
  z <- z[!is.na(z)]; length(z)>=2L && all(z>1L) && length(unique(z))==1L
 },logical(1))
 if(sum(good)==1L) candidates[good] else NA_character_
}
dc_read_delimited <- function(path, sep=NULL, encoding=NULL, header=TRUE, na.strings=character(), colClasses='character', dec='.') {
 path <- dc_import_path(path)
 if(is.null(encoding)) encoding <- dc_detect_encoding(path)
 if(length(encoding)!=1L || is.na(encoding)) dc_import_error('Specify source encoding.','ENCODING_REQUIRED')
 if(is.null(sep)) sep <- dc_detect_delimiter(path,encoding)
 if(length(sep)!=1L || is.na(sep) || nchar(sep)!=1L) dc_import_error('Specify an unambiguous delimiter.','DELIMITER_REQUIRED')
 con <- file(path,open='rt',encoding=encoding); on.exit(close(con))
 counts <- utils::count.fields(con,sep=sep,quote='"',comment.char='',blank.lines.skip=TRUE)
 counts <- counts[!is.na(counts)]
 if(!length(counts) || length(unique(counts))!=1L) dc_import_error('Empty or irregular records.','IRREGULAR_RECORDS')
 close(con); con <- file(path,open='rt',encoding=encoding)
 utils::read.table(con,header=header,sep=sep,quote='"',comment.char='',check.names=FALSE,stringsAsFactors=FALSE,colClasses=colClasses,na.strings=na.strings,dec=dec,fill=FALSE,strip.white=FALSE,row.names=NULL,blank.lines.skip=TRUE)
}
dc_excel_sheets <- function(path) {
 if(!requireNamespace('readxl',quietly=TRUE)) dc_import_error('Install optional package readxl.','DEPENDENCY_REQUIRED')
 readxl::excel_sheets(dc_import_path(path))
}
dc_read_excel <- function(path, sheet=NULL, header=TRUE, col_types='text', na=character()) {
 sheets <- dc_excel_sheets(path)
 if(is.null(sheet)) {if(length(sheets)!=1L) dc_import_error('Specify a worksheet.','SHEET_REQUIRED'); sheet <- sheets[1L]}
 as.data.frame(readxl::read_excel(path,sheet=sheet,col_names=header,col_types=col_types,na=na,trim_ws=FALSE,.name_repair='minimal'),check.names=FALSE)
}
dc_read_tabular <- function(path, ...) {
 path <- dc_import_path(path); d <- dc_detect_format(path)
 if(is.na(d$extension) || !d$extension %in% c('csv','tsv','txt','xlsx','xls') || d$status %in% c('EMPTY','MISMATCH','UNSUPPORTED','UNKNOWN')) dc_import_error('Not an eligible tabular source.','FORMAT_REJECTED')
 if(!is.na(d$signature) && !d$extension %in% c('xlsx','xls')) dc_import_error('Binary source rejected.','FORMAT_REJECTED')
 warnings <- character()
 data <- withCallingHandlers(if(d$extension %in% c('xlsx','xls')) dc_read_excel(path,...) else dc_read_delimited(path,...),warning=function(w) {warnings <<- c(warnings,conditionMessage(w)); invokeRestart('muffleWarning')})
 result <- dc_import_result(path,d$extension,data,warnings)
 result$source$detection <- d
 result
}

