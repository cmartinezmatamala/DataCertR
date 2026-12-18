library(DataCertR)
x <- datacertr_info()
stopifnot(identical(x$package, "DataCertR"), nzchar(x$version))
