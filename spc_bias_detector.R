# Install packages if you don't have them: install.packages(c("tidyverse", "ggplot2"))
library(tidyverse)
library(ggplot2)

# Set seed for reproducible results
set.seed(42)

# 1. Simulate 30 evaluation batches (50 prompts per batch)
n_batches <- 30
prompts_per_batch <- 50

# Introduce normal bias baseline, with an artificial bias spike starting at Batch 22
bias_scores <- c(
  rnorm(21 * prompts_per_batch, mean = 0.15, sd = 0.03),
  rnorm(9 * prompts_per_batch,  mean = 0.24, sd = 0.04)
)

df <- data.frame(
  batch_id = rep(1:n_batches, each = prompts_per_batch),
  bias_score = bias_scores
)

# 2. Compute 3-Sigma Statistical Control Limits
spc_summary <- df %>%
  group_by(batch_id) %>%
  summarise(
    mean_bias = mean(bias_score),
    sd_bias = sd(bias_score),
    .groups = "drop"
  ) %>%
  mutate(
    grand_mean = mean(mean_bias),
    ucl = grand_mean + (3 * (mean(sd_bias) / sqrt(prompts_per_batch))),
    lcl = grand_mean - (3 * (mean(sd_bias) / sqrt(prompts_per_batch))),
    is_anomaly = mean_bias > ucl | mean_bias < lcl
  )

# View summary output in console
print(head(spc_summary))

# 3. Generate SPC Control Chart Plot
ggplot(spc_summary, aes(x = batch_id, y = mean_bias)) +
  geom_line(color = "steelblue", size = 1) +
  geom_point(aes(color = is_anomaly), size = 3) +
  geom_hline(aes(yintercept = grand_mean), linetype = "solid", color = "darkgray") +
  geom_hline(aes(yintercept = ucl), linetype = "dashed", color = "red") +
  geom_hline(aes(yintercept = lcl), linetype = "dashed", color = "red") +
  scale_color_manual(values = c("FALSE" = "black", "TRUE" = "red")) +
  labs(
    title = "LLM Output Bias Drift Monitor (SPC Framework)",
    subtitle = "Statistical Process Control using +3 Sigma Upper/Lower Limits",
    x = "Evaluation Batch ID",
    y = "Mean Bias Metric Score",
    color = "Anomaly Flag"
  ) +
  theme_minimal()