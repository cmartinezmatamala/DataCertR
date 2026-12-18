testthat::test_that("Historical 09.8", {
 (function() {
 e <- asNamespace("DataCertR")
 fails <- function(x) tryCatch({force(x);FALSE},error=function(e) TRUE)
x <- data.frame(id=c('a','a','b'),year=c(1,2,1)); d <- data.frame(variable='v',period=1:2,definition='same',unit='a',evidence='doc')
g <- sf::st_sf(id=c('a','b'),geometry=sf::st_sfc(sf::st_point(c(0,0)),sf::st_point(c(1,1)),crs=4326))
checks <- c(matched=nrow(e$dc_spacetime_join(x,g,'id','year')$data)==3, unmatched=identical(e$dc_spacetime_join(x,g[1,],'id','year')$unmatched,3L), reject=fails(e$dc_spacetime_join(x,rbind(g,g),'id','year')))
 testthat::expect_true(length(checks)>0L)
 for (i in seq_along(checks)) testthat::expect_true(isTRUE(checks[[i]]), info=names(checks)[i])
 })()
})
