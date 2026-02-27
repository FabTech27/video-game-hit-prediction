# ==============================
# 01 - DATA CLEANING
# ==============================

library(tidyverse)

# Cargar dataset original
datos <- read.csv("data/vgsales.csv", stringsAsFactors = FALSE)

# Reemplazar valores "N/A" por NA real
datos[datos == "N/A"] <- NA

# Eliminar filas con valores faltantes
datos <- na.omit(datos)

# Reasignar columna Rank
datos$Rank <- 1:nrow(datos)

# Reiniciar índices
rownames(datos) <- NULL

# Guardar dataset limpio
write.csv(datos, "data/vgsales_clean.csv", row.names = FALSE)

cat("Data cleaning completed successfully.\n")