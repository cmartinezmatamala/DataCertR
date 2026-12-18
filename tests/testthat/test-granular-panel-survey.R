testthat::test_that("Granular panel-survey checks", {
 e<-asNamespace("DataCertR")
x<-data.frame(id=c('a','a'),t=1:2); bad<-x; bad$id[1]<-''; expect_error(e$dc_panel_input(bad,'id','t'),'Invalid identifier'); expect_error(e$dc_panel_balance(rbind(x,x),'id','t',1:2),'Duplicate')
testthat::skip_if_not_installed('sf'); g<-sf::st_as_sf(data.frame(id=c('a','a'),t=1:2,lon=c(0,1),lat=c(0,1)),coords=c('lon','lat'),crs=4326)
j<-e$dc_spacetime_join(x,g,'id','t','t'); expect_equal(j$geometry_index,1:2); expect_error(e$dc_spacetime_join(x,rbind(g,g),'id','t','t'),'Duplicate geometry'); expect_error(e$dc_spacetime_join(rbind(x,x),g,'id','t','t'),'Duplicate panel'); expect_error(e$dc_spacetime_join(g,g,'id','t','t'),'nonspatial')
d<-data.frame(variable='v',period=1:2,definition='same',unit='u',evidence='source'); expect_true(e$dc_panel_spatial_audit(x,'id','t',1:2,dictionary=d)$comparability$consistent)
p<-tempfile();dir.create(p); f<-file.path(p,'g.shp'); sf::st_write(g,f,quiet=TRUE); expect_s3_class(e$dc_import_source(f)$data,'sf')

unlink(p,recursive=TRUE)

})
