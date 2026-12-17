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
