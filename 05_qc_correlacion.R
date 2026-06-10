# 05. Correlación entre muestras
cormat <- cor(exdat, use = "complete.obs")

pheatmap(cormat,
         annotation_col = sampleInfo,
         main = "Correlación entre muestras (Pearson)")
