local({
  if (!requireNamespace("pacman", quietly = TRUE)) {
    stop("Ejecute primero data/Scripts/00_setup.R.", call. = FALSE)
  }
  analisis <- c(
    "readxl", "googlesheets4", "tidyverse", "ggplot2", "dplyr", "tidyr",
    "magrittr", "stringi", "table1", "nortest", "lattice", "car", "olsrr",
    "psych", "GPArotation"
  )
  renderizado <- c("knitr", "rmarkdown", "officer")
  paquetes <- c(analisis, "flextable", renderizado)

  repos <- getOption("repos")
  if (is.na(repos["CRAN"]) || repos["CRAN"] == "@CRAN@") {
    repos["CRAN"] <- "https://cloud.r-project.org"
  }
  opciones <- options(repos = repos)
  on.exit(options(opciones))

  faltantes <- paquetes[!pacman::p_isinstalled(paquetes)]
  if (length(faltantes)) {
    utils::install.packages(faltantes)
  }
  if (nzchar(system.file(package = "dplyr")) && utils::packageVersion("dplyr") < "1.2.0") {
    utils::install.packages("dplyr") # replace_values() requiere dplyr >= 1.2.0
  }

  no_disponibles <- paquetes[!vapply(paquetes, requireNamespace, logical(1), quietly = TRUE)]
  if (length(no_disponibles)) {
    stop("No se pudieron cargar estos paquetes: ", paste(no_disponibles, collapse = ", "),
         ". Revise los mensajes de instalación.", call. = FALSE)
  }
  if (package_version(getNamespaceVersion("dplyr")) < "1.2.0") {
    stop("Se requiere dplyr >= 1.2.0. Reinicie R si tenía cargada una versión anterior.", call. = FALSE)
  }
})
