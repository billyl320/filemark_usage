# ---- block 57 ----
res_57 <- analyze_block_57(d)

# ---- block 58 ----
d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE)
res_58 <- analyze_block_58(d)

# ---- block 61 ----
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
res_61 <- list(cnt = cnt, prop = prop)

# ---- block 62 ----
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
res_62 <- list(rmse = rmse, r2 = r2)

# ---- block 65 ----
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
res_65 <- list(sdz = sdz, mnz = mnz)

# ---- block 67 ----
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
res_67 <- list(rmse = rmse, r2 = r2)

# ---- block 70 ----
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
res_70 <- list(sdz = sdz, mnz = mnz)
