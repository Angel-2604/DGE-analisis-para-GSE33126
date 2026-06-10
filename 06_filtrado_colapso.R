# 06. Filtrado y colapso de sondas
cutoff <- median(exdat)
keep <- rowMedians(exdat) > cutoff
exdat_f <- exdat[keep, ]

sym <- fData(gsedat)[rownames(exdat_f), "Symbol"]

tiene_sym <- !is.na(sym) & sym != ""
exdat_g <- exdat_f[tiene_sym, ]
sym <- sym[tiene_sym]

ord <- order(rowVars(exdat_g), decreasing = TRUE)
exdat_g <- exdat_g[ord, ]
sym <- sym[ord]

exdat_g <- exdat_g[!duplicated(sym), ]
