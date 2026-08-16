library(tidyverse)

# 1. Transformar las variables continuas a formato largo
df_long <- df %>%
  select(air_temperature, process_temperature, rotational_speed, tool_wear, torque, machine_failure) %>%
  pivot_longer(
    cols = -machine_failure,
    names_to = "variable",
    values_to = "value"
  )

# 2. Generar el gráfico con facets de escalas libres
ggplot(df_long, aes(x = as.factor(machine_failure), y = value, fill = as.factor(machine_failure))) +
  geom_boxplot(alpha = 0.8) +
  facet_wrap(~ variable, scales = "free_y", nrow = 2) +
  scale_fill_manual(
    values = c("0" = "#4682B4", "1" = "#CD5C5C"),
    labels = c("Normal", "Falla")
  ) +
  theme_minimal() +
  labs(
    title = "Comparación de Variables Continuas: Normal vs Falla",
    x = "Estado de la Máquina",
    y = "Valor de la Variable",
    fill = "Estado"
  ) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold", size = 13)
  )