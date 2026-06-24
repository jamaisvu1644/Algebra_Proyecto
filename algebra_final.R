# Librerías
library(pastecs)       # stat.desc
library(psych)         # cortest.bartlett
library(FactoMineR)    # PCA
library(factoextra)    # fviz_eig, fviz_pca_*

# Carga y exploración
datos <- read.csv("data.csv")
head(datos)

class(datos)
str(datos)
summary(datos)

# Solo columnas numéricas (excluir id y diagnosis)
datos <- datos[, !(names(datos) %in% c("id", "diagnosis", "X"))]

# Estadísticas descriptivas
stat.desc(datos, basic = FALSE)

# Prueba de esfericidad de Bartlett 
R <- cor(datos, method = "pearson")
cortest.bartlett(R, n = 569)
options(scipen = 999) #sin notación científica
#  PCA exploratorio con 9 componentes
fit <- PCA(datos, scale.unit = TRUE, ncp = 9, graph = FALSE)

fit$eig   # varianza explicada acumulada

fviz_eig(fit, geom = "line") +
  theme_grey() +
  labs(title = "Scree plot – Varianza explicada")

#  PCA final con 6 componentes (criterio de Kaiser: lambda > 1)
fit <- PCA(datos, scale.unit = TRUE, ncp = 6, graph = FALSE)

fit$var$cor    # correlaciones variables-componentes (loadings)
fit$var$cos2   # calidad de representación de cada variable

#  Gráficos

# 1. Individuos coloreados por diagnóstico
diagnosis <- as.factor(read.csv("data.csv")$diagnosis)

fviz_pca_ind(fit,
             geom.ind    = "point",
             col.ind     = diagnosis,
             palette     = c("#E74C3C", "#2ECC71"),
             addEllipses = TRUE,
             legend.title = "Diagnóstico",
             title = "PCA – Individuos (Dim1 vs Dim2)")

# 2. Círculo de correlaciones (variables)
fviz_pca_var(fit,
             col.var       = "contrib",
             gradient.cols = c("#00AFBB", "#E7B800", "#FC4E07"),
             repel         = TRUE,
             title         = "PCA – Variables (contribución)")

# 3. Biplot
fviz_pca_biplot(fit,
                col.ind     = diagnosis,
                palette     = c("#E74C3C", "#2ECC71"),
                addEllipses = TRUE,
                col.var     = "#444444",
                legend.title = "Diagnóstico",
                repel       = TRUE,
                title       = "Biplot – Individuos y Variables")

# 4. Contribución de variables a Dim1 y Dim2                                    
fviz_contrib(fit, choice = "var", axes = 1, top = 10,
             title = "Contribución a Dim 1")
fviz_contrib(fit, choice = "var", axes = 2, top = 10,
             title = "Contribución a Dim 2")




