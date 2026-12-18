testthat::test_that("Granular survey checks", {
 e<-asNamespace("DataCertR")
testthat::skip_if_not_installed('survey'); x<-data.frame(w=rep(2,4),h=rep(c('a','b'),each=2),p=1:4,v=c(1,2,3,NA),s=letters[1:4]); s<-e$dc_survey_spec('w','h','p'); bad<-x;bad$p[1]<-NA;expect_error(e$dc_survey_psu(bad,s),'Missing PSU'); d<-e$dc_survey_design(x,s); expect_error(e$dc_survey_estimate(d,'absent'),'Invalid variable'); expect_error(e$dc_survey_estimate(d,'s'),'Numeric variable'); expect_error(e$dc_survey_estimate(d,'v'),'Missing outcome'); expect_equal(as.numeric(e$dc_survey_estimate(d,'v',na_rm=TRUE)),2)

})
