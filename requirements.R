# requirements.R
# Instala todas las dependencias necesarias para ejecutar algebra_final.R

install.packages(c(
  "pastecs",     # stat.desc: estadísticas descriptivas extendidas
  "psych",       # cortest.bartlett: prueba de esfericidad
  "FactoMineR",  # PCA: análisis de componentes principales
  "factoextra"   # fviz_*: visualizaciones de PCA
), dependencies = TRUE)
