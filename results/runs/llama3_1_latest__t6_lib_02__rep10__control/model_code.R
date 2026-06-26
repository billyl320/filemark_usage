# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 57
res_57 <- analyze_block_57(d)

# Analyze block 58
res_58 <- {
  # Standardize x1 to unit variance
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Compute the correlation between x2 and standardized x1
  cor_z_x1_x2 <- cor(z_x1, d$x2)
  
  list(cor_z_x1_x2 = cor_z_x1_x2)
}

# Analyze block 59
res_59 <- {
  # Count observations with x1 > 1 (not > 0)
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  # Compute the proportion of observations with x1 > 1
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  
  list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1)
}

# Analyze block 60
res_60 <- {
  # Fit a linear model with y ~ x1 + x2
  m <- lm(y ~ x1 + x2, data = d)
  
  # Compute the R-squared value of the model
  r_squared <- summary(m)$r.sq
  
  list(r_squared = r_squared)
}

# Analyze block 61
res_61 <- {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  # Compute the standard deviation of x3
  sd_x3 <- sd(d$x3)
  
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

# Analyze block 62
res_62 <- {
  # Group means of y by g (mean, not median)
  gm_y_g <- tapply(d$y, d$g, mean)
  
  list(gm_y_g = gm_y_g)
}
