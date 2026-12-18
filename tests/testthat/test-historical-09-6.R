testthat::test_that("Historical 09.6", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(id=c('a','a','b'),year=c(1,2,1)); d <- data.frame(variable='v',period=1:2,definition='same',unit='a',evidence='doc')
g <- sf::st_sf(id=c('a','b'),geometry=sf::st_sfc(sf::st_point(c(0,0)),sf::st_point(c(1,1)),crs=4326))
checks <- c(valid=inherits(e$dc_spatial_input(g,'id'),'sf'), crs=fails(e$dc_spatial_input(sf::st_set_crs(g,NA),'id')), reject=fails(e$dc_spatial_input(x,'id')))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
