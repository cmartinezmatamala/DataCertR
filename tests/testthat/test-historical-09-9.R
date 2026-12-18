testthat::test_that("Historical 09.9", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(id=c('a','a','b'),year=c(1,2,1)); d <- data.frame(variable='v',period=1:2,definition='same',unit='a',evidence='doc')
g <- sf::st_sf(id=c('a','b'),geometry=sf::st_sfc(sf::st_point(c(0,0)),sf::st_point(c(1,1)),crs=4326))
checks <- c(result=inherits(e$dc_panel_spatial_audit(x,'id','year',1:2,g),'datacertr_panel_audit'), unchanged=identical(e$dc_panel_spatial_audit(x,'id','year',1:2)$source_hash,digest::digest(x,algo='sha256')), duplicate=fails(e$dc_panel_spatial_audit(rbind(x,x),'id','year',1:2)))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
