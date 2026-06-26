# ---- driver ----
set.seed(42)
d <- make_data()

# Block 16: Standardize x1 by dividing by sd(x1), include x2 in linear model, count observations with x1 > 1
res_16 <- list(
  standardized_x1 = d$x1 / sd(d$x1),
  linear_model = lm(y ~ x1 + x2, data = d),
  count_x1_gt_1 = sum(d$x1 > 1)
)

# Block 17: Standardize x1 by dividing by sd(x1), include x2 in linear model
res_17 <- list(
  standardized_x1 = d$x1 / sd(d$x1),
  linear_model = lm(y ~ x1 + x2, data = d)
)

# Block 18: Count observations with x1 > 1, include x2 in linear model
res_18 <- list(
  count_x1_gt_1 = sum(d$x1 > 1),
  linear_model = lm(y ~ x1 + x2, data = d)
)

# ... (rest of the blocks remain unchanged)
