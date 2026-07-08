# ---- driver ----
set.seed(42)
d <- make_data()

# Requested changes applied here:
res_2 <- analyze_block_2(d)  # Change in block 2: lm(y ~ x1 + x2, data = d)
res_25 <- analyze_block_25(d)  # Change in block 25: sd(d$x1) instead of var(d$x1)
res_48 <- analyze_block_48(d)  # Change in block 48: mean(d$x3, na.rm = TRUE)
res_50 <- analyze_block_50(d)  # Change in block 50: sd(d$x1) instead of var(d$x1)

# Rest of the code remains the same...
