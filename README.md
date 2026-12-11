# Material complementario del Taller de análisis de datos con R aplicado a la investigación

Este repositorio reúne el material del taller de la Universidad Autónoma de San Luis Potosí (UASLP). Los seis capítulos acompañan dos sesiones de dos horas orientadas a la investigación educativa y al análisis de instrumentos. En la primera sesión se crea un script en RStudio. En la segunda se practica la importación y limpieza de datos, se elaboran tablas generales y estratificadas con `table1()` y un gráfico de barras con `ggplot2`, y se estima la consistencia interna de EMO y Pre_STAT. La comparación de medias es una demostración del instructor. Los procedimientos adicionales de cada capítulo quedan para consulta posterior.

Consulta el [temario vigente](Contenido/Contenidos.qmd).

## Consultar el material y ejecutar los ejemplos

Los archivos `.qmd` se pueden consultar en el [repositorio de GitHub](https://github.com/AndresFloresG/Taller_analisis_cuantitativo_UASLP). Si ya tienes una copia del sitio HTML o del manual Word, puedes abrirla en un navegador o en Word, respectivamente.

Para ejecutar el código, descarga o clona el repositorio completo y abre `Taller_analisis_cuantitativo_UASLP.Rproj` en RStudio. En Posit Cloud, importa el repositorio como proyecto. Ejecuta los ejemplos desde la raíz del proyecto, donde se encuentran la carpeta `data` y el archivo `.Rproj`.

Requisitos para ejecutar el código:

- R 4.2 o posterior y RStudio, o un proyecto de R en Posit Cloud.
- Conexión a CRAN y GitHub para la instalación inicial de paquetes.
- Git si eliges clonar el repositorio.

En una sesión nueva de R, ejecuta:

```r
source("data/Scripts/00_setup.R")
source("data/Scripts/05_scr_setup.R")
```

El primer script prepara `pacman`, `pak` y `QuartoHelpers`. El segundo instala los paquetes faltantes de los ejemplos y del renderizado. La función de limpieza `replace_values()` requiere `dplyr` 1.2.0 o posterior.

El capítulo **Bases de datos** importa el CSV y el Excel incluidos. Si cuentas con acceso a la hoja de Google Sheets, puedes autenticarte en R con `googlesheets4::gs4_auth()` y ejecutar la importación indicada en el capítulo. Los archivos que generan los capítulos se guardan en `data/_raw_RData/`:

- `Objetos.RData` contiene el Excel original, el diccionario CSV y, si se pudo importar, la hoja «Datos etiquetados». El capítulo de limpieza usa el Excel.
- `base_corregida.rds` contiene las correcciones realizadas sobre una copia del Excel.
- `base.rds` se genera con la hoja «Datos». Se usa en estadística descriptiva, confiabilidad y algunos ejemplos complementarios de pruebas estadísticas. La demostración principal de comparación entre grupos utiliza puntuaciones ficticias. Las pruebas pareadas complementarias utilizan el conjunto `sleep` de R.

## Generar el sitio y el manual

Para mantener el material y generar las salidas necesitas Quarto CLI, disponible también en versiones de RStudio que lo incluyen. Comprueba su disponibilidad con `quarto --version`. Después de preparar los paquetes, ejecuta estos comandos desde una terminal en la raíz del proyecto:

```sh
quarto render --profile sitio
quarto render --profile libro
```

| Perfil | Salida |
| --- | --- |
| `sitio` (predeterminado) | `_Material_sitio/index.html` |
| `libro` | `_Material_libro/Manual.docx`, con los estilos de `estilos/reference.docx` |

Renderizar el proyecto completo ejecuta los capítulos en orden y regenera sus archivos intermedios. Para renderizar un capítulo por separado, genera primero los archivos que necesita.

Quarto intenta acceder a Google Sheets sin abrir un navegador para iniciar sesión. Para una hoja privada, inicia sesión primero con `gs4_auth(email = "...", cache = TRUE)` en una sesión interactiva y configura la variable `correogmail` con esa misma cuenta, en el entorno o en un archivo local `.env`. La cuenta necesita acceso a las dos pestañas. Mantén ese archivo y cualquier credencial fuera de Git.

Si falla la importación remota, el Excel local sigue disponible para el capítulo de limpieza. El renderizado completo requiere acceso a Google Sheets o una copia de `base.rds` generada previamente desde la hoja «Datos».
