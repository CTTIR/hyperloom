# hyperloom <picture class="cttir-readme-logo"><source class="cttir-logo-dark-source" media="(prefers-color-scheme: dark)" srcset="man/figures/logo-with-name-dark.png" /><img src="man/figures/logo-with-name.png" align="right" alt="hyperloom logo" width="120" height="139" /></picture>


Zenodo DOI reserved for the release: `10.5281/zenodo.24426398` (not yet published).


**CTTIR Hyperspectral Imaging Suite**

`hyperloom` is an installation framework for these five packages and their
required R dependencies:

| Package | Role |
|:--|:--|
| [hyperspectR](https://github.com/CTTIR/hyperspectR) | Hyperspectral processing and analysis |
| [hyperspectaculR](https://github.com/CTTIR/hyperspectaculR) | Hyperspectral visualisation |
| [cuvis.r](https://github.com/CTTIR/cuvis.r) | Cubert CUVIS recordings |
| [tivis.r](https://github.com/CTTIR/tivis.r) | TIVITA recordings |
| [hypervideoR](https://github.com/CTTIR/hypervideoR) | Indexed spectral recordings, scan series, time and quality evidence |

## Installation

The packages declare R 4.1 or later. For a development installation with the latest interfaces, use a fresh library and install the readers first.

```r
for (pkg in c("tivis.r", "cuvis.r", "hyperspectR", "hyperspectaculR",
              "hypervideoR", "hyperloom")) {
  remotes::install_github(paste0("CTTIR/", pkg), upgrade = "never")
}
```

Once all five builds are available, the CTTIR R-universe can resolve the full suite.

```r
install.packages(
  "hyperloom",
  repos = c("https://cttir.r-universe.dev", "https://cloud.r-project.org")
)
```

The package metadata declares all five members as required dependencies and
names the CTTIR R-universe in `Additional_repositories`, so installers resolve
the members and their required dependencies recursively. Installing from
GitHub with `remotes::install_github("CTTIR/hyperloom", dependencies = NA)`
uses the public GitHub source for `hypervideoR` via the `Remotes` field.
The other members need to be installed already or available on R-universe.
The setting `dependencies = NA` selects required R dependencies. Pass
`upgrade = "never"` to retain the member versions already installed: hyperloom
declares no minimum member versions, so an older member is then kept and must
be updated explicitly when a newer release is needed.

Pinning only hyperloom does not pin its members. Record the actual versions
(and, for R-universe or GitHub installations, revisions) for a reproducible
analysis, and use a project dependency lockfile when recreating that
environment.

`cuvis.r` can compile in stub mode without the Cubert CUVIS SDK, allowing the
suite to install. SDK-backed operations then remain unavailable. Install and
configure the SDK and reinstall `cuvis.r` as described in its documentation
before using those operations. Source installs of compiled dependencies need a
compiler and platform-specific system libraries. Optional backends remain under
the control of the member packages.

## After installation

Use the member packages directly, for example:

```r
cube <- hyperspectR::hs_example_cube()
hyperspectR::hs_plot_rgb(cube)
```

There is no need to run `library(hyperloom)`. The metapackage provides no
analysis functions, does not attach the member packages, and does not start
instruments or install software when loaded.

Record the installed suite without loading its analysis or instrument code:

```r
members <- c("hyperspectR", "hyperspectaculR", "cuvis.r", "tivis.r", "hypervideoR")
versions <- lapply(members, function(package) {
  utils::packageDescription(package, fields = c("Version", "RemoteSha"))
})
names(versions) <- members
versions
```

`RemoteSha` is recorded by R-universe builds and by GitHub installs made with
`remotes` or `pak`; installing a local source tree with `R CMD INSTALL` or
`remotes::install_local()` leaves it `NA`.
The suite can be submitted to CRAN once all five members are available there.

## Licence

`hyperloom` is licensed under the [MIT licence](https://github.com/CTTIR/hyperloom/blob/main/LICENSE.md). Member packages
and external components retain their own licences.

## Branding

Editable R sources and regeneration instructions are in
[tools/branding](https://github.com/CTTIR/hyperloom/tree/main/tools/branding).

## Verify installed interfaces

The suite remains installation-only. Load the optional runtime check explicitly
in a separate environment. A linked backend still requires validation against
an actual source. The check never opens a device or grants scientific clearance.

```r
checks <- new.env()
sys.source(system.file("contracts/hsi/v1/qualify.R", package = "hyperloom",
                       mustWork = TRUE), checks)
checks$hyperloom_capabilities()[c("feature", "version", "linked", "reason")]
```

The versioned contract and asymmetric conformance fixture are installed under
`contracts/hsi/v1`. Frame keys retain the original one-based slot. Grid
transforms operate on zero-based pixel centres. Unknown quality remains explicit.
