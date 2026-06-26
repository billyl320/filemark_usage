# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 11: standardize x1 by dividing by its standard deviation
res_11 <- analyze_block_11(d)

# Analyze block 13: fit a linear model using both predictors x1 and x2
m <- lm(y ~ x1 + x2, data = d)
res_13 <- analyze_block_13(d)

# Analyze block 22: count the number of observations where x1 > 1
cnt <- sum(d$x1 > 1)
res_22 <- list(cnt = cnt, prop = cnt / nrow(d))

# Analyze block 33: fit a linear model using both predictors x1 and x2
m <- lm(y ~ x1 + x2, data = d)
res_33 <- analyze_block_33(d)
