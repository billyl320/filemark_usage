# Block 57
res_57 <- analyze_block_57(d)

# Block 58
res_58 <- analyze_block_58(d)
d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE) # Compute the mean of x3 with na.rm = TRUE

# Block 59
res_59 <- analyze_block_59(d)

# Block 60
res_60 <- analyze_block_60(d)
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardize x1 by dividing by sd(x1) (so sdz == 1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

# Block 61
res_61 <- analyze_block_61(d)
cnt <- sum(d$x1 > 1) # Count observations with x1 > 1 (not > 0)

# Block 62
res_62 <- analyze_block_62(d)
m <- lm(y ~ x1 + x2, data = d) # Include x2 in the linear model (y ~ x1 + x2)
preds <- predict(m)
resid <- d$y - preds
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
