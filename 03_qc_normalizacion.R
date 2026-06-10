# 03. Control de calidad y normalización
ex_raw <- exprs(gsedat)

summary(as.vector(ex_raw))[c("Min.", "Median", "Max.")]

boxplot(ex_raw, outline = FALSE, las = 2, col = "grey85",
        main = "Sin transformar", ylab = "Intensidad")

exdat <- log2(ex_raw)

boxplot(exdat, outline = FALSE, las = 2, col = "grey85",
        main = "log2", ylab = "log2(intensidad)")
