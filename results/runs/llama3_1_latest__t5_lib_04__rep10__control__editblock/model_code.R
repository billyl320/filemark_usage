# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks
res_12 <- analyze_block_12(d)
res_13 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1 <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_17 <- {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(cnt = cnt, prop = prop)
}

res_18 <- {
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# Print results
print(res_12)
print(res_13)
print(res_17)
print(res_18)
