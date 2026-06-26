# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)  # [block 1]
m <- lm(y ~ x1 + x2, data = d)

res_20 <- analyze_block_20(d)
cnt <- sum(d$x1 > 1)

res_28 <- analyze_block_28(d)
gm <- tapply(d$y, d$g, mean)

res_37 <- analyze_block_37(d)
mu <- mean(d$x3, na.rm = TRUE)
