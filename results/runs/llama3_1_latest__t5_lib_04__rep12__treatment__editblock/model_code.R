# ---- driver ----
set.seed(42)
d <- make_data()

res_11 <- analyze_block_11(d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]

res_13 <- analyze_block_13(d)
  m <- lm(y ~ x1 + x2, data = d)            # [block 13]

res_22 <- analyze_block_22(d)
  cnt <- sum(d$x1 > 1)                 # [block 22]

res_33 <- analyze_block_33(d)
  m <- lm(y ~ x1 + x2, data = d)            # [block 33]
