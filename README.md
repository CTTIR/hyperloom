# hyperloom <picture class="cttir-readme-logo"><source class="cttir-logo-dark-source" media="(prefers-color-scheme: dark)" srcset="man/figures/logo-with-name-dark.png" /><img src="man/figures/logo-with-name.png" align="right" alt="hyperloom logo" width="120" height="139" /></picture>


Zenodo DOI reserved for the release: `10.5281/zenodo.24426398` (not yet published).


[CTTIR](https://cttir.github.io/website/) · [Hyperspectral imaging](https://cttir.github.io/website/projects/hsi-tissue-characterization/) · [hypervideoR](https://github.com/CTTIR/hypervideoR)

**CTTIR Hyperspectral Imaging Suite**

One installation brings together the nine packages used to move from
a TIVITA scan or a Cubert recording to a reviewed, traceable analysis.
`library(hyperloom)` attaches all nine and prints their versions and any
name conflicts. You can also use each member independently.

## Install

The full suite needs **R 4.5 or later** because qupflowR requires it.
For the latest development sources use a fresh project library and a
working compiler for source dependencies.

```r
# Once per project, with pak installed
pak::pkg_install("CTTIR/hyperloom")
```

For the version indexed by [CTTIR R-universe](https://cttir.r-universe.dev/hyperloom),
use the repository installer. Check for version 0.4.0 or later before
using the attachment helpers. The index can lag behind GitHub.

```r
install.packages("hyperloom", repos = c(
  "https://cttir.r-universe.dev", "https://cloud.r-project.org"
))
```

The synthetic examples work without vendor software. Cubert file access
requires [a linked cuvis.r build](https://github.com/CTTIR/cuvis.r#installation).
A stub installation leaves those operations unavailable. Camera, Java,
model and GPU runtimes are never installed or started during attachment.

## Quickstart

```r
library(hyperloom)
hyperloom_status()
hyperloom_conflicts()
hyperloom_preflight(c("temporal", "display", "stability"))

reader <- hv_open(hv_example(gap = TRUE))
block <- tryCatch(hv_read_block(reader, slots = 8:10, bands = 7),
                  finally = hv_close(reader))
hv_quality_report(block)[c("slot", "state", "included", "excluded", "unknown")]
```

Slot 9 is missing. Its neighbours retain their original identities.
Use `package::function` to resolve a name collision. To inspect versions
without attaching members, use `hyperloom::hyperloom_status()`. Save
the output and your project lockfile with the analysis. Local source
installs can have a missing revision. Pinning hyperloom alone does not
freeze the member builds.

Check `hyperloom_preflight()` when moving a project between machines.
It identifies missing interfaces even when version numbers agree.
Use `hyperloom_preflight(extended = TRUE)` to include SDK identity,
band coverage, spectral response validation, temporal continuity, label
counts and grouped prediction sets.
An available reader still needs a test on the recording. Keep camera
flags, support masks and calibration records with the analysis.

## Choose a workflow

| Worked guide | Start here to |
|:--|:--|
| [cuvis.r](https://github.com/CTTIR/cuvis.r/blob/main/vignettes/cuvis-r-calibration.Rmd) | Inspect Cubert slots, stored channels and original references |
| [tivis.r](https://github.com/CTTIR/tivis.r/blob/main/vignettes/tivis.Rmd) | Verify a scan's orientation, band evidence and log |
| [hyperspectR](https://github.com/CTTIR/hyperspectR/blob/main/vignettes/hyperspectR.Rmd) | Process cubes and check spectral support |
| [hypervideoR](https://github.com/CTTIR/hypervideoR/blob/main/guides/hypervideoR.md) | Compare a signal across time and measure gaps |
| [hyperspectaculR](https://github.com/CTTIR/hyperspectaculR/blob/main/vignettes/hyperspectaculR.Rmd) | Render a frame with fixed limits |
| [hyperannotatR](https://github.com/CTTIR/hyperannotatR/blob/main/vignettes/partner-interop.Rmd) | Review regions and record changes |
| [segmantR](https://github.com/CTTIR/segmantR/blob/main/vignettes/protocols-and-interop.Rmd) | Segment supported pixels and propose regions |
| [hypermodR](https://github.com/CTTIR/hypermodR/blob/main/vignettes/cubert-video.Rmd) | Keep acquisition identities through model preparation |
| [qupflowR](https://github.com/CTTIR/qupflowR/blob/main/vignettes/qupflowR.Rmd) | Check registered mask exchange with QuPath |

Run the [suite vignette](https://cttir.github.io/hyperloom/articles/hyperloom.html) for a worked handoff,
or follow the [CTTIR walkthrough](https://cttir.github.io/website/projects/hsi-tissue-characterization/)
through a simulated experiment.

## Check the runtime

```r
hyperloom::hyperloom_capabilities()[c("feature", "version", "linked", "reason")]
```

A linked interface still needs a successful read. Preserve unknown quality,
nominal wavelengths and instrument warnings. Quantitative comparisons
require independent calibration and matched support. The installed
`contracts/hsi/v1` fixture describes the shared axis order, frame keys and
zero-based pixel centres.

## Licence

`hyperloom` is licensed under the [MIT licence](https://github.com/CTTIR/hyperloom/blob/main/LICENSE.md). Member packages
and external components retain their own licences.

## Branding

Editable R sources and regeneration instructions are in
[tools/branding](https://github.com/CTTIR/hyperloom/tree/main/tools/branding).
