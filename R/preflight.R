.interfaces <- list(
  acquisition = list("cuvis.r", cuvis_slot_reader = c("session", "mode")),
  reference = list("tivis.r", tivis_calibration_audit = c("path", "reference")),
  response = list("hyperspectR",
    hs_response_plan = c("native_nm", "target_nm", "weights"),
    hs_response_apply = c("result", "plan", "result_digest", "plan_digest")),
  temporal = list("hypervideoR", hv_track_series = c("block", "track", "weights"),
    hv_response_map = c("block", "baseline", "max_gap"),
    hv_validate_response = c("map", "expected")),
  display = list("hyperspectaculR", hsa_response_view = c("map", "metric", "spec")),
  layers = list("hyperannotatR", at_resolve_masks = c("layers", "grid", "policy")),
  stability = list("segmantR", sg_temporal_consistency = c("block", "masks")),
  assessment = list("hypermodR", hm_external_split = c("external", "aliases")),
  registration = list("qupflowR", qp_hsi_centres = c("points", "record", "expected"))
)

.extended_interfaces <- list(
  acquisition = list(cuvis_require_sdk = c("version", "sha256")),
  reference = list(tivis_band_coverage = c("window", "mask", "expected_qc")),
  response = list(
    hs_response_weights = c("response_nm", "native", "target"),
    hs_response_protocol = c("first", "second", "standards", "margins"),
    hs_response_audit = c("protocol", "registration", "spectra", "reference_std")),
  temporal = list(hv_time_runs = c("x", "max_gap", "min_frames", "flags"),
                  hv_track = c("block", "max_gap")),
  layers = list(at_compare_mask_counts = c("layers", "grid", "reference", "policy")),
  assessment = list(hm_transfer_fit = c("data", "task", "calibration", "aliases"),
                    hm_transfer_report = c("predictions", "reference"))
)

hyperloom_preflight <- function(steps = NULL, extended = FALSE) {
  if (!identical(extended, TRUE) && !identical(extended, FALSE)) {
    cli::cli_abort("Use TRUE or FALSE for extended.", class = "hyperloom_step_error")
  }
  if (is.null(steps)) steps <- names(.interfaces)
  if (!is.character(steps) || !is.null(dim(steps)) || !length(steps) ||
      anyNA(steps) || anyDuplicated(steps) || !all(steps %in% names(.interfaces))) {
    cli::cli_abort("Supply distinct, exact workflow steps.",
                   class = "hyperloom_step_error")
  }
  rows <- lapply(unname(steps), function(step) {
    requirements <- .interfaces[[step]]
    pkg <- requirements[[1L]]
    api <- requirements[-1L]
    if (extended) api <- c(api, .extended_interfaces[[step]])
    installed <- find.package(pkg, quiet = TRUE)
    ready <- length(installed) == 1L && requireNamespace(pkg, quietly = TRUE)
    active <- ready && identical(normalizePath(installed),
      normalizePath(getNamespaceInfo(asNamespace(pkg), "path")))
    version <- if (ready) as.character(getNamespaceVersion(pkg)) else NA_character_
    has <- function(symbol) {
      if (!active || !(symbol %in% getNamespaceExports(pkg))) return(FALSE)
      fn <- tryCatch(getExportedValue(pkg, symbol), error = function(e) NULL)
      is.function(fn) && all(api[[symbol]] %in% names(formals(fn)))
    }
    missing <- names(api)[!vapply(names(api), has, logical(1))]
    reason <- if (!ready) {
      "package_unavailable"
    } else if (!active) {
      "shadowed_version"
    } else if (length(missing)) {
      "incompatible_interface"
    } else if (step == "acquisition" && !isTRUE(cuvis.r::cuvis_available())) {
      "sdk_unlinked"
    } else {
      "input_check_required"
    }
    data.frame(step = step, package = pkg, version = version,
      interface = paste(names(api), collapse = ", "),
      missing = paste(missing, collapse = ", "),
      available = reason == "input_check_required", reason = reason,
      qualified = FALSE, stringsAsFactors = FALSE)
  })
  do.call(rbind, rows)
}
