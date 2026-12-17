# Order also defines the startup summary and the installation receipt.
.members <- c(
  "cuvis.r", "tivis.r", "hyperspectR", "hypervideoR", "hyperspectaculR",
  "hyperannotatR", "segmantR", "hypermodR", "qupflowR"
)

hyperloom_packages <- function() .members

hyperloom_status <- function() {
  rows <- lapply(.members, function(pkg) {
    path <- find.package(pkg, quiet = TRUE)
    loaded <- pkg %in% loadedNamespaces()
    active <- if (loaded) getNamespaceInfo(asNamespace(pkg), "path") else path
    info <- if (length(active)) {
      utils::packageDescription(pkg, lib.loc = dirname(active))
    }
    data.frame(
      package = pkg,
      version = if (loaded) as.character(getNamespaceVersion(pkg)) else if (length(active)) {
        info[["Version"]]
      } else NA_character_,
      revision = if (is.null(info[["RemoteSha"]])) NA_character_ else info[["RemoteSha"]],
      loaded = loaded, attached = paste0("package:", pkg) %in% search(),
      shadowed = loaded && (!length(path) ||
        !identical(normalizePath(path), normalizePath(active))),
      stringsAsFactors = FALSE
    )
  })
  do.call(rbind, rows)
}

hyperloom_conflicts <- function() {
  where <- search()
  member <- where %in% paste0("package:", .members)
  empty <- data.frame(name = character(), first = character(), masked = character())
  if (!any(member)) return(empty)
  symbols <- lapply(seq_along(where), function(i) ls(pos = i))
  exports <- unique(unlist(symbols[member], use.names = FALSE))
  shared <- lapply(symbols, intersect, y = exports)
  bindings <- unlist(shared, use.names = FALSE)
  loc <- rep(where, lengths(shared))
  later <- duplicated(bindings)
  if (!any(later)) return(empty)
  data.frame(name = bindings[later], first = loc[match(bindings[later], bindings)],
             masked = loc[later], stringsAsFactors = FALSE)
}

.onAttach <- function(libname, pkgname) {
  # Check the whole set before changing the search path.
  ready <- vapply(.members, requireNamespace, logical(1), quietly = TRUE)
  if (!all(ready)) {
    cli::cli_abort(
      c("Unable to load {.pkg {.members[!ready]}}.",
        "i" = "Check the installed versions and system dependencies."),
      class = "hyperloom_load_error"
    )
  }
  for (pkg in .members) {
    if (!paste0("package:", pkg) %in% search()) {
      suppressPackageStartupMessages(
        base::library(pkg, character.only = TRUE, quietly = TRUE, warn.conflicts = FALSE)
      )
    }
  }
  if (isTRUE(getOption("hyperloom.quiet", FALSE))) return(invisible(NULL))
  status <- hyperloom_status()
  label <- paste(status$package, status$version)
  packageStartupMessage(
    "CTTIR hyperspectral imaging suite\n",
    paste(vapply(split(label, ceiling(seq_along(label) / 3)), paste,
                 character(1), collapse = "   "), collapse = "\n")
  )
  if (!cuvis.r::cuvis_available()) {
    packageStartupMessage("cuvis.r has no linked SDK. Cubert file access is unavailable.")
  }
  conflicts <- hyperloom_conflicts()
  if (nrow(conflicts)) {
    packageStartupMessage(
      paste(conflicts$first, "masks", conflicts$masked, "for", conflicts$name,
            collapse = "\n"), "\nUse package::function to choose an implementation."
    )
  }
  invisible(NULL)
}
