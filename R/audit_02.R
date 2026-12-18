
dc_audit_registry <- function(rules) {
 if(!is.list(rules)||!length(rules)) stop('Empty registry')
 rules <- lapply(rules,function(r) do.call(dc_audit_rule,r)); ids <- vapply(rules,function(r) r$id,character(1)); if(anyDuplicated(ids)) stop('Duplicate rule'); rules
}

