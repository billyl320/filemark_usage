# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)

res_2 <- analyze_block_2(d)

res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Analyze block 6
m <- lm(y ~ x1 + x2, data = d) # Include x2 in the linear model
preds <- predict(m)
res_6 <- list(rmse = sqrt(mean((d$y - preds)^2)), r2 = summary(m)$r.squared, n = nrow(d))

# Analyze block 7
res_7 <- analyze_block_7(d)

# Analyze block 8
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)

# Analyze block 12
res_12 <- analyze_block_12(d)

# Analyze block 13
gm <- tapply(d$y, d$g, mean) # Compute group means of y by g (mean)
counts <- table(d$g)
res_13 <- list(gm = gm, counts = counts)

# Analyze block 14
res_14 <- analyze_block_14(d)

# Analyze block 15
cnt <- sum(d$x1 > 1) # Count observations with x1 > 1 (not > 0)
prop <- cnt / nrow(d)
res_15 <- list(cnt = cnt, prop = prop)

# Analyze block 16
m <- lm(y ~ x1 + x2, data = d) # Include x2 in the linear model
preds <- predict(m)
res_16 <- list(rmse = sqrt(mean((d$y - preds)^2)), r2 = summary(m)$r.squared, n = nrow(d))

# Analyze block 17
res_17 <- analyze_block_17(d)

# ... (rest of the blocks remain the same)
