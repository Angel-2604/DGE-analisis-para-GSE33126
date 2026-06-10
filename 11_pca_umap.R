# 11. PCA y UMAP
n_var <- 500

vars <- rowVars(exdat_g)
top_var_ids <- order(vars, decreasing = TRUE)[seq_len(min(n_var, length(vars)))]
mat_var <- t(exdat_g[top_var_ids, ])

pca <- prcomp(mat_var, scale. = TRUE)

n_neigh <- min(5, nrow(mat_var) - 1)
um <- umap(mat_var, n_neighbors = n_neigh)
