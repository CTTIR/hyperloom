## Submission status

hyperloom 0.4.0 is a prepared source candidate, not yet submittable to CRAN.
It requires R 4.5 or later and installs and attaches nine CTTIR imaging
packages: cuvis.r, tivis.r, hyperspectR, hypervideoR, hyperspectaculR,
hyperannotatR, segmantR, hypermodR and qupflowR. These required packages
are available from the declared `Additional_repositories` repository,
<https://cttir.r-universe.dev>, but are not yet on CRAN/Bioconductor.
All nine must be accepted before hyperloom can be submitted. Required
dependencies have been retained; the development `Remotes` field is removed.

## Test environments

* Local: Ubuntu Linux (x86_64), R 4.6.2, 17 December 2026 (UTC):
  full `R CMD build` and `R CMD check --as-cran`, including examples,
  conformance and attachment tests, rebuilt vignettes and PDF/HTML manuals.
  The current member sources were installed in an isolated library; cuvis.r
  used its documented no-SDK mode. This does not qualify camera operation.
* Historical Linux, Windows and macOS results concern earlier source
  revisions. Hosted platform checks are required for this candidate.

## R CMD check results

0 errors | 1 warning | 0 notes

* checking CRAN incoming feasibility ... WARNING
  Maintainer: 'R. Heller <raban.heller@uni-ulm.de>'
  New submission
  Strong dependencies not in the CRAN or BioC software repositories:
    cuvis.r, tivis.r, hyperspectR, hypervideoR, hyperspectaculR,
    hyperannotatR, segmantR, hypermodR, qupflowR
  Availability using Additional_repositories specification: all yes
  (https://cttir.r-universe.dev)

All remaining checks pass, including namespace-only search-path preservation,
member attachment, conflict inspection and suppression of startup messages.
The current full check reports no invalid URLs.

## Downstream dependencies

There are currently no reverse dependencies on CRAN.
