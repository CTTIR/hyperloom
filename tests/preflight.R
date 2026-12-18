check <- function(...) {
  if (!all(...)) cli::cli_abort("Suite check failed.", class = "hyperloom_test_error")
}

before <- search()
report <- hyperloom::hyperloom_preflight()
check(identical(before, search()), nrow(report) == 9L,
      identical(report$package, hyperloom::hyperloom_packages()),
      all(nzchar(report$interface)), !any(report$qualified),
      all(report$available == (report$reason == "input_check_required")),
      !any(nzchar(report$missing) & report$available))
steps <- c("assessment", "temporal", "layers")
part <- hyperloom::hyperloom_preflight(steps)
check(identical(part$step, steps), !any(part$qualified))
for (bad in list("temp", c("layers", "layers"), NA_character_, 1L,
                 character(), matrix("response"))) {
  result <- tryCatch(hyperloom::hyperloom_preflight(bad), error = identity)
  check(inherits(result, "hyperloom_step_error"))
}

extended <- hyperloom::hyperloom_preflight(extended = TRUE)
check(identical(extended$step, report$step), !any(extended$qualified),
      all(!extended$available | report$available))
symbols <- c("cuvis_require_sdk", "tivis_band_coverage", "hs_response_audit",
             "hv_time_runs", "at_compare_mask_counts", "hm_transfer_report")
for (symbol in symbols) {
  check(sum(grepl(symbol, extended$interface, fixed = TRUE)) == 1L)
}
for (bad in list(NA, 1, TRUE & c(TRUE, FALSE), "yes", matrix(TRUE))) {
  result <- tryCatch(hyperloom::hyperloom_preflight(extended = bad), error = identity)
  check(inherits(result, "hyperloom_step_error"))
}
