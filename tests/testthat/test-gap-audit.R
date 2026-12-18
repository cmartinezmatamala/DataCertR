testthat::test_that("Directed audit checks", {
 e<-asNamespace("DataCertR")
x<-data.frame(v=c(1,2,NA),w=c(2,1,3),id=c('a','b',NA_character_)); expect_true(e$dc_audit_schema(x,c(v='numeric'))$ok); expect_error(e$dc_audit_schema(x,c(v='numeric'),-1)); expect_false(e$dc_audit_domain(x,'v',allowed=1)$ok); expect_error(e$dc_audit_domain(x,'v',allowed='1')); expect_error(e$dc_audit_domain(x,'v',lower=Inf)); expect_false(e$dc_audit_logic(x,'v','w','<=')$ok); expect_true(is.na(e$dc_audit_unique(x,'id')$ok)); expect_false(e$dc_audit_reference(x,'id',data.frame(id='a'),'id')$ok); expect_error(e$dc_audit_unique(x,'absent'))

})
