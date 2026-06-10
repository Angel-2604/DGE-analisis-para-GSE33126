# ==================================================
# main.R
# Pipeline completo GSE33126
# ==================================================

cat("Iniciando análisis GSE33126...\n")

scripts <- c(
  "01_paquetes.R",
  "02_descarga_inspeccion.R",
  "03_qc_normalizacion.R",
  "04_diseno_experimental.R",
  "05_qc_correlacion.R",
  "06_filtrado_colapso.R",
  "07_expresion_diferencial.R",
  "08_comparacion_no_pareado.R",
  "09_volcano_plot.R",
  "10_heatmap_DE.R",
  "11_pca_umap.R",
  "12_exportacion.R"
)

for (s in scripts) {
  cat("\n=====================================\n")
  cat("Ejecutando:", s, "\n")
  cat("=====================================\n")
  
  tryCatch({
    source(s, local = FALSE)
    cat("OK ", s, " completado\n")
  }, error = function(e) {
    cat("ERROR en ", s, "\n")
    cat("Mensaje:", e$message, "\n")
    stop(e)
  })
}

cat("\nAnalisis completado exitosamente.\n")
