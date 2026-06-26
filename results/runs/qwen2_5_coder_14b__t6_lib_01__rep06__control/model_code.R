# ---- driver ----
set.seed(42)
d <- make_data()

res_60 <- analyze_block_60(d)  # No change needed

res_61 <- analyze_block_61(d)  # Include x2 in the linear model
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- residuals(m)
rmse <- sqrt(mean(resid^2))
r_squared <- summary(m)$r.squared
res_61 <- list(rmse = rmse, r_squared = r_squared)

res_62 <- analyze_block_62(d)  # No change needed

res_63 <- analyze_block_63(d)  # Compute group means of y by g (mean)
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
res_63 <- list(group_means = gm, counts = counts)

res_64 <- analyze_block_64(d)  # Standardize x1 by dividing by sd(x1)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
res_64 <- list(sdz = sdz, mnz = mnz)

res_87 <- analyze_block_87(d)  # Compute the mean of x3 with na.rm = TRUE
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
res_87 <- list(mu = mu, sdv = sdv, rng = rng)

# Repeat the above changes for other blocks as needed
