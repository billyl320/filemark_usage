# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d)
res_58 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1 <- d$x1 / sd(d$x1)
  
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1 + x2, data = d)
  
  # Compute predictions and residuals
  preds <- predict(m)
  resid <- d$y - preds
  
  # Compute RMSE
  rmse <- sqrt(mean(resid^2))
  
  # Return the results
  list(rmse = rmse, mu_x3 = mu_x3)
}

res_59 <- {
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1 + x2, data = d)
  
  # Compute predictions and residuals
  preds <- predict(m)
  resid <- d$y - preds
  
  # Compute RMSE
  rmse <- sqrt(mean(resid^2))
  
  # Return the results
  list(rmse = rmse)
}

res_60 <- {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  # Return the results
  list(mu_x3 = mu_x3)
}
