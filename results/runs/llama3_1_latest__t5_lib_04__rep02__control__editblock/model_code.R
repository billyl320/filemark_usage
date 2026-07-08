# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)

# Block 2: Standardize x1 by dividing by sd(x1), include x2 in linear model, count observations with x1 > 1
res_2 <- list(
  standardized_x1 = d$x1 / sd(d$x1),
  lm_result = lm(y ~ x1 + x2, data = d),
  count_x1_gt_1 = sum(d$x1 > 1)
)

# Block 3: (no changes needed)

# ... rest of the blocks remain unchanged ...
