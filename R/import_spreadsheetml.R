dc_read_spreadsheetml <-
function (path, sheet = NULL, header = FALSE, max_cells = 2e+06) 
{
    path <- dc_import_path(path)
    if (!requireNamespace("xml2", quietly = TRUE)) 
        stop("xml2 required")
    size <- file.info(path)$size
    if (size > 100 * 1024^2) 
        stop("XML size limit")
    b <- readBin(path, "raw", n = size)
    if (length(b) >= 3L && identical(b[1:3], as.raw(c(239, 187, 191)))) 
        b <- b[-(1:3)]
    if (any(b == as.raw(0))) 
        stop("Unsupported XML encoding")
    s <- rawToChar(b)
    clean <- sub("^[ \\t\\r\\n]+(?=<\\?xml)", "", s, perl = TRUE)
    if (grepl("<!DOCTYPE|<!ENTITY", clean, ignore.case = TRUE)) 
        stop("DTD/entity declarations rejected")
    doc <- xml2::read_xml(charToRaw(clean), options = "NONET")
    ns <- c(ss = "urn:schemas-microsoft-com:office:spreadsheet")
    if (length(xml2::xml_find_all(doc, "/ss:Workbook", ns)) != 1L) 
        stop("Not SpreadsheetML workbook")
    sheets <- xml2::xml_find_all(doc, "/ss:Workbook/ss:Worksheet", ns)
    names <- xml2::xml_attr(sheets, "ss:Name", ns = ns)
    if (!length(names) || anyNA(names) || anyDuplicated(names)) 
        stop("Invalid worksheets")
    if (is.null(sheet)) {
        if (length(names) != 1L) 
            stop("Specify sheet")
        sheet <- names[1L]
    }
    if (is.numeric(sheet)) {
        if (length(sheet) != 1L || is.na(sheet) || sheet != floor(sheet) || sheet < 1 || sheet > length(names)) 
            stop("Invalid sheet")
        sheet <- names[sheet]
    }
    if (length(sheet) != 1L || !sheet %in% names) 
        stop("Unknown sheet")
    tables <- xml2::xml_find_all(sheets[[match(sheet, names)]], "./ss:Table", ns)
    if (length(tables) != 1L) 
        stop("Expected one table")
    tab <- tables[[1L]]
    attrn <- function(node, key, default) {
        v <- xml2::xml_attr(node, paste0("ss:", key), ns = ns)
        if (is.na(v)) 
            return(default)
        if (!grepl("^[0-9]+$", v)) 
            stop("Invalid XML index")
        v <- as.numeric(v)
        if (!is.finite(v) || v > max_cells) 
            stop("XML index limit")
        v
    }
    nr <- attrn(tab, "ExpandedRowCount", 0)
    nc <- attrn(tab, "ExpandedColumnCount", 0)
    rows <- xml2::xml_find_all(tab, "./ss:Row", ns)
    ri <- 0
    vals <- list()
    types <- list()
    coords <- list()
    merges <- list()
    formulas <- list()
    for (row in rows) {
        rr <- attrn(row, "Index", ri + 1)
        if (rr <= ri) 
            stop("Nonmonotonic row index")
        ri <- rr
        ci <- 0
        nr <- max(nr, ri)
        cells <- xml2::xml_find_all(row, "./ss:Cell", ns)
        for (cell in cells) {
            cc <- attrn(cell, "Index", ci + 1)
            if (cc <= ci) 
                stop("Nonmonotonic cell index")
            ci <- cc
            across <- attrn(cell, "MergeAcross", 0)
            down <- attrn(cell, "MergeDown", 0)
            ci <- ci + across
            nc <- max(nc, ci)
            nr <- max(nr, ri + down)
            if (nr * nc > max_cells) 
                stop("Cell limit exceeded")
            d <- xml2::xml_find_all(cell, "./ss:Data", ns)
            if (length(d) > 1L) 
                stop("Multiple Data elements")
            if (length(d)) {
                coords[[length(coords) + 1L]] <- c(ri, cc)
                vals[[length(vals) + 1L]] <- xml2::xml_text(d[[1L]])
                types[[length(types) + 1L]] <- xml2::xml_attr(d[[1L]], "ss:Type", ns = ns)
            }
            if (across + down > 0) 
                merges[[length(merges) + 1L]] <- c(ri, cc, across, down)
            f <- xml2::xml_attr(cell, "ss:Formula", ns = ns)
            if (!is.na(f)) 
                formulas[[length(formulas) + 1L]] <- list(row = ri, col = cc, formula = f)
        }
    }
    if (nr * nc > max_cells) 
        stop("Cell limit exceeded")
    mat <- matrix(NA_character_, nr, nc)
    typ <- mat
    if (length(coords)) {
        ij <- do.call(rbind, coords)
        mat[ij] <- unlist(vals)
        typ[ij] <- unlist(types)
    }
    data <- as.data.frame(mat, stringsAsFactors = FALSE)
    names(data) <- paste0("V", seq_len(nc))
    if (isTRUE(header)) {
        if (!nr) 
            stop("No header")
        names(data) <- mat[1L, ]
        data <- data[-1L, , drop = FALSE]
    }
    list(data = data, types = typ, sheet = sheet, sheets = names, normalized = !identical(s, clean), 
        merges = merges, formulas = formulas, dimensions = c(nr, nc))
}
