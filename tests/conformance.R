check <- function(...) {
  if (!all(...)) cli::cli_abort("Suite check failed.", class = "hyperloom_test_error")
}

# Keep activation separate from the metapackage loading test.
script <- system.file("contracts/hsi/v1/qualify.R",package="hyperloom",mustWork=TRUE)
e <- new.env()
sys.source(script,e)
m <- e$hyperloom_capabilities()
check(identical(m, hyperloom::hyperloom_capabilities()), nrow(m)==11L,!anyDuplicated(m$feature), !any(m$qualified),
          all(m$installed), setequal(m$package, hyperloom::hyperloom_packages()), !any(m$linked[9:10]))
if (m$linked[5]) {
  x <- hypervideoR::hv_source(array(1:420,c(3,5,7,4)),ticks=c(0,71,143,214))
  h <- hypervideoR::hv_open(x)
  b <- hypervideoR::hv_read_block(h,c(4,2),2,4,7)
  hypervideoR::hv_close(h)
  check(all(b$frames$slot==c(4,2)),all(b$values==c(416,206)),all(is.na(b$valid)))
}
