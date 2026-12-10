local({
  repos <- getOption("repos")
  if (is.na(repos["CRAN"]) || repos["CRAN"] == "@CRAN@") {
    repos["CRAN"] <- "https://cloud.r-project.org"
  }

  for (paquete in c("pacman", "pak")) {
    if (!nzchar(system.file(package = paquete))) {
      utils::install.packages(paquete, repos = repos)
    }
    if (!requireNamespace(paquete, quietly = TRUE)) {
      stop("No se pudo cargar ", paquete, ". Revise los mensajes de instalación.", call. = FALSE)
    }
  }

  if (!nzchar(system.file(package = "QuartoHelpers"))) {
    opciones <- options(repos = repos)
    on.exit(options(opciones))
    pak::pkg_install("AndresFloresG/QuartoHelpers", upgrade = FALSE, ask = FALSE)
  }
  if (!requireNamespace("QuartoHelpers", quietly = TRUE)) {
    stop("No se pudo cargar QuartoHelpers. Revise la instalación desde GitHub.", call. = FALSE)
  }
  if (!"include_profile_qmd_auto" %in% getNamespaceExports("QuartoHelpers")) {
    stop("La versión instalada de QuartoHelpers no incluye include_profile_qmd_auto.", call. = FALSE)
  }
})
