# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks 1-55

res_1 <- analyze_block_1(d) # lm(y ~ x1 + x2, data = d)
...

res_20 <- analyze_block_20(d) # sum(d$x1 > 1)

res_28 <- analyze_block_28(d) # tapply(d$y, d$g, mean)

res_37 <- analyze_block_37(d) # mean(d$x3, na.rm = TRUE)

...
