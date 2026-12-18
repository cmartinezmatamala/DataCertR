
dc_harm_event <- function(before,after,rule) {
 if(!requireNamespace('digest',quietly=TRUE)) stop('digest required')
 list(rule=rule,before_hash=digest::digest(before,algo='sha256'),after_hash=digest::digest(after,algo='sha256'),changed=!identical(before,after),rows_before=nrow(before),rows_after=nrow(after))
}
dc_harm_restore <- function(result) {
 if(!inherits(result,'datacertr_harmonized')||is.null(result$original)) stop('Original snapshot required')
 if(!identical(digest::digest(result$original,algo='sha256'),result$original_hash)) stop('Snapshot integrity failure'); result$original
}

