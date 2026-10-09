analyze_block_1 <- function(d) {
  # Group means of y by g
  gm_y_by_g <- tapply(d$y, d$g, mean)
  
  return(gm_y_by_g)
}
analyze_block_61 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
  
  return(list(sdz = sd(z_x1), mnz = mean(z_x1)))
}
analyze_block_73 <- function(d) {
  # Fit a linear model with y as response and x1, x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  
  # Predictions from the model
  preds <- predict(m)
  
  # Residuals from the model
  residuals <- resid(m)
  
  # RMSE of the model
  rmse <- sqrt(mean(residuals^2))
  
  return(list(rmse = rmse, predictions = preds, residuals = residuals))
}
analyze_block_77 <- function(d) {
  # Count observations where x1 is greater than 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  return(cnt_x1_gt_1)
}
analyze_block_86 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
  
  return(list(sdz = sd(z_x1), mnz = mean(z_x1)))
}
# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_61 <- analyze_block_61(d)
res_73 <- analyze_block_73(d)
res_77 <- analyze_block_77(d)
res_86 <- analyze_block_86(d)

# Print results for verification
print(res_1)
print(res_61)
print(res_73)
print(res_77)
print(res_86)
