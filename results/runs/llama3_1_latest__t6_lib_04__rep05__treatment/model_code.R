# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 5: group means
res_5 <- analyze_block_5(d)

# Analyze block 11: standardize x1 by SD (not variance)
res_11 <- analyze_block_11(d)

# Analyze block 33: include predictor x2 in the model
m <- lm(y ~ x1 + x2, data = d)            # [block 33]
res_33 <- analyze_block_33(d)

# Analyze block 77: count x1 > 1 (not x1 > 0)
cnt <- sum(d$x1 > 1)
res_77 <- analyze_block_77(d)

# Analyze block 86: standardize x1 by SD (not variance)
res_86 <- analyze_block_86(d)
