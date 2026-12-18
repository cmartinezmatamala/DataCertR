
dc_audit_evidence <- function(rule,executed,ok=NA,details=list(),data_hash) {
 state <- dc_audit_state(rule$applicability,executed,ok); if(!is.character(data_hash)||length(data_hash)!=1L||is.na(data_hash)||!grepl('^[0-9a-f]{64}$',data_hash)) stop('Invalid hash'); record <- list(id=rule$id,criterion=rule$criterion,applicability=rule$applicability,executed=executed,state=state,details=details,data_hash=data_hash,rule_hash=digest::digest(rule,algo='sha256')); record$evidence_hash <- digest::digest(record,algo='sha256'); record
}

