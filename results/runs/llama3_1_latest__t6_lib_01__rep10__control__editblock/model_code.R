# Analyze block 60
res_60 <- analyze_block_60(d)
# Change: Count observations with x1 > 1 (not > 0)
res_60$cnt <- sum(d$x1 > 1)

# Analyze block 58
res_58 <- analyze_block_58(d)
# Change: Compute group means of y by g (mean, not median)
res_58$gm <- tapply(d$y, d$g, mean)

# Analyze block 61
res_61 <- analyze_block_61(d)
# Change: Include x2 in the linear model (y ~ x1 + x2) for this block
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
res_61$rmsesq <- rmse
res_61$r2 <- r2

# Analyze block 59
res_59 <- analyze_block_59(d)
# Change: Standardize x1 by dividing by sd(x1) (so sdz == 1)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
res_59$sdz <- sdz
res_59$mnz <- mnz

# Analyze block 92
res_92 <- analyze_block_92(d)
# Change: Compute the mean of x3 with na.rm = TRUE so it is not NA
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
res_92$mu <- mu
res_92$sdv <- sdv
res_92$rng <- rng
