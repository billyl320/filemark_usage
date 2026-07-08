# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze each block
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)

# Block 12
d$x1_std <- d$x1 / sd(d$x1) # Standardize x1 by dividing by its standard deviation
res_12 <- list(
  count = sum(d$x1 > 1), 
  proportion = sum(d$x1 > 1) / nrow(d),
  linear_model = lm(y ~ x1_std + x2, data=d)
)

# Block 13
res_13 <- analyze_block_13(d)

# Block 14
res_14 <- analyze_block_14(d)

# Block 15
res_15 <- analyze_block_15(d)

# Block 16
res_16 <- list(
  count = sum(d$x1 > 1), 
  proportion = sum(d$x1 > 1) / nrow(d),
  linear_model = lm(y ~ x1_std + x2, data=d)
)

# ... (rest of the blocks remain unchanged)
