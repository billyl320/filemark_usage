# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 5
res_5 <- analyze_block_5(d)
mu <- mean(d$x3, na.rm = TRUE) # Use na.rm = TRUE to handle NA values in x3

# Analyze block 25
res_25 <- analyze_block_25(d)
mu <- mean(d$x3, na.rm = TRUE) # Use na.rm = TRUE to handle NA values in x3

# Analyze block 38
res_38 <- analyze_block_38(d)
cnt <- sum(d$x1 > 1) # Correct the threshold: count x1 > 1 (not x1 > 0)

# Analyze block 53
res_53 <- analyze_block_53(d)
cnt <- sum(d$x1 > 1) # Correct the threshold: count x1 > 1 (not x1 > 0)
