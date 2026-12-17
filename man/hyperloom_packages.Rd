\name{hyperloom_packages}
\alias{hyperloom_packages}
\alias{hyperloom_status}
\alias{hyperloom_conflicts}
\alias{hyperloom_capabilities}
\title{Inspect suite versions, name conflicts and interfaces}
\description{
Inspect the local R session. These checks do not install software, read
recordings, launch external runtimes or qualify an instrument.
}
\usage{
hyperloom_packages()

hyperloom_status()

hyperloom_conflicts()

hyperloom_capabilities()
}
\value{
\code{hyperloom_packages()} returns the nine member names in attachment order.

\code{hyperloom_status()} returns a data frame of versions, remote revisions
when recorded, namespace and attachment status. A shadowed package has a
loaded namespace at a different location from the first installed copy.
Restart R in a clean project library if versions have changed.

\code{hyperloom_conflicts()} lists visible names shared by an attached
member and another search-path environment. The first binding and each
masked binding are identified without evaluating their values.

\code{hyperloom_capabilities()} loads namespaces to report installed
interfaces, the linked Cubert reader and a fingerprint of selected local
files. The fingerprint is for comparison within a platform. A linked
interface still needs a source read. Live acquisition and model transfer
require independent evidence. No row grants scientific clearance.
}
\examples{
hyperloom_packages()
hyperloom_status()
hyperloom_conflicts()
hyperloom_capabilities()[c("feature", "linked", "reason")]
}
\seealso{\code{\link{hyperloom-package}}}
