\name{hyperloom_preflight}
\alias{hyperloom_preflight}
\title{Check analysis steps across the installed suite}
\description{
Check for named function arguments in the active member packages.
Check SDK linkage only for the Cubert reader. No camera, acquisition,
external process or input file is opened.
}
\usage{
hyperloom_preflight(steps = NULL, extended = FALSE)
}
\arguments{
\item{steps}{Distinct step names in the desired order. The default checks
all nine. Use \code{acquisition} for recorded Cubert reads, \code{reference}
for a TIVITA evidence audit, \code{response} for spectral matching,
\code{temporal} for response maps and tracking, \code{display} for map
rendering, \code{layers} for overlapping masks, \code{stability} for
segmentation agreement, \code{assessment} for external splits, and
\code{registration} for exact QuPath pixel centres.}
\item{extended}{If \code{TRUE}, additionally check SDK identity, band
coverage, response fitting and validation, continuous runs, mask counts
and grouped prediction sets for the requested steps. Defaults to
\code{FALSE} to preserve the original workflow checks.}
}
\value{
A data frame in requested order with step, package, active version, required
interfaces, missing or incompatible functions, availability, reason and
qualification. A true \code{available} means the checked function arguments
are present and any required SDK linkage was detected. It gives no assurance
of runtime compatibility, quality, calibration or model validity.
\code{qualified} is always false.
}
\examples{
hyperloom_preflight(c("reference", "layers"), extended = TRUE)
hyperloom_preflight(c("acquisition", "temporal", "display"))
}
\seealso{\code{\link{hyperloom_capabilities}}}
