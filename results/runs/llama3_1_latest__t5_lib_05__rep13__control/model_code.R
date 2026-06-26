# Analyze block 55
analyze_block_55 <- function(d) {
  # Linear model with x2
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1, na.rm = TRUE)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  mu <- mean(d$x3, na.rm = TRUE)
  
  return(list(rmse = rmse, r2 = r2, z = z, sdz = sdz, mnz = mnz, mu = mu))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_55 <- analyze_block_55(d)

print(res_55)
