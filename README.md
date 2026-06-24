# Algebra_Proyecto: PCA Aplicado al Dataset de Cáncer de Mama

**Curso:** Álgebra Lineal Aplicada  
**Universidad del Pacífico – 2026**

---

## Descripción

Implementación de Análisis de Componentes Principales (PCA) sobre el dataset
*Breast Cancer Wisconsin* (569 observaciones, 30 variables morfológicas de tumores).
El objetivo es reducir la dimensionalidad y evaluar la separación entre tumores
benignos (B) y malignos (M) en el espacio de componentes principales.

---

## Estructura del repositorio
pca-cancer-mama/

├── algebra_final.R     # Código principal del análisis

├── data.csv            # Dataset Breast Cancer Wisconsin

├── requirements.R      # Instalación de dependencias

└── README.md

---

## Dependencias

- R >= 4.0
- Paquetes: `pastecs`, `psych`, `FactoMineR`, `factoextra`

Instalar ejecutando:

```r
source("requirements.R")
```

---

## Cómo ejecutar

1. Clonar el repositorio
2. Abrir R o RStudio
3. Ejecutar `requirements.R` para instalar paquetes
4. Asegurarse de que `data.csv` esté en el mismo directorio
5. Ejecutar `algebra_final.R`

---

## Resultados principales

| Criterio | Resultado |
|---|---|
| Prueba de esfericidad de Bartlett | p < 0.001 (matriz no es identidad) |
| Componentes retenidos (Kaiser λ > 1) | 6 componentes |
| Varianza acumulada explicada | 88.76% |
| Separación B vs M en PC1–PC2 | Visible con elipses de confianza |

---

## Visualizaciones generadas

- **Scree plot** – varianza explicada por componente
- **Gráfico de individuos** – tumores coloreados por diagnóstico (B/M)
- **Círculo de correlaciones** – contribución de variables
- **Biplot** – individuos y variables superpuestos
- **Contribuciones a Dim1 y Dim2** – top 10 variables

---

## Fundamento matemático
El PCA se sustenta en tres pilares del álgebra lineal:

**1. Estandarización (preprocesamiento)**  
Cada variable se transforma como x'_ij = (x_ij - mu_j) / sigma_j, igualando
escalas para que la matriz de covarianza no esté dominada por variables de mayor
magnitud (ej. área vs. fractal_dimension).

**2. Descomposición espectral de la matriz de covarianza**  
Se construye C = X'X / (n-1) y se aplica el Teorema Espectral (válido porque C
es simétrica semidefinida positiva): C = Q Lambda Q^T, donde Q contiene los
vectores propios ortonormales (los ejes del nuevo espacio) y Lambda los
valores propios (varianza explicada por cada eje). Internamente, R usa SVD
(A = U Sigma V^T) por mayor estabilidad numérica.

**3. Proyección ortogonal y Teorema de la Mejor Aproximación**  
Cada paciente x en R^30 se proyecta sobre el subespacio W = span{q_1,...,q_6}
mediante proj_W(x) = Q_k Q_k^T x. Por el Teorema de la Mejor Aproximación,
esta proyección minimiza la distancia euclidiana al vector original entre todas
las posibles representaciones en W. PCA no elimina información arbitrariamente:
elige el subespacio óptimo.

**4. Ortogonalidad de los componentes**  
Los vectores propios q_i son mutuamente ortogonales (q_i · q_j = 0 para i ≠ j),
lo que garantiza que cada componente captura varianza independiente. Las
puntuaciones resultantes Z = X'W tienen covarianza diagonal: la redundancia
original (r ≈ 0.99 entre radio, perímetro y área) queda completamente eliminada.

**5. Criterio de Kaiser y verificación de traza**  
Se retienen k=6 componentes con lambda_i > 1 (cada uno más informativo que
cualquier variable original aislada). La igualdad sum(lambda_i) = tr(C) = 30
verifica que la transformación conserva exactamente la varianza total del sistema.
