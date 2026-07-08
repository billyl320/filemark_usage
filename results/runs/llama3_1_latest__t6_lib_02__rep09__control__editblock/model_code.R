# Analyze block 57
analyze_block_57 <- function(d) {
  # Group means of y by g (mean, not median)
  gm_y_g <- tapply(d$y, d$g, mean)
  
  # Count observations with x1 > 1 (not > 0)
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  # Mean of x3
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  return(list(gm_y_g = gm_y_g, cnt_x1_gt_1 = cnt_x1_gt_1, mu_x3 = mu_x3))
}

# Analyze block 58
analyze_block_58 <- function(d) {
  # Standardize x1 to unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  return(list(z_x1 = z_x1))
}

# Analyze block 59
analyze_block_59 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1))
}

# Analyze block 60
analyze_block_60 <- function(d) {
  # Two-predictor linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  # Residuals of the linear model
  resid <- residuals(m)
  
  # Coefficients of the linear model
  coef_m <- coefficients(m)
  
  return(list(resid = resid, coef_m = coef_m))
}

# Analyze block 61
analyze_block_61 <- function(d) {
  # Mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  return(list(mu_x3 = mu_x3))
}
