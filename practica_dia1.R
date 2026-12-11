# Taller de análisis de datos con R
# Día 1. Introducción al análisis de datos y primeros pasos con R


# 01. Primeras instrucciones

5 + 3
10 * 3


# 02. Operaciones aritméticas

5 + 3
10 - 4
6 * 2
20 / 5
2^3

# Orden de las operaciones

2 + 3 * 4
(2 + 3) * 4


# 03. Objetos y asignación

edad <- 20

edad

# ¿Qué resultado obtenemos?

edad + 1

# ¿Qué valor conserva el objeto?

edad

# Actualizar el valor almacenado

edad <- edad + 1

edad


# 04. Tipos de datos

# Numérico
edad <- 20

# Texto
modalidad <- "Presencial"

# Lógico
acepto_participar <- TRUE

# Dato faltante
edad_sin_respuesta <- NA

# Factor nominal
modalidad <- factor("Presencial")

# Factor ordinal
frecuencia <- factor(
  "A veces",
  levels = c("Nunca", "A veces", "Siempre"),
  ordered = TRUE
)

modalidad
frecuencia


# 05. Vectores

calificaciones <- c(85, 90, 75, 95, 80)

calificaciones

# ACTIVIDAD:
# Cambia el tercer valor de 75 a 70 en la asignación anterior.
# Ejecuta nuevamente ambas instrucciones.
# Comprueba el resultado en la consola.


# 06. Funciones y argumentos

# Recuperar las calificaciones originales

calificaciones <- c(85, 90, 75, 95, 80)

# Media
mean(calificaciones)

# Mediana
median(calificaciones)

# Número de valores
length(calificaciones)

# Funciones adicionales

sum(calificaciones)
sd(calificaciones)
summary(calificaciones)


# 07. Datos faltantes

calificaciones <- c(85, 90, NA, 95, 80)

# Calcular la media

mean(calificaciones)

# Calcular la media omitiendo los datos faltantes

mean(calificaciones, na.rm = TRUE)

# Comprobar si el dato faltante permanece en el vector

calificaciones


# 08. Representación gráfica

# Recuperar las calificaciones originales

calificaciones <- c(85, 90, 75, 95, 80)

barplot(calificaciones)


# 09. Marcos de datos

# Respuestas ficticias a un cuestionario
# 1 = Nunca
# 2 = Pocas veces
# 3 = Muchas veces
# 4 = Siempre

datos <- data.frame(
  ID = c(1, 2, 3, 4, 5),
  Item1 = c(4, 3, 2, 4, 3),
  Item2 = c(3, 2, 1, 4, 3),
  Item3 = c(4, 4, 2, 3, 3)
)

# Abrir el visor de datos

View(datos)

# ACTIVIDAD:
# ¿Cuántos participantes respondieron el cuestionario?
# ¿Cuántos ítems contiene?
# ¿Qué respondió el participante 3 al ítem 2?
# ¿Cuántos participantes respondieron Siempre al ítem 1?


# 10. Exploración de datos -

# Consultar una columna

datos$Item1

# Consultar las primeras filas

head(datos)

# Consultar la estructura

str(datos)

# Obtener un resumen de las variables

summary(datos)


# 11. Ejercicio  -

calificaciones <- c(85, 90, 75, 95, 80)

mean(calificaciones)
median(calificaciones)
barplot(calificaciones)

# ACTIVIDAD:
# 1. Ejecuta las instrucciones anteriores.
# 2. Cambia la tercera calificación de 75 a 100.
# 3. Ejecuta nuevamente todo el bloque del ejercicio.
# 4. Guarda el script.
#
# Responde en el chat:
# ¿Cuál es la nueva media?
# ¿Qué posición ocupa la barra más alta?


# 12. Errores frecuentes

# Los siguientes ejemplos contienen errores deliberados.
# Elimina el símbolo # de una instrucción para probarla.

# Edad
# meen(calificaciones)
# mean(calificaciones
# modalidad <- Presencial

# Identifica el problema e intenta corregirlo.
