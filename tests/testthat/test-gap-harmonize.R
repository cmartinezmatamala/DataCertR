testthat::test_that("Directed harmonize checks", {
 e<-asNamespace("DataCertR")
expect_identical(e$dc_harm_type(c(1,2),'character'),c('1','2')); expect_identical(e$dc_harm_type(c('TRUE','FALSE'),'logical'),c(TRUE,FALSE)); expect_error(e$dc_harm_type('bad','double')); d<-as.Date('2020-01-01'); expect_identical(e$dc_harm_date(d),d); expect_identical(e$dc_harm_period(d,'year'),'2020'); expect_identical(e$dc_harm_period(d,'month'),'2020-01'); x<-data.frame(v=c('1','2')); y<-e$dc_harmonize_data(x,list(list(op='type',column='v',target='double')),TRUE); expect_equal(y$data$v,c(1,2)); expect_identical(e$dc_harm_restore(y),x); y$original$v[1]<-'3'; expect_error(e$dc_harm_restore(y)); expect_error(e$dc_harmonize_data(x,list(list(op='bad',column='v')))); expect_error(e$dc_harmonize_data(x,list(),NA))

})
