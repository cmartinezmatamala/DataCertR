testthat::test_that("Recovered import stage 04.6", {
 (function(){
 e <- asNamespace("DataCertR")
 out <- tempfile(); dir.create(out); dir.create(file.path(out,'Fixtures')); on.exit(unlink(out,recursive=TRUE),add=TRUE)

 deps <- 'sf'; testthat::skip_if_not_installed('sf')
 fixture <- function(n) file.path(out,'Fixtures',n)
 fails <- function(expr) tryCatch({force(expr);FALSE},error=function(z) TRUE)
 pts <- sf::st_as_sf(data.frame(id=c('001','002'),x=c(1,2),y=c(3,4)),coords=c('x','y'),crs=4326)
 g <- fixture('data.gpkg'); sf::st_write(pts,g,layer='first',quiet=TRUE); sf::st_write(pts,g,layer='second',quiet=TRUE)
 s <- fixture('data.shp'); sf::st_write(pts,s,quiet=TRUE)
 j <- fixture('data.geojson'); sf::st_write(pts,j,quiet=TRUE)
 a <- e$dc_read_spatial(g,'first'); b <- e$dc_read_spatial(s); c <- e$dc_read_spatial(j)
 bad <- fixture('bad.geojson'); writeLines('%PDF-1.7',bad); empty <- fixture('empty.shp'); file.create(empty)
 broken <- fixture('broken.shp'); file.copy(s,broken)
 nocrs <- sf::st_set_crs(pts,NA)
 ring <- matrix(c(0,0,2,2,0,2,2,0,0,0),ncol=2,byrow=TRUE)
 invalid <- sf::st_sf(geometry=sf::st_sfc(sf::st_polygon(list(ring))))
 checks <- c(gpkg_class=inherits(a$data,'sf'),shp_class=inherits(b$data,'sf'),geojson_class=inherits(c$data,'sf'),gpkg_layers=length(e$dc_spatial_layers(g)$name)==2,layer_required=fails(e$dc_read_spatial(g)),layer_invalid=fails(e$dc_read_spatial(g,'absent')),gpkg_id=identical(a$data$id,pts$id),shp_id=identical(b$data$id,pts$id),geojson_id=identical(c$data$id,pts$id),crs_known=a$metadata$crs$known,crs_epsg=a$metadata$crs$epsg==4326,crs_unknown=!e$dc_validate_crs(nocrs)$known,geometry_valid=all(a$metadata$geometry$valid),geometry_invalid=e$dc_validate_geometry(invalid)$invalid==1,components=all(!is.na(b$source$components$path[b$source$components$required])),missing_components=fails(e$dc_read_spatial(broken)),mismatch=fails(e$dc_read_spatial(bad)),empty=fails(e$dc_read_spatial(empty)),result=inherits(a,'datacertr_import_result'),status=identical(c$status,'READ'),coordinates=isTRUE(all.equal(unname(sf::st_coordinates(a$data)),unname(sf::st_coordinates(pts)))),rows=a$metadata$rows==2)

 for(j in seq_along(checks)) testthat::expect_true(isTRUE(checks[[j]]),info=names(checks)[j])
 })()
})
