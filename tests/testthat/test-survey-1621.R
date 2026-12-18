
testthat::test_that('survey edge cases and analytical checks', {
 testthat::skip_if_not_installed('survey')
 x <- data.frame(p=rep(1:4,each=4),s=1:16,w=4,y=1:16,h=rep(1:2,each=8),g=factor(rep(c('a','b'),8)))
 f <- DataCertR:::dc_survey_extended
 x[['.dc_1_6']] <- 1
 # Force a collision with the generated temporary name.
 x[[paste0('.dc_1_',ncol(x)+1L)]] <- 1
 d <- f(x,'w','s'); testthat::expect_equal(as.numeric(stats::coef(survey::svymean(~y,d))),8.5)
 x[['non syntactic']] <- x$y
 d <- f(x,'w','s'); testthat::expect_error(DataCertR:::dc_survey_precision_extended(d,'non syntactic'),'syntactic')
 # Explicitly simulate an unavailable optional dependency, not a real uninstall.
 a <- DataCertR:::dc_survey_design; b <- DataCertR:::dc_survey_multistage
 env <- new.env(parent=environment(a)); env$requireNamespace <- function(package,...) FALSE
 environment(a) <- env; environment(b) <- env
 testthat::expect_error(a(x,DataCertR:::dc_survey_spec('w')),'Install survey')
 testthat::expect_error(b(x,'w',c('p','s')),'Install survey')
})
testthat::test_that('independent finite population and replication identities', {
 testthat::skip_if_not_installed('survey')
 x <- data.frame(id=1:8,y=c(1,3,4,7,9,10,13,15),w=5,N=40,g=factor(rep(c('a','b'),each=4)))
 f <- DataCertR:::dc_survey_extended; d <- f(x,'w','id',fpc='N')
 a <- survey::svymean(~y,d); testthat::expect_equal(as.numeric(stats::coef(a)),mean(x$y)); testthat::expect_equal(as.numeric(stats::vcov(a)),(1-8/40)*stats::var(x$y)/8)
 d0 <- f(x,'w','id'); jk <- DataCertR:::dc_survey_replicates(d0,'JK1'); a <- survey::svymean(~y,jk); loo <- vapply(seq_len(8),function(i) mean(x$y[-i]),0.0)
 testthat::expect_equal(as.numeric(stats::vcov(a)),7/8*sum((loo-mean(loo))^2))
 sub <- DataCertR:::dc_survey_domain(d0,'g','a'); testthat::expect_equal(as.numeric(stats::coef(survey::svymean(~y,sub))),mean(x$y[x$g=='a']))
 pop <- data.frame(g=factor(c('a','b')),Freq=c(12,28)); ps <- DataCertR:::dc_survey_poststratify(d0,~g,pop); rk <- DataCertR:::dc_survey_rake(d0,list(~g),list(pop)); target <- sum(c(12,28)*as.numeric(tapply(x$y,x$g,mean)))/40
 for(z in list(ps,rk)) testthat::expect_equal(as.numeric(stats::coef(survey::svymean(~y,z))),target)
 cal <- DataCertR:::dc_survey_calibrate(d0,~g,c('(Intercept)'=40,gb=28)); testthat::expect_equal(as.numeric(stats::coef(survey::svymean(~y,cal))),target)
})

