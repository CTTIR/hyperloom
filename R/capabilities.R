# Resolve function objects lazily so an inventory can run without loading
# analysis code. Finding a name alone does not establish a callable interface.
.interface <- function(feature) {
  switch(feature,
    scan = list(tivis.r::tivis_read_window, tivis.r::tivis_profile),
    stored = list(cuvis.r::cuvis_slot_index, cuvis.r::cuvis_read_slot),
    static = list(hyperspectR::hs_support, hyperspectR::hs_physical),
    render = list(hyperspectaculR::hsa_display_spec,
                  hyperspectaculR::hsa_render_frame),
    recorded = list(hypervideoR::hv_validate, hypervideoR::hv_read_block,
                    hypervideoR::hv_open),
    annotation = list(hyperannotatR::at_import_proposals,
                      hyperannotatR::at_review_export),
    segmentation = list(segmantR::sg_instance_proposals,
                        segmantR::sg_from_hsi_block),
    model = list(hypermodR::hm_from_hv_block),
    handoff = list(qupflowR::qp_hsi_mask, qupflowR::qp_hsi_validate),
    list()
  )
}

.fingerprint <- function(path) {
  files <- list.files(path, recursive = TRUE, full.names = TRUE)
  pattern <- "/(DESCRIPTION|NAMESPACE|R/[^/]+[.]rd[bx]|libs/.*[.](so|dll|dylib))$"
  paste(unname(tools::md5sum(sort(files[grepl(pattern, files)]))), collapse = "-")
}

hyperloom_capabilities <- function() {
  providers <- c(
    scan = "tivis.r", stored = "cuvis.r", static = "hyperspectR",
    render = "hyperspectaculR", recorded = "hypervideoR",
    annotation = "hyperannotatR", segmentation = "segmantR",
    model = "hypermodR", transport = "hypermodR", live = "cuvis.r",
    handoff = "qupflowR"
  )
  rows <- lapply(names(providers), function(feature) {
    pkg <- providers[[feature]]
    path <- find.package(pkg, quiet = TRUE)
    installed <- length(path) == 1L
    ready <- installed && requireNamespace(pkg, quietly = TRUE)
    version <- fingerprint <- NA_character_
    if (installed) {
      version <- as.character(utils::packageVersion(pkg))
      fingerprint <- .fingerprint(path)
    }
    active <- ready && identical(normalizePath(path),
      normalizePath(getNamespaceInfo(asNamespace(pkg), "path")))
    api <- if (active) tryCatch(.interface(feature), error = function(e) NULL)
    linked <- length(api) > 0L && all(vapply(api, is.function, logical(1)))
    if (linked && feature == "stored") linked <- isTRUE(cuvis.r::cuvis_available())
    reason <- if (!installed) {
      "not_installed"
    } else if (!ready) {
      "load_failed"
    } else if (!active) {
      "shadowed_version"
    } else if (feature %in% c("transport", "live")) {
      "requires_independent_evidence"
    } else if (!linked) {
      "incompatible_or_stub"
    } else {
      "input_check_required"
    }
    data.frame(
      feature = feature, package = pkg, version = version,
      installed = installed, linked = linked, readable = if (linked) NA else FALSE,
      qualified = FALSE, reason = reason, fingerprint = fingerprint,
      stringsAsFactors = FALSE
    )
  })
  do.call(rbind, rows)
}
