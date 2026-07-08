# ---- driver ----
set.seed(42)
d <- make_data()

# Fix block 5 and 25 to handle NA in x3
res_5 <- analyze_block_5(d)
mu <- mean(d$x3, na.rm = TRUE) 
res_5$mu <- mu

res_25 <- analyze_block_25(d)
mu <- mean(d$x3, na.rm = TRUE) 
res_25$mu <- mu

# Fix block 38 and 53 to count x1 > 1
res_38 <- analyze_block_38(d)
cnt <- sum(d$x1 > 1)
res_38$cnt <- cnt

res_53 <- analyze_block_53(d)
cnt <- sum(d$x1 > 1)
res_53$cnt <- cnt
