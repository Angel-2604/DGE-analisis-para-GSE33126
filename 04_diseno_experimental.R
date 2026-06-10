# 04. Diseño experimental
sampleInfo <- pData(gsedat) %>%
  select(grupo = source_name_ch1, paciente = characteristics_ch1.1) %>%
  mutate(
    paciente = factor(gsub("patient:\\s*", "", paciente)),
    grupo = factor(trimws(tolower(grupo)),
                   levels = c("normal", "tumor"),
                   labels = c("normal", "tumoral"))
  )

stopifnot(identical(colnames(exdat), rownames(sampleInfo)))

table(sampleInfo$grupo)
table(sampleInfo$paciente)
