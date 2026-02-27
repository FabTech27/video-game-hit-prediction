# Modelo de Predicción de Éxito en Videojuegos

## Descripción del Proyecto

Este proyecto desarrolla un modelo de clasificación para predecir si un videojuego será un **“Hit” comercial**, definido como aquellos con ventas globales iguales o superiores a 1 millón de unidades.

El objetivo no es únicamente construir un modelo predictivo, sino estructurar un flujo de trabajo completo que incluya:

- Limpieza de datos
- Ingeniería de características
- Manejo de desbalance de clases
- Validación del modelo
- Interpretación de resultados

El proyecto simula un pipeline analítico aplicado a datos reales del mercado.

---

## Dataset

El dataset contiene información histórica de ventas de videojuegos, incluyendo:

- Nombre
- Plataforma
- Año de lanzamiento
- Género
- Publisher
- Ventas regionales
- Ventas globales

Se creó la variable objetivo:

- **Hit (1 / 0)** → 1 si las ventas globales ≥ 1M

---

## Estructura del Proyecto

video-game-hit-prediction/

│  
├── data/  
│   ├── vgsales.csv  
│   └── vgsales_clean.csv  
│  
├── scripts/  
│   ├── 01_data_cleaning.R  
│   └── 02_model_training.R  
│  
├── outputs/  
│   └── roc_curve.png  
│  
└── README.md  

---

## Limpieza de Datos

El proceso de limpieza incluye:

- Conversión de valores "N/A" a valores nulos reales
- Eliminación de registros incompletos
- Reindexación de columnas relevantes
- Separación entre dataset crudo y dataset procesado

Se priorizó la reproducibilidad y la modularidad del flujo.

---

## Ingeniería de Características

Se aplicaron transformaciones estratégicas basadas en conocimiento del mercado:

- Agrupación de los 15 publishers más relevantes
- Clasificación de plataformas por fabricante (Nintendo, Sony, Microsoft, Other)
- Segmentación temporal por eras de la industria
- Creación de variable histórica:

  **Prom_Global_Historico**  
  (Promedio de ventas por Publisher + Género + Era)

Esta última permite capturar patrones históricos del mercado y contexto competitivo.

---

## Desarrollo del Modelo

- División Train/Test (80/20)
- Balanceo de clases mediante upsampling
- Modelo Random Forest
- Validación cruzada (5-fold)
- Evaluación mediante:
  - Matriz de confusión
  - Curva ROC
  - Métrica AUC

El modelo mostró buena capacidad de generalización, evitando tanto sobreajuste como subajuste.

---

## Hallazgos Relevantes

El análisis exploratorio permitió identificar patrones interesantes en la evolución del mercado.  
Por ejemplo, ciertos géneros perdieron protagonismo en los primeros años de los 2000, pero recuperaron fuerza a partir de 2015, reflejando cambios estructurales en la industria.

La incorporación de contexto histórico mejoró la capacidad predictiva del modelo.

---

## Cómo Ejecutar

1. Ejecutar:
   
   `scripts/01_data_cleaning.R`

2. Luego ejecutar:
   
   `scripts/02_model_training.R`

La curva ROC se guardará en la carpeta `/outputs`.

---

## Aprendizajes Clave

Este proyecto demuestra:

- Diseño estructurado de pipelines de datos
- Ingeniería de características con enfoque contextual
- Manejo de datasets desbalanceados
- Validación robusta de modelos
- Traducción de resultados técnicos en insights de mercado

---

## Autor

Fabricio Torres  
Backend Developer | Enfoque en Sistemas Orientados a Datos