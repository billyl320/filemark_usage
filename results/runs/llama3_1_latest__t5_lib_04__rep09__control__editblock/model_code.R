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

# Blocks 12-55
for (i in 12:55) {
  block_num = i
  
  # Standardize x1 by dividing by sd(x1) 
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  res_block <- analyze_block_i(d)
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1_std > 1)
  prop <- cnt / nrow(d)
  
  # Save results to a list
  assign(paste("res_", block_num, sep = ""), list(
    std_x1 = sd(d$x1_std),
    model_r2 = res_block$r2,
    cnt = cnt,
    prop = prop
  ))
}

# Print the last result for demonstration purposes
print(res_55)
