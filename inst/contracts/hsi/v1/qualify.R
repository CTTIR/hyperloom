# Load explicitly in a separate environment. Never initialize camera hardware.
hyperloom_capabilities <- function() {
  features <- c("scan","stored","static","render","recorded","annotation","segmentation",
                "model","transport","live")
  packages <- c("tivis.r","cuvis.r","hyperspectR","hyperspectaculR","hypervideoR",
                "hyperannotatR","segmantR","hypermodR","hypermodR","cuvis.r")
  api <- list(c("tivis_read_window","tivis_profile"),c("cuvis_slot_index","cuvis_read_slot"),
              c("hs_support","hs_physical"),c("hsa_display_spec","hsa_render_frame"),
              c("hv_validate","hv_read_block","hv_open"),c("at_import_proposals","at_review_export"),
              c("sg_instance_proposals","sg_from_hsi_block"),"hm_from_hv_block",
              character(),character())
  rows <- lapply(seq_along(features),function(i) {
    p <- packages[i]
    path <- find.package(p,quiet=TRUE)
    installed <- length(path)==1L
    ready <- installed && requireNamespace(p,quietly=TRUE)
    ver <- fingerprint <- NA_character_
    if(installed) {
      ver <- as.character(utils::packageVersion(p))
      files <- list.files(path,recursive=TRUE,full.names=TRUE)
      files <- files[grepl("/(DESCRIPTION|NAMESPACE|R/[^/]+[.]rd[bx]|libs/.*[.](so|dll|dylib))$",files)]
      fingerprint <- paste(unname(tools::md5sum(sort(files))),collapse="-")
    }
    active <- ready && identical(normalizePath(path),
      normalizePath(getNamespaceInfo(asNamespace(p),"path")))
    linked <- active && length(api[[i]])>0L && all(api[[i]] %in% getNamespaceExports(p))
    if (linked && p=="cuvis.r") linked <- isTRUE(getExportedValue(p,"cuvis_available")())
    reason <- if(!installed) "not_installed" else if(!ready) "load_failed" else
      if(!active) "shadowed_version" else if(i>=9L) "requires_independent_evidence" else
      if(!linked) "incompatible_or_stub" else "input_check_required"
    data.frame(feature=features[i],package=p,version=ver,installed=installed,linked=linked,
               readable=if(linked) NA else FALSE,qualified=FALSE,reason=reason,
               fingerprint=fingerprint,stringsAsFactors=FALSE)
  })
  do.call(rbind,rows)
}
