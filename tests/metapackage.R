check <- function(...) {
  if (!all(...)) cli::cli_abort("Suite check failed.", class = "hyperloom_test_error")
}

# Namespace inspection must not attach members or start a reader.
members <- c("cuvis.r", "tivis.r", "hyperspectR", "hypervideoR", "hyperspectaculR",
             "hyperannotatR", "segmantR", "hypermodR", "qupflowR")
declared <- utils::packageDescription("hyperloom", fields = "Imports")
declared <- trimws(strsplit(declared, ",", fixed = TRUE)[[1L]])
declared <- sub("[[:space:]]*\\(.*$", "", declared)
before <- search()
check(identical(hyperloom::hyperloom_packages(), members),
          setequal(declared, c(members, "cli")), !anyDuplicated(declared),
          identical(search(), before), !anyNA(hyperloom::hyperloom_status()$version),
          !nrow(hyperloom::hyperloom_conflicts()))
# A user may already be working with an individual member.
suppressPackageStartupMessages(library(hypervideoR))
initial <- search()
captured <- capture.output(suppressPackageStartupMessages(library(hyperloom)),
                           type = "message")
check(!length(captured), all(hyperloom_status()$attached),
          all(hyperloom_status()$loaded), !any(hyperloom_status()$shadowed),
          all(initial %in% search()), !anyDuplicated(search()),
          identical(hv_example, hypervideoR::hv_example),
          identical(qp_hsi_validate, qupflowR::qp_hsi_validate))
if (cuvis.r::cuvis_available()) check(!cuvis.r::cuvis_is_initialized())
# The inspector must not force promises or active bindings in the caller.
local({
  env <- new.env()
  makeActiveBinding("hv_example", function() cli::cli_abort("Forced.", class = "test_forced"), env)
  attach(env, name = "test-mask", warn.conflicts = FALSE)
  on.exit(detach("test-mask"))
  clashes <- hyperloom_conflicts()
  check(any(clashes$name == "hv_example" & clashes$first == "test-mask" &
                  clashes$masked == "package:hypervideoR"))
})
detach("package:hyperloom")
options(hyperloom.quiet = TRUE)
quiet <- capture.output(library(hyperloom), type = "message")
check(!length(quiet), !anyDuplicated(search()), all(hyperloom_status()$attached))
