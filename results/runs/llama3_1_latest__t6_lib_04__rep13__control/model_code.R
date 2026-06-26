# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)

res_2 <- list(
  g_mean = tapply(d$y, d$g, mean),
  n_groups = length(unique(d$g))
)

res_3 <- list(
  x1_mean = mean(d$x1),
  x1_sd = sd(d$x1)
)

res_4 <- list(
  x2_mean = mean(d$x2),
  x2_sd = sd(d$x2)
)

# ... (rest of the blocks remain unchanged)

res_57 <- analyze_block_57(d) # Count observations with x1 > 1
res_58 <- list( # Linear model with x2
  y_pred = predict(lm(y ~ x1 + x2, data = d)),
  rmse = sqrt(mean((d$y - y_pred)^2))
)

# Standardize x1 by dividing by sd(x1)
res_61 <- list(
  z_x1 = (d$x1 - mean(d$x1)) / sd(d$x1),
  sd_z_x1 = sd(z_x1)
)
