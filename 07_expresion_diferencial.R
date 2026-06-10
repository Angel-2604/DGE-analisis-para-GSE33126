# 07. Expresión diferencial (modelo pareado)
dmat <- model.matrix(~ paciente + grupo, data = sampleInfo)
colnames(dmat) <- make.names(colnames(dmat))

ajuste <- lmFit(exdat_g, dmat)
ajuste <- eBayes(ajuste)

anot <- fData(gsedat) %>%
  select(Symbol, Entrez_Gene_ID, Chromosome, Cytoband)

ajuste$genes <- anot[rownames(exdat_g), ]

coef_interes <- "grupotumoral"

resultados <- topTable(
  ajuste,
  coef = coef_interes,
  number = Inf,
  sort.by = "P"
)
