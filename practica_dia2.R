# Taller de análisis de datos con R

# Día 2. Medición, análisis e interpretación de datos en investigación educativa

# Selecciona cada bloque y pulsa Run.

# Mira Console, Environment y Plots. Las instrucciones con # son comentarios.

# 01. Preparación del entorno

# Ejecuta antes de la sesión. La instalación inicial necesita internet.

source(file.path("data", "Scripts", "00_setup.R"))

source(file.path("data", "Scripts", "05_scr_setup.R"))

library(dplyr)
library(table1)
library(ggplot2)

# Cambiar a TRUE para cargar

demostracion <- FALSE
ruta_base <- file.path("data", "_raw_RData", "base.rds")
print(file.exists(ruta_base))  # Si aparece FALSE, el bloque 02 intentará importarla.

# 02. Importación de datos


dict <- read.csv("data/_Bases/Dic_survey.csv")
data <- readxl::read_excel("data/_Bases/datos_survey.xlsx")

print(head(dict))
print(dim(data))
str(data)


# Si ya tienes la copia analítica verificada, puedes continuar sin conexión.

link_datos <- "https://docs.google.com/spreadsheets/d/1imkfNkdH_QkOtJ_pz6TwGeL0ybiwi9IkwZlVF6Gb-gs/edit?usp=sharing"
datos_sheets <- NULL
if (demostracion || !file.exists(ruta_base)) {
  datos_sheets <- tryCatch({
    googlesheets4::gs4_deauth()
    list(db = googlesheets4::read_sheet(link_datos, sheet = "Datos"),
         dbet = googlesheets4::read_sheet(link_datos, sheet = "Datos etiquetados"))
  }, error = function(e) {
    message("No se pudo leer Google Sheets: ", conditionMessage(e))
    NULL
  })
}
if (!is.null(datos_sheets)) {
  dir.create(dirname(ruta_base), recursive = TRUE, showWarnings = FALSE)
  saveRDS(datos_sheets$db, ruta_base)
} else if (!file.exists(ruta_base)) {
  stop("Falta la serie de Google Sheets. Reintenta con conexión o solicita al instructor la copia autorizada de base.rds.")
} else if (unname(tools::md5sum(ruta_base)) != "2d2587be1bdc82d5668ce5d8df1c779f") {
  stop("La copia local difiere de la verificada para esta sesión. Activa demostracion y repite el bloque con conexión, o solicita la copia verificada.")
}

# Excel para la limpieza; la serie de Sheets se abrirá en el bloque 04.

# 03. Limpieza y recodificación

db <- data
frecuencias_id <- table(db$ID)
repetidos <- frecuencias_id[frecuencias_id > 1]
print(repetidos)
print(db[db$ID %in% names(repetidos), c("ID", "Age")])
print(sum(is.na(db$Age)))
print(table(db$Gender, useNA = "ifany"))

db0 <- db
db0$Gender <- replace_values(db0$Gender, c("F", "female") ~ "Female")
print(table(db0$Gender, useNA = "ifany"))
# Compara con la tabla anterior: 35 Female + 6 F + 12 female = 53 Female.

# ¿cuántos faltantes conserva Gender? ¿Cuántos ID aparecen dos veces?


# 04. Estadística descriptiva con table1

db <- readRDS(ruta_base)

print(dim(db))  # Serie analítica: 100 filas y 66 columnas.

db_desc <- db
db_desc$Gender <- factor(db_desc$Gender)
db_desc$School <- factor(db_desc$School)
db_desc$SES <- factor(db_desc$SES, levels = c("Low", "Medium", "High"), ordered = TRUE)
db_desc$EMO1_respuesta <- factor(db_desc$EMO1, ordered = TRUE)
db_desc$Pre_STAT1_respuesta <- factor(db_desc$Pre_STAT1, ordered = TRUE)
label(db_desc$Age) <- "Edad en años"
label(db_desc$Gender) <- "Género"
label(db_desc$School) <- "Tipo de escuela"
label(db_desc$SES) <- "Estatus socioeconómico"

tabla_general <- table1(~ Age + Gender + School + SES, data = db_desc)
print(tabla_general)
tabla_escuela <- table1(~ Age + Gender + SES | School, data = db_desc)
print(tabla_escuela)

# Busca edad media 18.9 años (DE 2.02). Hay 50 participantes en cada escuela.

# 05. Gráficos con ggplot2
grafico <- ggplot(db_desc, aes(x = EMO1_respuesta)) +
  geom_bar() +
  labs(x = "Respuesta a EMO1 (código)", y = "Frecuencia")
print(grafico)
print(table(db_desc$EMO1_respuesta))  # Códigos 1 a 4: 25, 20, 31, 24.

# Tu turno: copia las líneas del gráfico. Cambia EMO1_respuesta por

# Pre_STAT1_respuesta y escribe "Respuesta a Pre_STAT1 (código)" en el eje x.

# Ejecuta tu versión. Pre_STAT1 pregunta si al estudiante le gusta la estadística.

print(table(db_desc$Pre_STAT1_respuesta))  # 1 a 5: 17, 17, 13, 25, 28.

# indica el código más frecuente.

# 06. Inferencia

if (demostracion) {
  source(file.path("data", "Scripts", "minibivar.R"))
  # Pertenencia escolar: puntuaciones ficticias previamente asignadas.
  db_demo <- data.frame(
    School = factor(rep(c("Pública", "Privada"), each = 10),
                    levels = c("Pública", "Privada")),
    puntuacion = c(52, 58, 61, 63, 66, 68, 70, 73, 76, 83,
                   49, 52, 55, 57, 59, 61, 62, 65, 68, 72)
  )
  print(table1(~ puntuacion | School, data = db_demo))
  grupos <- split(db_demo$puntuacion, db_demo$School)
  print(shapiro.test(grupos[["Pública"]]))
  print(shapiro.test(grupos[["Privada"]]))
  op <- par(mfrow = c(1, 2))
  for (escuela in names(grupos)) {
    qqnorm(grupos[[escuela]], main = escuela)
    qqline(grupos[[escuela]])
  }
  par(op)
  # Contraste con el procedimiento agrupado del manual: usa la serie real
  # y revisa columnas completas, sin separar por escuela.
  print(auto_shapiro_raw(db[c("Age", "Height")]))
  resultado <- t.test(puntuacion ~ School, data = db_demo)
  print(resultado)

  # Pública menos Privada: 7 puntos; IC 95 % de -0.70 a 14.70; p = 0.072.
  # ¿Qué experiencias de integración escolar explorarías en entrevistas
  # para comprender una diferencia así si apareciera en una investigación?
}

# 07. Alfa de Cronbach de EMO

emo_items <- select(db, EMO1:EMO5)
print(names(emo_items))
print(lapply(emo_items, table, useNA = "always"))
print(nrow(emo_items))
emo_items <- na.omit(emo_items)
print(nrow(emo_items))
alpha_emo <- psych::alpha(emo_items, check.keys = FALSE)
print(alpha_emo$total$raw_alpha)

# Comprueba: cinco ítems, códigos 1 a 4, 100 casos completos y alfa -0.346.
# Lee las advertencias. Revisa la clave, el contenido y la covariación entre
# ítems antes de interpretar el conjunto como una dimensión de malestar.

# 08. Dirección e inversión de Pre_STAT

# Antes de la actividad, los estudiantes respondieron estos enunciados:

# 1. Me gusta la estadística.
# 2. No me concentro al resolver problemas de estadística.
# 3. No entiendo mucho la estadística por mi forma de pensar.
# 4. Uso la estadística en la vida cotidiana.

pre_stat_items <- select(db, Pre_STAT1:Pre_STAT4)
print(lapply(pre_stat_items, table, useNA = "always"))

# Para este ejercicio suponemos acuerdo creciente de 1 a 5. El diccionario
# no aporta una clave oficial. Si buscamos una orientación favorable,
# ¿por qué los enunciados 2 y 3 requieren invertir el sentido?

pre_stat_corregido <- pre_stat_items
pre_stat_corregido$Pre_STAT2 <- 6 - pre_stat_items$Pre_STAT2
pre_stat_corregido$Pre_STAT3 <- 6 - pre_stat_items$Pre_STAT3
print(table(pre_stat_items$Pre_STAT2, pre_stat_corregido$Pre_STAT2))
print(table(pre_stat_items$Pre_STAT3, pre_stat_corregido$Pre_STAT3))
# Lee las filas como códigos originales. Busca 1->5, 2->4 y 3->3.

# 09. Alfa de Cronbach de Pre_STAT

print(nrow(pre_stat_corregido))
pre_stat_corregido <- na.omit(pre_stat_corregido)
print(nrow(pre_stat_corregido))
alpha_pre_stat <- psych::alpha(pre_stat_corregido, check.keys = FALSE)
print(alpha_pre_stat$total$raw_alpha)

# Comprueba: cuatro ítems, 100 casos completos y alfa bruto de 0.017.

# 10. Interpretación y cierre

# Redacta dos frases. Indica los cuatro ítems, los casos completos,
# la inversión didáctica y el alfa. ¿Qué concluyes sobre su consistencia interna?
# ¿Interés, concentración, comprensión y aplicación representan necesariamente
# un mismo constructo? ¿Qué información necesitas para interpretar las respuestas?
# ¿Cómo averiguarías si los estudiantes comprendieron las preguntas como esperabas?
# En una entrevista cognitiva podrías pedir: "¿Qué pensaste al elegir tu respuesta?"
# ¿Qué modificarías del instrumento antes de aplicarlo nuevamente?
