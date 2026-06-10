# 09. Volcano plot
lfc_thr <- 1
fdr_thr <- 0.05

volc <- resultados %>%
  mutate(estado = case_when(
    adj.P.Val < fdr_thr & logFC >= lfc_thr ~ "Sobre-expresado en tumor",
    adj.P.Val < fdr_thr & logFC <= -lfc_thr ~ "Sub-expresado en tumor",
    TRUE ~ "No significativo"
  ))

top_lab <- volc %>%
  filter(estado != "No significativo") %>%
  arrange(adj.P.Val) %>%
  slice_head(n = 12)

p_volcano <- ggplot(volc, aes(logFC, -log10(adj.P.Val), color = estado)) +
  geom_point(alpha = 0.6, size = 1.4)

print(p_volcano)
