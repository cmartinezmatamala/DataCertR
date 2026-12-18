
dc_report_certification <- function(a,model='M01',custom=NULL) { r<-dc_certify(a,model,custom)$record;v<-r$verdict;list(dc_report_section('Certification (experimental protocol)',data.frame(level=v$level,score=v$score,model=v$model,record_hash=r$record_hash)),dc_report_section('Criterion states',r$criteria)) }

