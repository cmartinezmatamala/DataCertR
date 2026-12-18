testthat::test_that("Hash-valid inconsistent audit state is rejected", {
 e <- asNamespace("DataCertR")
 a <- e$dc_audit_data(data.frame(v=1),list(list(id="a",criterion="C03",kind="domain",params=list(column="v",lower=0))))
 r <- a$records[[1]]
 r$state <- "NOT_APPLICABLE"
 r$evidence_hash <- NULL
 r$evidence_hash <- digest::digest(r,algo="sha256")
 a$records[[1]] <- r
 expect_identical(e$dc_audit_state(r$applicability,r$executed,NA),"UNKNOWN")
 expect_error(e$dc_ind_from_audit(a),"Invalid state")
})
