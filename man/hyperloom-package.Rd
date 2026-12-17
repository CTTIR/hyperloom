\docType{package}
\name{hyperloom-package}
\alias{hyperloom}
\alias{hyperloom-package}
\title{CTTIR Hyperspectral Imaging Suite}
\description{
Install the nine suite members together. Calling \code{library(hyperloom)}
attaches their exported functions and prints versions and name conflicts.
Calling a helper with \code{hyperloom::} leaves the search path alone.
}
\details{
The two readers are \pkg{cuvis.r} and \pkg{tivis.r}. Use \pkg{hyperspectR}
for cubes, \pkg{hypervideoR} for recordings and \pkg{hyperspectaculR} for
visualisation. Review annotations with \pkg{hyperannotatR}, segment regions
with \pkg{segmantR}, prepare models with \pkg{hypermodR} and exchange
registered masks with \pkg{qupflowR}.

The suite requires R 4.5 or later. Each member retains its own licence
and optional system requirements. A stub build of \pkg{cuvis.r} permits
installation without vendor software. Reinstall that member against a
supported SDK for access to Cubert files. Attachment does not initialise
a camera or start a service.

Use \code{suppressPackageStartupMessages(library(hyperloom))} or set
\code{options(hyperloom.quiet = TRUE)} before attachment to omit the summary.
Already attached members keep their positions. Detaching the metapackage
leaves the members on the search path. In packages and reproducible scripts,
call member functions with their explicit namespace.
}
\seealso{\code{\link{hyperloom_packages}}, \url{https://github.com/CTTIR/hyperloom}}
\keyword{package}
