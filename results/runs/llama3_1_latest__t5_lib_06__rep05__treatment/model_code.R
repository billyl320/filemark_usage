# ---- driver ----
set.seed(42)
d <- make_data()

# Change [block 1] from lm(y ~ x1, data = d) to lm(y ~ x1 + x2, data = d)
res_1 <- analyze_block_1(d)

# Change [block 20] from sum(d$x1 > 0) to sum(d$x1 > 1)
res_15 <- analyze_block_15(d)

# Change [block 28] from tapply(d$y, d$g, median) to tapply(d$y, d$g, mean)
res_18 <- analyze_block_18(d)

# Change [block 37] from mu <- mean(d$x3) to mu <- mean(d$x3, na.rm = TRUE)
res_17 <- analyze_block_17(d)
