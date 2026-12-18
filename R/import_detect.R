dc_read_signature <- function(path, n=8192L) {
  path <- dc_import_path(path)
  if (!is.numeric(n) || length(n)!=1L || !is.finite(n) || n<1 || n>65536 || n!=floor(n)) dc_import_error("Invalid signature length.","INVALID_LENGTH")
  con <- file(path,"rb"); on.exit(close(con)); readBin(con,"raw",n=as.integer(n))
}
dc_detect_extension <- function(path) {
  ext <- tolower(tools::file_ext(path)); if (ext %in% dc_import_registry()$format) ext else NA_character_
}
dc_detect_signature <- function(b) {
  starts <- function(x) length(b)>=length(x) && identical(b[seq_along(x)],x)
  if (starts(charToRaw("%PDF-"))) return("pdf")
  if (starts(charToRaw("PAR1"))) return("parquet")
  if (starts(charToRaw("$FL2"))) return("sav")
  if (starts(charToRaw("$FL3"))) return("zsav")
  if (starts(charToRaw("<stata_dta>"))) return("dta")
  if (starts(c(charToRaw("SQLite format 3"),as.raw(0)))) return("sqlite")
  if (starts(as.raw(c(208,207,17,224,161,177,26,225)))) return("ole")
  if (starts(as.raw(c(80,75,3,4))) || starts(as.raw(c(80,75,5,6)))) return("zip")
  if (starts(as.raw(c(31,139)))) return("gzip")
  if (starts(as.raw(c(0,0,39,10)))) return("shp")
  if (starts(charToRaw("X\n")) || starts(charToRaw("A\n")) || starts(charToRaw("B\n"))) return("r_serialization")
  NA_character_
}
dc_detect_structure <- function(b) {
  if (!length(b) || any(b==as.raw(0))) return(NA_character_)
  if (length(b)>=3L && identical(b[1:3],as.raw(c(239,187,191)))) b <- b[-(1:3)]
  if (!length(b) || any(as.integer(b)<32L & !as.integer(b) %in% c(9L,10L,13L))) return(NA_character_)
  s <- rawToChar(b); if (!validUTF8(s)) return(NA_character_)
  s <- trimws(s); if (!nzchar(s)) return(NA_character_)
  if (substr(s,1L,1L) %in% c("{","[")) return("json_like")
  if (grepl("^<",s)) return("xml_like")
  lines <- strsplit(s,"\n",fixed=TRUE)[[1]]; lines <- lines[nzchar(trimws(lines))]
  if (length(lines)>=2L) {
    count <- function(sep) nchar(lines,type="bytes")-nchar(gsub(sep,"",lines,fixed=TRUE),type="bytes")
    tab <- count("\t"); comma <- count(","); semi <- count(";")
    stable <- function(x) all(x>0) && length(unique(x))==1L
    if (stable(tab) && !stable(comma) && !stable(semi)) return("tsv_like")
    if (!stable(tab) && (stable(comma) || stable(semi))) return("csv_like")
  }
  "text_like"
}
dc_detect_format <- function(path) {
  path <- dc_import_path(path); b <- dc_read_signature(path); ext <- dc_detect_extension(path)
  sig <- dc_detect_signature(b); st <- if (is.na(sig)) dc_detect_structure(b) else NA_character_
  if (is.na(sig) && length(b) && !any(b==as.raw(0)) && grepl("urn:schemas-microsoft-com:office:spreadsheet",rawToChar(b),fixed=TRUE,useBytes=TRUE) && grepl("<([[:alnum:]_]+:)?Workbook[[:space:]>]",rawToChar(b),useBytes=TRUE)) {
    return(structure(list(path=path,format="spreadsheetml",extension=ext,signature=sig,structure="xml_spreadsheet",status=if (identical(ext,"xml")) "PROBABLE" else "MISMATCH",evidence="SpreadsheetML namespace and Workbook marker"),class="datacertr_format_detection"))
  }
  if (identical(ext,"rdata") && length(b)>=5L && !any(b[1:5]==as.raw(0)) && rawToChar(b[1:5]) %in% c("RDX2\n","RDX3\n","RDA2\n","RDA3\n","RDB2\n","RDB3\n")) sig <- "rdata"
  fmt <- ext; status <- "UNKNOWN"; evidence <- "No conclusive evidence"
  if (!length(b)) {status <- "EMPTY"; fmt <- NA_character_; evidence <- "Empty file"}
  else if (!is.na(sig)) {
    compatible <- switch(sig,zip="xlsx",ole="xls",gzip=c("rds","rdata"),sqlite="gpkg",r_serialization=c("rds","rdata"),sig)
    if (!is.na(ext) && !ext %in% compatible) {status <- "MISMATCH"; fmt <- NA_character_}
    else if (sig=="pdf") {status <- "UNSUPPORTED"; fmt <- NA_character_}
    else if (sig %in% c("zip","ole","gzip","sqlite","r_serialization")) {status <- "AMBIGUOUS"}
    else {fmt <- sig; status <- "PROBABLE"}
    evidence <- paste("Binary signature:",sig)
  } else if (!is.na(st)) {
    compatible <- switch(st,json_like=c("json","geojson"),xml_like="xml",csv_like=c("csv","txt"),tsv_like=c("tsv","txt"),text_like=c("txt","csv","tsv"),character())
    if (!is.na(ext) && !ext %in% compatible) {status <- "MISMATCH"; fmt <- NA_character_}
    else if (!is.na(ext)) status <- "PROBABLE"
    else {status <- "AMBIGUOUS"; fmt <- NA_character_}
    evidence <- paste("Structural heuristic:",st)
  } else if (!is.na(ext)) {status <- "AMBIGUOUS"; evidence <- "Extension only"}
  structure(list(path=path,format=fmt,extension=ext,signature=sig,structure=st,status=status,evidence=evidence),class="datacertr_format_detection")
}
