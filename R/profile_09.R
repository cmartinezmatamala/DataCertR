
dc_profile_data <- function(x,codes=list(),k=1.5) {
 x <- dc_profile_input(x)
 structure(list(types=dc_profile_types(x),descriptive=dc_profile_describe(x),missing=dc_profile_missing(x,codes),cardinality=dc_profile_cardinality(x),anomalies=dc_profile_anomalies(x,k),semantics=dc_profile_semantics(x),indicators=dc_profile_indicators(x,codes),parameters=list(codes=codes,k=k)),class='datacertr_profile')
}

