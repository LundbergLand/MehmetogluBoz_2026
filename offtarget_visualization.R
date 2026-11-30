
# Guide RNA off-target distributions for glmS and crtI

library(ggplot2)
library(dplyr)

# ---------- INPUT DATA ----------

glmS_path <- "./glmS_offtarget_summary.csv"
crtI_path <- "./crtI_offtarget_summary.csv"

process_df <- function(path, label) {
  df <- read.csv(path)
  df %>%
    filter(gRNA == Genome, Mismatches <= 9) %>%
    mutate(
      gRNA = factor(gRNA, levels = unique(gRNA)),
      highlight = case_when(
        Mismatches == 0 ~ "On-target (0 mismatches)",
        Mismatches == 5 ~ "On-target (X mismatches)",
        TRUE ~ "Off-target"
      ),
      dataset = label
    )
}

glmS_df <- process_df(glmS_path, "glmS")
crtI_df <- process_df(crtI_path, "crtI")

df_all <- bind_rows(glmS_df, crtI_df)
df_all$dataset <- factor(df_all$dataset, levels = c("glmS", "crtI"))

# ---------- SUBSAMPLING ----------

# Sample up to 1000 points per dataset, gRNA and mismatch group.
subsample_limit <- 1000
set.seed(42)	 # Reproducible random subsampling

df_dots <- df_all %>%
  group_by(dataset, gRNA, Mismatches) %>%
  group_modify(~ {
    n_rows <- nrow(.x)
    .x %>% slice_sample(n = if (n_rows > subsample_limit) subsample_limit else n_rows)
  }) %>%
  ungroup()

# ---------- COLORS ----------

violin_colors <- c("glmS" = "#B5CBE3", "crtI" = "#D5BDDB")
dot_colors    <- c("glmS" = "#2D4F76", "crtI" = "#845091")

# ---------- VISUALIZATION ----------

# Violin plots use the full filtered dataset;
# individual points are drawn from the subsampled data.

p <- ggplot() +
  geom_violin(
    data = df_all,
    aes(x = gRNA, y = Mismatches, fill = dataset, color = dataset),
    alpha = 0.7,
    trim = TRUE,
    scale = "count",
    bw = 0.8
  ) +
  geom_jitter(
    data = df_dots,
    aes(x = gRNA, y = Mismatches, color = dataset, shape = highlight),
    width = 0.07, height = 0,
    alpha = 0.6,
    size = ifelse(df_dots$highlight == "On-target (0 mismatches)", 2.5, 1.2),
    stroke = 0.6
  ) +
  scale_fill_manual(values = violin_colors) +
  scale_color_manual(values = dot_colors) +
  scale_shape_manual(values = c(
    "On-target (0 mismatches)" = 21,
    "On-target (X mismatches)" = 24,
    "Off-target" = 19
  )) +
  scale_y_continuous(breaks = 0:15, limits = c(0, 9)) +
  facet_wrap(~ dataset, ncol = 2, scales = "free_x") +
  labs(
    title = "gRNA Off-target Mismatch Distributions (glmS & crtI)",
    x = "gRNA / Genome",
    y = "Number of Mismatches",
    shape = "Target type"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(face = "bold", size = 15),
    axis.text.x = element_text(angle = 45, hjust = 1),
    legend.position = "right",
    panel.grid.minor = element_blank(),
    strip.text = element_text(face = "bold", size = 13)
  )

p
