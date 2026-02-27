# ==============================
# 02 - MODEL TRAINING
# ==============================

library(tidyverse)
library(caret)
library(pROC)

# Cargar dataset limpio
data <- read.csv("data/vgsales_clean.csv")

# ==============================
# Feature Engineering
# ==============================

# Variable binaria Hit
data$Hit <- ifelse(data$Global_Sales >= 1, 1, 0)
data$Hit <- as.factor(data$Hit)

# Agrupar Publisher (Top 15)
top_publishers <- names(sort(table(data$Publisher), decreasing = TRUE)[1:15])
data$Publisher <- ifelse(data$Publisher %in% top_publishers, data$Publisher, "Other")
data$Publisher <- as.factor(data$Publisher)

# Agrupar plataformas por fabricante
data$Platform_Group <- ifelse(grepl("DS|Wii|3DS|N64|GC|GBA|SNES|Switch", data$Platform), "Nintendo",
                              ifelse(grepl("PS|PS2|PS3|PS4|PS5|PSP|PSV", data$Platform), "Sony",
                                     ifelse(grepl("X360|XB|XOne|XSX", data$Platform), "Microsoft", "Other")))
data$Platform_Group <- as.factor(data$Platform_Group)

# Agrupar años por eras
data$Year_Era <- cut(data$Year,
                     breaks = c(0, 1994, 2002, 2009, 2014, 2018, 2025),
                     labels = c("Pre-95", "Transition", "Boom", "Decline", "Consolidation", "Modern"),
                     right = TRUE)
data$Year_Era <- as.factor(data$Year_Era)

# Asegurar Genre como factor
data$Genre <- as.factor(data$Genre)

# Variable histórica promedio
promedios <- data %>%
  group_by(Publisher, Genre, Year_Era) %>%
  summarise(Prom_Global_Historico = mean(Global_Sales), .groups = "drop")

data <- left_join(data, promedios, by = c("Publisher", "Genre", "Year_Era"))
data$Prom_Global_Historico[is.na(data$Prom_Global_Historico)] <- 0

# ==============================
# Train/Test Split
# ==============================

set.seed(123)
trainIndex <- createDataPartition(data$Hit, p = 0.8, list = FALSE)
train <- data[trainIndex, ]
test <- data[-trainIndex, ]

# Upsampling
train_bal <- upSample(x = train[, -which(names(train) == "Hit")],
                      y = train$Hit)
colnames(train_bal)[ncol(train_bal)] <- "Hit"
train_bal$Hit <- as.factor(train_bal$Hit)

# ==============================
# Random Forest Model
# ==============================

modelo <- train(
  Hit ~ Platform_Group + Year_Era + Genre + Publisher + Prom_Global_Historico,
  data = train_bal,
  method = "rf",
  trControl = trainControl(method = "cv", number = 5),
  ntree = 100,
  importance = TRUE
)

# ==============================
# Evaluation
# ==============================

pred <- predict(modelo, newdata = test)
conf_matrix <- confusionMatrix(pred, test$Hit)
print(conf_matrix)

probs <- predict(modelo, newdata = test, type = "prob")
roc_obj <- roc(response = test$Hit, predictor = probs[, "1"])
auc_value <- auc(roc_obj)

cat("AUC:", auc_value, "\n")

# Guardar curva ROC
png("outputs/roc_curve.png")
plot(roc_obj, main = "ROC Curve - Random Forest")
dev.off()

cat("Model training completed successfully.\n")