testthat::test_that("Directed core checks", {
 e<-asNamespace("DataCertR")
d<-e$dc_ind_catalog(); x<-data.frame(id=d$id,state='PASS'); w<-e$dc_ind_weights(); expect_identical(e$dc_cert_level(x,w)$level,'L4'); x$state[which(!d$critical)[1]]<-'FAIL'; expect_identical(e$dc_cert_level(x,w)$level,'L3')
a<-e$dc_audit_data(data.frame(v=1),list(list(id='a',criterion='C03',kind='domain',params=list(column='v',lower=0))))
expect_s3_class(e$dc_certify(a),'datacertr_certification'); expect_identical(e$dc_ind_from_audit(a)$state[match('C03',d$id)],'PASS')
b<-a; b$records[[1]]$state<-'FAIL'; expect_error(e$dc_ind_from_audit(b),'Invalid evidence')

})
