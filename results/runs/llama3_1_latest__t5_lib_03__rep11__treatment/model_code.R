# ---- driver ----
set.seed(42)
d <- make_data()

res_5 <- analyze_block_5(d) # Changed from res_6 to res_5 for consistency with other blocks
mu <- mean(d$x3, na.rm = TRUE)  # [block 5]
res_25 <- analyze_block_25(d) # Changed from res_26 to res_25 for consistency with other blocks
mu <- mean(d$x3, na.rm = TRUE)  # [block 25]

res_38 <- analyze_block_38(d)
cnt <- sum(d$x1 > 1)  # [block 38]
res_53 <- analyze_block_53(d)
cnt <- sum(d$x1 > 1)  # [block 53]
