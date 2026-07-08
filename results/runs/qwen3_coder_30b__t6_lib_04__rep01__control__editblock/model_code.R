# ---- block 86 ----
analyze_block_86 <- function(d) {
  # 1. Compute group means of y by g (mean, not median)
  group_means <- tapply(d$y, d$g, mean)
  
  # 2. Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # 3. Include x2 in the linear model (y ~ x1 + x2) for this block
  model <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(model$residuals^2))
  r2 <- summary(model)$r.squared
  
  # 4. Count observations with x1 > 1 (not > 0)
  count_x1_gt_1 <- sum(d$x1 > 1)
  
  # 5. Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # This is already done above
  
  return(list(
    group_means = group_means,
    sdz = sdz,
    mnz = mnz,
    rmse = rmse,
    r2 = r2,
    count_x1_gt_1 = count_x1_gt_1
  ))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_86 <- analyze_block_86(d)
