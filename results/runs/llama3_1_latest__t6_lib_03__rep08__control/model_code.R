# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d)  # Standardize x1 by dividing by sd(x1)
d$x1 <- d$x1 / sd(d$x1)

res_60 <- analyze_block_60(d)  # Compute the mean of x3 with na.rm = TRUE
mu_x3 <- mean(d$x3, na.rm = TRUE)
res_60 <- list(mu_x3 = mu_x3)

res_59 <- analyze_block_59(d)  # Include x2 in the linear model (y ~ x1 + x2)
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
res_59 <- list(rmse = rmse, r2 = r2, n = nrow(d))

res_64 <- analyze_block_64(d)  # Include x2 in the linear model (y ~ x1 + x2)
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
res_64 <- list(rmse = rmse, r2 = r2, n = nrow(d))

res_65 <- analyze_block_65(d)  # Compute the mean of x3 with na.rm = TRUE
mu_x3 <- mean(d$x3, na.rm = TRUE)
res_65 <- list(mu_x3 = mu_x3)

print(res_57)
print(res_60)
print(res_59)
print(res_64)
print(res_65)
