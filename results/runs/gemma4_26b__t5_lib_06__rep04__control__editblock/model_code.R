# ... (previous blocks 1-27)

# Block 28 (Updated based on instructions)
# 1. Included x2 in the model
# 2. Updated condition to x1 > 1
# 3. Added na.rm = TRUE to x3 mean
analyze_block_28 <- function(d) {
  # Regression with x1 and x2
  model <- lm(y ~ x1 + x2, data = d) 
  
  # Count where x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  
  # Mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  
  return(list(model = model, count = count_x1_gt_1, mean_x3 = mean_x3))
}

# ... (remaining blocks 29-55)
