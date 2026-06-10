# GSE33126 Gene Expression Analysis

Pipeline en R para el análisis de expresión génica diferencial del conjunto de datos GEO GSE33126.

## Estructura del proyecto

```text
.
├── main.R
├── 01_paquetes.R
├── 02_descarga_inspeccion.R
├── 03_qc_normalizacion.R
├── 04_diseno_experimental.R
├── 05_qc_correlacion.R
├── 06_filtrado_colapso.R
├── 07_expresion_diferencial.R
├── 08_comparacion_no_pareado.R
├── 09_volcano_plot.R
├── 10_heatmap_DE.R
├── 11_pca_umap.R
├── 12_exportacion.R
├── results/
└── README.md
```

## Objetivo

Analizar diferencias de expresión génica entre muestras normales y tumorales utilizando:

- GEOquery
- limma
- dplyr
- ggplot2
- pheatmap
- uwot

## Flujo de trabajo

1. Descarga de datos GEO.
2. Inspección de metadatos.
3. Control de calidad.
4. Transformación log2.
5. Construcción del diseño experimental.
6. Correlación entre muestras.
7. Filtrado de genes.
8. Expresión diferencial con limma.
9. Volcano plot.
10. Heatmap de genes diferenciales.
11. PCA y UMAP.
12. Exportación de resultados.

## Requisitos

R >= 4.3

Instalar paquetes:

```r
install.packages(c(
  "dplyr",
  "tibble",
  "ggplot2",
  "ggrepel",
  "pheatmap",
  "matrixStats",
  "uwot"
))

if (!requireNamespace("BiocManager"))
  install.packages("BiocManager")

BiocManager::install(c(
  "GEOquery",
  "limma"
))
```

## Ejecución

Desde R:

```r
source("main.R")
```

Desde terminal:

```bash
Rscript main.R
```

## Resultados

El archivo principal generado es:

```text
GSE33126_DE_tumor_vs_normal.csv
```

## Licencia

MIT License
