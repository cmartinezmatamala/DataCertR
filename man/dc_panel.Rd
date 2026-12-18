\name{dc_panel}
\alias{dc_panel_keys}
\alias{dc_panel_balance}
\alias{dc_panel_gaps}
\alias{dc_panel_comparability}
\alias{dc_spatial_integrity}
\alias{dc_spacetime_join}
\alias{dc_panel_spatial_audit}
\title{Panel and spatial data checks}
\description{Check longitudinal keys, balance, gaps, documented comparability and spatial linkage.}
\usage{
dc_panel_keys(x, id, time)
dc_panel_balance(x, id, time, periods)
dc_panel_gaps(x, id, time, periods, max_cells=1e6)
dc_panel_comparability(dictionary)
dc_spatial_integrity(x, id)
dc_spacetime_join(x, g, id, time, geometry_time=NULL)
dc_panel_spatial_audit(
  x,
  id,
  time,
  periods,
  g=NULL,
  geometry_time=NULL,
  dictionary=NULL
)
}
\arguments{
  \item{x}{Panel data frame or, for spatial integrity checks, an sf object.}
  \item{id}{Name of the territorial or unit identifier, stored as character.}
  \item{time}{Name of the integer-valued period column.}
  \item{periods}{Explicit vector of distinct integer-valued periods.}
  \item{max_cells}{Upper limit on the number of unit-period combinations.}
  \item{dictionary}{Documentary data frame with variable, period, definition, unit and evidence.}
  \item{g}{Spatial sf object, with a known coordinate reference system.}
  \item{geometry_time}{Optional period column in the geometry table; NULL means a static reference.}
}
\details{Spatial linkage is based on supplied identifiers and periods, not geometric intersection. A static geometry reference does not demonstrate historical boundary equivalence. The dictionary check compares declared definitions and units, not their truth or substantive comparability. The optional sf package is needed for spatial operations.}
\value{Lists with key checks, balance or gap diagnostics, comparability results, geometry integrity or joined spatial data. The combined audit is a datacertr_panel_audit list.}
\examples{
x <- expand.grid(code = c("01", "02"), year = 2021:2023,
                 stringsAsFactors = FALSE)
dc_panel_keys(x, "code", "year")
dc_panel_balance(x, "code", "year", 2021:2023)
dc_panel_gaps(x[-1, ], "code", "year", 2021:2023)
}
