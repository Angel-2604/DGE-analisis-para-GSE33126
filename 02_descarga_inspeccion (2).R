# 02. Descarga e inspección de datos
id  <- "GSE33126"
gse <- getGEO(id, destdir = tempdir())
gsedat <- gse[[1]]

head(pData(gsedat))[, 1:4]
head(fData(gsedat))[, c("Symbol", "Entrez_Gene_ID")]
head(exprs(gsedat))[, 1:4]
