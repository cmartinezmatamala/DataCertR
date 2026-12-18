testthat::test_that("RData selection and trust", {
 p <- tempfile(fileext=".RData"); on.exit(unlink(p)); a <- data.frame(x=1:3); b <- a; z <- 1
 save(a,z,file=p); testthat::expect_error(DataCertR:::dc_read_rdata(p),"trust"); testthat::expect_identical(DataCertR:::dc_read_rdata(p,TRUE),a)
 testthat::expect_identical(DataCertR:::dc_import_source(p,trusted=TRUE)$data,a)
 save(a,b,z,file=p); testthat::expect_error(DataCertR:::dc_read_rdata(p,TRUE),"Specify"); testthat::expect_identical(DataCertR:::dc_read_rdata(p,TRUE,"b"),b); testthat::expect_error(DataCertR:::dc_read_rdata(p,TRUE,"z"),"Unknown")
 save(a,file=p,compress=FALSE); testthat::expect_identical(DataCertR:::dc_import_source(p,trusted=TRUE)$data,a)
})
testthat::test_that("two stage design agrees with survey", {
 testthat::skip_if_not_installed("survey"); x <- data.frame(p=rep(1:4,each=2),s=1:8,w=rep(4,8),y=1:8,f1=8,f2=4)
 f <- DataCertR:::dc_survey_multistage; d <- f(x,"w",c("p","s"),fpc=c("f1","f2")); r <- survey::svydesign(ids=~p+s,weights=~w,fpc=~f1+f2,data=x)
 testthat::expect_equal(coef(survey::svymean(~y,d)),coef(survey::svymean(~y,r))); testthat::expect_equal(vcov(survey::svymean(~y,d)),vcov(survey::svymean(~y,r)))
 testthat::expect_error(f(x,"w","p"),"fields"); testthat::expect_error(f(x,"w",c("p","s"),strata="p"),"strata"); testthat::expect_error(f(x,"w",c("p","s"),fpc="f1"),"FPC"); testthat::expect_error(f(x,"w",c("p","s"),nest=NA),"nest"); x$w[1] <- 0; testthat::expect_error(f(x,"w",c("p","s")),"values")
})
