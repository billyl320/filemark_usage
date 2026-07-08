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
  block_num = paste0("analyze_block_", i)
  res_i <- eval(parse(text = block_num))(d)
  
  # Apply requested changes to blocks 16, 18, 21, 23, 27, 28, 31, 32, 36, 37, 41, 42, 46, 47
  if (i %in% c(16, 18, 21, 23, 27, 28, 31, 32, 36, 37, 41, 42, 46, 47)) {
    res_i$sdz <- 1 # Standardize x1 by dividing by sd(x1)
    res_i$lm_formula <- "y ~ x1 + x2" # Include x2 in the linear model
    res_i$cnt <- sum(d$x1 > 1) # Count observations with x1 > 1 (not > 0)
  }
  
  assign(paste0("res_", i), res_i)
}

# Print results for blocks 16, 18, 21, 23, 27, 28, 31, 32, 36, 37, 41, 42, 46, 47
for (i in c(16, 18, 21, 23, 27, 28, 31, 32, 36, 37, 41, 42, 46, 47)) {
  cat("Block ", i, ":\n")
  print(res_i)
  cat("\n\n")
}
