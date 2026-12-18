testthat::test_that("Granular core checks", {
 e<-asNamespace("DataCertR")
d<-e$dc_ind_catalog(); x<-data.frame(id=d$id,state=ifelse(d$critical,'PASS','NOT_APPLICABLE')); w<-setNames(as.numeric(!d$critical),d$id)
expect_identical(e$dc_cert_level(x,w)$reason,'UNDEFINED_LOWER')
a<-e$dc_audit_data(data.frame(v=1),list(list(id='a',criterion='C01',kind='domain',params=list(column='v',lower=0))))
expect_error(e$dc_ind_from_audit(a),'Criterion outside scoring universe')
a<-e$dc_audit_data(data.frame(v=1),list(list(id='a',criterion='C03',kind='domain',params=list(column='v',lower=2)),list(id='b',criterion='C04',kind='domain',applicability='UNDETERMINED')))
y<-e$dc_ind_from_audit(a); expect_identical(y$state[match(c('C03','C04'),y$id)],c('FAIL','UNDETERMINED'))
b<-a; r<-b$records[[1]]; r$executed<-FALSE; r$evidence_hash<-NULL; r$evidence_hash<-digest::digest(r,algo='sha256'); b$records[[1]]<-r
expect_error(e$dc_ind_from_audit(b),'Invalid state|Invalid')

if (exists('local_mocked_bindings',asNamespace('testthat'),inherits=FALSE)) { testthat::local_mocked_bindings(dc_cert_verify=function(r) FALSE,.package='DataCertR'); expect_error(e$dc_certify(a),'Invalid record') }

})
