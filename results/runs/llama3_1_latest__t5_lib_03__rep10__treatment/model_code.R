# ---- driver ----
set.seed(42)
d <- make_data()

# Changes:
res_5 <- analyze_block_5(d)  # [block 5]
mu <- mean(d$x3, na.rm = TRUE)

res_25 <- analyze_block_25(d)  # [block 25]
mu <- mean(d$x3, na.rm = TRUE)

res_38 <- analyze_block_38(d)  # [block 38]
cnt <- sum(d$x1 > 1)

res_53 <- analyze_block_53(d)  # [block 53]
cnt <- sum(d$x1 > 1)
