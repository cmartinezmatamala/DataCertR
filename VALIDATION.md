# Validation scope

The underlying 0.0.1 computational source passed internal phases 16 and 17.
The following is a summary of recorded evidence, not a new measurement.

| Recorded control | Result |
|---|---:|
| Global line coverage (inherited) | 93.25843% |
| Core line coverage (inherited) | 100% |
| Survey line coverage (inherited) | 100% |
| Candidate comparison cases | 31/31 |
| All comparative checks | 58/58 |
| Optional comparator packages available and passed | 6/6 |
| Benchmark measurements | 120 |

The empirical scope was restricted:
- CASEN 2024: documented variance pseudo-design for the tested mean; not all
  estimators or a general multistage design.
- ENE: two national unemployment rates compared with rounded released estimates.
- Latinobarometro: 1,200 Chilean cases, weighted point estimate; no claim about
  complete design-based population inference. Failed Stata parsing is outside scope.
- SINIM: 345 municipalities and five periods; mapping to a current dictionary
  does not establish that historical definitions are unchanged.
- Spatial checks: reference keys with 345 municipalities; one original empty
  provincial geometry in the 2022 boundary layer was retained and excluded
  from geometry computations. Static boundaries do not prove historical equivalence.
- DIPRES and CPLT: import evidence, not accounting equivalence or indicator comparability.
- IGD: undocumented special codes remain unchanged.

Phase 17 compared selected tasks; identical results do not establish
superiority over other software. Timing depends on the evaluated environment.
The internal review did not constitute independent external accreditation.

For 0.1.0 the R algorithms and historical tests are unchanged. The previous
coverage percentages are not results of a new 0.1.0 coverage run. The new
public interface must pass package build, check, examples and installed API
tests before integration. No private inputs or real microdata are bundled.
