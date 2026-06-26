# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 57
res_57 <- analyze_block_57(d)

# Analyze block 58: Compute mean of x3 with na.rm = TRUE
res_58 <- analyze_block_58(d)

# Analyze block 59: Include x2 in the linear model (y ~ x1 + x2)
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
res_59 <- list(rmse = rmse, r2 = r2)

# Analyze block 60: Standardize x1 by dividing by sd(x1) (so sdz == 1)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
res_60 <- list(sdz = sdz, mnz = mnz)

# Analyze block 61: Standardize x1 by dividing by sd(x1) (so sdz == 1)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
res_61 <- list(sdz = sdz, mnz = mnz)

# Analyze block 62: Include x2 in the linear model (y ~ x1 + x2)
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
res_62 <- list(rmse = rmse, r2 = r2)

# Analyze block 63: Compute mean of x3 with na.rm = TRUE so it is not NA
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
res_63 <- list(mu = mu, sdv = sdv, rng = rng)

# Analyze block 64: Count observations with x1 > 1 (not > 0)
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
res_64 <- list(cnt = cnt, prop = prop)
