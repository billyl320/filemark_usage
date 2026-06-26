# Analyze Block 16
analyze_block_16 <- function(d) {
  z <- d$x1 / sd(d$x1)
  mu_x1 <- mean(z)
  sd_z <- sd(z)
  
  # Linear model with x2
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  return(list(
    mu_x1 = mu_x1,
    sd_z = sd_z,
    rmse = rmse,
    r2 = r2,
    cnt_x1_gt_1 = cnt_x1_gt_1
  ))
}

# Analyze Block 18
analyze_block_18 <- function(d) {
  z <- d$x1 / sd(d$x1)
  mu_x1 <- mean(z)
  sd_z <- sd(z)
  
  # Linear model with x2
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  
  return(list(
    mu_x1 = mu_x1,
    sd_z = sd_z,
    rmse = rmse,
    r2 = r2
  ))
}

# Analyze Block 16
res_16 <- analyze_block_16(d)

# Analyze Block 18
res_18 <- analyze_block_18(d)
