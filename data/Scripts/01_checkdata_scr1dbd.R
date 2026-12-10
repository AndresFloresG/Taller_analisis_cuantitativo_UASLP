dirpath <- file.path(
  "data", # Nombre de la carpeta
  "_Bases" # Nombre de la subcarpeta
)

basedatos <- file.path(dirpath, "datos.xlsx")
if (!file.exists(basedatos)) {
  basedatos <- file.path(dirpath, "datos_survey.xlsx")
}

if (!file.exists(basedatos)) {
  if (!interactive()) {
    stop("No se encontró datos.xlsx ni datos_survey.xlsx en data/_Bases.", call. = FALSE)
  }
  message("Seleccione su base de datos")
  basedatos <- file.choose()
}

db <- readxl::read_excel(basedatos)
rm(dirpath, basedatos)
