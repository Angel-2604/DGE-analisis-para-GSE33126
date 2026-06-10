# 08. Comparación con modelo no pareado
dmat_np <- model.matrix(~ 0 + grupo, data = sampleInfo)
colnames(dmat_np) <- c("normal", "tumoral")

ajuste_np <- lmFit(exdat_g, dmat_np)

contr <- makeContrasts(tumoral - normal, levels = dmat_np)

ajuste_np <- eBayes(contrasts.fit(ajuste_np, contr))

res_np <- topTable(ajuste_np, number = Inf, sort.by = "P")
