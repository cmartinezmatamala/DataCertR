testthat::test_that("Granular other checks", {
 e<-asNamespace("DataCertR")
x<-data.frame(v=1:2,id=c('a','b')); a<-e$dc_audit_data(x,list(list(id='a',criterion='C03',kind='schema',params=list(types=c(v='integer'))),list(id='b',criterion='C04',kind='unique',params=list(columns='id')),list(id='c',criterion='C05',kind='reference',params=list(column='id',reference=x,ref_column='id')))); expect_true(all(vapply(a$records,function(r)r$state=='PASS',logical(1))))
expect_error(e$dc_audit_reference(x,'absent',x,'id'),'Invalid reference'); expect_error(e$dc_audit_reference(x,'v',x,'v'),'Invalid reference keys'); expect_error(e$dc_audit_logic(x,'v','id','=='),'Incompatible'); expect_error(e$dc_audit_evidence(list(applicability='YES'),TRUE,TRUE,data_hash='bad'),'Invalid hash')
expect_error(e$dc_harm_type(c('a'),'logical')); expect_identical(e$dc_harm_type(TRUE,'logical'),TRUE); expect_error(e$dc_harm_date(1,'%Y-%m-%d')); expect_error(e$dc_harm_period(1,'year')); expect_error(e$dc_harm_units('a','m','cm',100)); expect_error(e$dc_harmonize_data(x,list(1)))
expect_error(e$dc_profile_missing(x,list(99))); expect_error(e$dc_report_table(1)); expect_false(e$dc_trace_verify(list())); expect_error(e$dc_trace_manifest(tempfile())); expect_error(e$dc_trace_diff(data.frame(a=1),data.frame(a=1))); expect_error(e$dc_trace_environment(1)); expect_error(e$dc_trace_bundle(list(),list(),data.frame(),list()))
p<-e$dc_profile_data(x); t<-e$dc_trace_bundle(e$dc_trace_new(),list(),data.frame(from=character(),to=character()),list()); r<-e$dc_report_build(a,profile=p,trace=t); expect_s3_class(r,'datacertr_report')

})
