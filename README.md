# PhysioReport

<!-- badges: start -->
[![r-universe](https://x-biosignal.r-universe.dev/badges/PhysioReport)](https://x-biosignal.r-universe.dev/PhysioReport)
<!-- badges: end -->

Clinical report generation for the [x-biosignal](https://github.com/x-biosignal)
ecosystem: parameterized, bilingual (JA/EN), colorblind-safe reports (gait, HRV,
EMG) with normative overlays and MDC/MCID-annotated change.

## Installation

```r
# the containers build on Bioconductor, so its repositories are needed too
install.packages("BiocManager", repos = "https://cloud.r-project.org")
install.packages("PhysioReport",
  repos = c("https://x-biosignal.r-universe.dev", BiocManager::repositories()))
```

## Check the direction of change

In this synthetic example, a higher score and lower pain both indicate
improvement. The thresholds are illustrative. Classification describes
the magnitude of the change. A positive `improvement` indicates benefit.

```r
library(PhysioReport)
changes <- annotateChange(c(score = 20, pain = 7), c(score = 31, pain = 4),
                          mdc = c(5, 1), mcid = c(9, 2),
                          direction = c("increase", "decrease"))
changes
stopifnot(identical(changes$change, c(11, -3)),
          identical(changes$improvement, c(11, 3)))
plotChangeAnnotated(changes)
```

## Governance & support

Part of the [Physio ecosystem](https://x-biosignal.r-universe.dev). Community and
policy documents live in the umbrella repository:

- [Code of Conduct](https://github.com/x-biosignal/PhysioExperiment/blob/main/CODE_OF_CONDUCT.md)
- [Contributing](https://github.com/x-biosignal/PhysioExperiment/blob/main/CONTRIBUTING.md)
- [Governance](https://github.com/x-biosignal/PhysioExperiment/blob/main/GOVERNANCE.md)
- [Support](https://github.com/x-biosignal/PhysioExperiment/blob/main/SUPPORT.md)
- [Security policy](https://github.com/x-biosignal/PhysioExperiment/blob/main/SECURITY.md)
- [Deprecation & lifecycle policy](https://github.com/x-biosignal/PhysioExperiment/blob/main/DEPRECATION.md)
