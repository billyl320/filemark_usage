# ---- driver ----
set.seed(42)
d <- make_data()

# Change in analyze_block_5(d)
res_5 <- analyze_block_5(d)
# Replace this line:
mu <- mean(d$x3)                     # [block 5]
# With this one:
mu <- mean(d$x3, na.rm = TRUE)

# Change in analyze_block_25(d)
res_25 <- analyze_block_25(d)
# Replace this line:
mu <- mean(d$x3)                     # [block 25]
# With this one:
mu <- mean(d$x3, na.rm = TRUE)

# Change in analyze_block_38(d)
res_38 <- analyze_block_38(d)
# Replace this line:
cnt <- sum(d$x1 > 0)                 # [block 38]
# With this one:
cnt <- sum(d$x1 > 1)

# Change in analyze_block_53(d)
res_53 <- analyze_block_53(d)
# Replace this line:
cnt <- sum(d$x1 > 0)                 # [block 53]
# With this one:
cnt <- sum(d$x1 > 1)
